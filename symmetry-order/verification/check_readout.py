"""Optional receiver checks. Separate from the Lean audit and its regression suite."""

from fractions import Fraction as F
from contextlib import redirect_stderr, redirect_stdout
import io
import json
from pathlib import Path
import re
import subprocess
import sys
import unittest
from unittest.mock import patch

import mpmath as mp
import sympy as sp

import readout as R


def cli(*args):
    output = io.StringIO()
    with (
        patch.object(sys, "argv", ["readout.py", "--pair", "1/4", "1/4", *args]),
        redirect_stdout(output),
    ):
        R.main()
    return json.loads(output.getvalue())


def send(K, i=sp.Rational(1, 2)):
    # Project onto the six physical axes. No use of the decoder (244).
    g = 1 / sp.sqrt(5)
    eye = sp.eye(3)
    rods = []
    for j in range(3):
        for sign in (1, -1):
            d = (
                sp.sqrt((1 - g) / 2) * eye[:, j]
                + sign * sp.sqrt((1 + g) / 2) * eye[:, (j + 1) % 3]
            )
            rods.append(sp.simplify((d.T * K * d)[0]))
    x = sp.Matrix(rods)
    basis = sp.eye(6)
    return [
        sp.radsimp(i / (1 + sp.expand((x - c).dot(x - c)) / 6))
        for c in [sp.zeros(6, 1), *[basis[:, k] for k in range(6)]]
    ]


def signal(u, t, L, bend, i):
    # Direct eigenvalue evaluation of (355). No cubic inversion.
    den = u * u + u + 1
    k = [L * v / (t * den) for v in (u + 1, -u, u * (u + 1))]
    h = [x + bend * x * x for x in k]
    return i / (1 + (sum(h) ** 2 + 2 * sum(v * v for v in h)) / 15)


class Receiver(unittest.TestCase):
    def test_six_marked_axes(self):
        K = sp.Matrix([[3, -1, 2], [-1, 0, 4], [2, 4, -5]]) / 7
        ref = sp.Rational(1, 3)
        self.assertEqual(R.tensor(ref, send(K, ref)), K)

    def test_static(self):
        d = cli("hopf", "1/2", *(["3/7"] * 6), "--geometry", "1", "1/2", "1")
        self.assertTrue(d["zero_at_this_event"])
        self.assertEqual(d["proper_rates"], ["0", "0"])
        self.assertEqual(d["hopf_variation"], str(sp.pi ** sp.Rational(3, 2) / 32))

    def test_signed_hopf(self):
        s = send(sp.diag(1, 1, -2))
        d = R.directional(F(1, 2), s, (F(1), F(1), F(1)))
        self.assertFalse(d["zero_at_this_event"])
        self.assertAlmostEqual(
            float(d["approximation"]), float(sp.sqrt(sp.pi / 2) * (2 - sp.pi / 2))
        )
        self.assertEqual(
            d["signed_central_mass"],
            str(sp.simplify(sp.sqrt(sp.pi / 2) * (sp.pi / 2 - 2) / 2)),
        )

    def test_wrong_frame(self):
        with self.assertRaisesRegex(ValueError, "frame"):
            R.directional(F(1, 2), send(sp.diag(1, 2, 1)), (F(1), F(1), F(1)))

    def test_inconsistent_or_dark(self):
        with self.assertRaisesRegex(ValueError, "inconsistent"):
            R.tensor(sp.Rational(1, 2), [sp.Rational(1, 2)] * 7)
        for pair in ((0, 0), (-1, 0), (F(1, 2), F(1, 2))):
            with self.assertRaises(ValueError):
                R.reference(pair)

    def test_raw_settings(self):
        self.assertEqual(R.gain("1/4,-1/10"), sp.Rational(1, 4) - sp.sqrt(5) / 10)
        d = cli(
            "kasner",
            "1715/5694",
            "--setting",
            "1",
            "1",
            "1",
            "--target",
            "3",
            "--G",
            "1",
        )
        self.assertEqual(d["minus_determinant"], "36/343")
        self.assertEqual(float(d["u"]), 2)
        self.assertAlmostEqual(float(d["corrugated_variation"]), 0.1660173, places=7)
        self.assertEqual(d["parallel_variation"], "0")

    def test_unidentified_or_incompatible(self):
        for x in ("5/12", "0", "4/9", "1/2"):
            with redirect_stderr(io.StringIO()), self.assertRaises(SystemExit) as error:
                cli(
                    "kasner",
                    x,
                    "--setting",
                    "1",
                    "1",
                    "0" if x == "5/12" else "1",
                    "--target",
                    "1",
                    "--G",
                    "1",
                )
            self.assertEqual(error.exception.code, 2)
        for D in (F(0), F(4, 27)):
            with self.assertRaises(ValueError):
                R.bracket(D)

    def test_exact_brackets(self):
        t, L, bend, i = F(3), F(2), F(5, 7), F(1, 4)
        for u in [F(1) + F(1, 10**80), F(2), F(10), F(1000), F(10**80)]:
            z = signal(u, t, L, bend, i)
            s, D = R.choose(i, z, t, L, bend, F(0))
            a, b = R.bracket(D)
            f = u / (u * u + u + 1)
            self.assertEqual(s, z)
            self.assertLessEqual(a, f)
            self.assertLessEqual(f, b)
            self.assertLess((b - a) * (1 << 144), min(a, F(1, 3) - b))

    def test_all_nine_values(self):
        # Compare independently to the elliptic-integral route of E.13.
        i, t, L, bend = F(1, 3), F(3), F(2), F(5, 7)
        with mp.workdps(48):
            for u in (F(2), F(10), F(1000)):
                z = signal(u, t, L, bend, i)
                for eta in (F(1, 100), F(1), F(100)):
                    out = R.forecast(i, z, t, L, bend, eta, F(1), F(0))
                    x = mp.mpf(u.numerator)
                    p = (x + 1) / (x * x + x + 1)
                    q = -x * p / (x + 1)
                    r = x * p
                    T = mp.mpf(eta.numerator) / eta.denominator
                    y = T ** (2 * (r - p))
                    mean = 2 * mp.ellipe(-y) / mp.pi
                    B = mp.sqrt(mean) * (mean - 2 * mp.ellipk(-y) / mp.pi)
                    exact = (
                        (-q)
                        * mp.pi ** mp.mpf("1.5")
                        * T ** (-(1 + 3 * r) / 2)
                        * (p * (mean ** mp.mpf("1.5") - 1) + (r - p) * B)
                    )
                    rel = abs(mp.mpf(out["corrugated_variation"]) / exact - 1)
                    self.assertLess(rel, mp.mpf("1e-16"))

    def test_noisy_limits(self):
        i = F(1, 2)
        eps = F(1, 1000000)
        # True reading at u=1000. Add an error toward the limiting value.
        s = signal(F(1000), F(1), F(1), F(1), i)
        z = s - eps
        self.assertLess(z, 5 * i / 9)
        out = R.forecast(i, z, F(1), F(1), F(1), F(1), F(1), eps)
        self.assertLessEqual(abs(F(out["compatible_gain"]) - z), eps)
        self.assertLess(
            abs(float(out["corrugated_variation"]) - 0.0023390170541635),
            float(out["theorem_105_bound_before_roundoff"]),
        )
        with self.assertRaisesRegex(ValueError, "unit"):
            R.forecast(i, z, F(1), F(1), F(1), F(3), F(1), eps)
        # An interval just touching either open boundary is inadmissible.
        for z in [5 * i / 9 - eps, i / (F(9, 5) - F(16, 81)) + eps]:
            with self.assertRaisesRegex(ValueError, "no compatible"):
                R.choose(i, z, F(1), F(1), F(1), eps)


EXPECTED = """
detected decode_unique from_distance seven_test
calibrated_hopf static_example increasing cubic_image
cubic_root realize_contraction determinant_range bisection
bounds in_range invert_range admissible
from_reading forecast_example midpoint midpoint_guarantee
""".split()


def verify_report(report):
    allowed = {"propext", "Classical.choice", "Quot.sound"}
    found = []
    for row in report.splitlines():
        if not row.strip():
            continue
        match = re.fullmatch(
            r"'SymmetryOrder\.Receiver\.(\w+)' depends on axioms: \[([^\]]+)\]", row
        )
        if not match or not set(match[2].split(", ")).issubset(allowed):
            raise ValueError(f"Unexpected Lean output: {row}")
        found.append(match[1])
    if found != EXPECTED:
        raise ValueError("Receiver theorem inventory changed")


def lean():
    work = Path(__file__).resolve().parent
    # Build the library before running this check. Readout.lean is an external
    # client. Its theorems are separate from the project-wide replay totals.
    src = (work / "Readout.lean").read_text(encoding="utf-8")
    if re.findall(r"^theorem (\w+)", src, re.M) != EXPECTED:
        raise ValueError("Unexpected declaration inventory")
    proc = subprocess.run(
        ["lake", "env", "lean", "-DwarningAsError=true", "../Readout.lean"],
        cwd=work / "formal",
        stdout=subprocess.PIPE,
        stderr=subprocess.STDOUT,
        encoding="utf-8",
        check=False,
    )
    print(proc.stdout, end="")
    proc.check_returncode()
    verify_report(proc.stdout)
    print(
        f"Checked {len(EXPECTED)} external receiver theorems and their axiom reports."
    )


if __name__ == "__main__":
    formal = "--lean" in sys.argv
    if formal:
        sys.argv.remove("--lean")
    suite = unittest.main(
        verbosity=2,
        exit=False,
        testRunner=unittest.TextTestRunner(stream=sys.stdout, verbosity=2),
    )
    if not suite.result.wasSuccessful():
        sys.exit(1)
    if formal:
        lean()
