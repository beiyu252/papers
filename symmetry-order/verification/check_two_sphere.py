"""Independent exact tests for two_sphere.py. Append --lean to replay the proofs."""

from contextlib import redirect_stdout, redirect_stderr
from fractions import Fraction as F
from itertools import combinations, permutations, product
from pathlib import Path
import io
import json
import re
import subprocess
import sys
import unittest

import two_sphere as T

STAR = [(1, "1/4"), (2, "32/65"), (3, "729/1460")]
NOISY = [(1, ".249", ".251"), (2, ".491", ".494")]


def vertices(rows):
    # Independent enumeration in original (sum, signal) variables.
    # Each line is a*i+b*k=c. Test intersections back in the raw nonlinear formula.
    rows = [(F(r), F(a), F(b)) for r, a, b in rows]
    lines = [(F(1), F(0), F(1, 2)), (F(0), F(1), F(0))]
    for r, lo, hi in rows:
        for z in [lo, hi]:
            lines.append((r**6, -z, z * r**6))
    for (a, b, c), (d, e, f) in combinations(lines, 2):
        det = a * e - b * d
        if det:
            i, k = (c * e - b * f) / det, (a * f - c * d) / det
            if (
                0 < i <= F(1, 2)
                and k >= 0
                and all(lo <= i / (1 + k / r**6) <= hi for r, lo, hi in rows)
            ):
                yield i, k


def run(*args):
    out = io.StringIO()
    with redirect_stdout(out):
        T.main(args)
    return json.loads(out.getvalue())


class Spheres(unittest.TestCase):
    def test_regular_star(self):
        ans = run("--sphere", "1", "1/4", "--sphere", "2", "32/65")
        self.assertEqual(ans["current_sum"], ["1/2"] * 2)
        self.assertEqual(ans["signal"], ["1"] * 2)
        self.assertEqual(ans["mass_squared"], ["5/36"] * 2)
        self.assertTrue(ans["strictly_positive_mass"])
        self.assertEqual(ans["status"], "unique")
        for obs in permutations(STAR):
            enlarged = T.receive(obs)
            for name in ans.keys() - {"radii"}:
                self.assertEqual(enlarged[name], ans[name])

    def test_old_reference(self):
        for old in [F(0), F(1, 3), F(1, 2)]:
            ans = T.receive(STAR, stored=old)
            self.assertEqual(ans["stored_compatible"], old == F(1, 2))
            self.assertEqual(ans["mass_squared"], ["5/36"] * 2)
            for (r, s), z in zip(STAR, ans["stored_residuals"], strict=True):
                self.assertEqual(F(z), (old - F(1, 2)) * r**6 / F(s))

    def test_third_is_falsifiable(self):
        for w in [F(1, 4), F(729, 1460) + F(1, 10**55)]:
            with self.assertRaisesRegex(ValueError, "no common"):
                T.receive(STAR[:2] + [(3, w)])

    def test_zero(self):
        d = T.receive([(1, "1/3"), (4, "1/3")])
        self.assertEqual(d["mass_enclosure"], ["0", "0"])
        self.assertFalse(d["strictly_positive_mass"])
        d = T.receive([(1, 0), (4, 0)], stored="1/3")
        self.assertEqual(d["current_sum"], ["0", "0"])
        self.assertFalse(d["stored_compatible"])
        self.assertIsNone(d["mass_squared"])
        self.assertIsNone(d["mass_enclosure"])
        self.assertIsNone(d["strictly_positive_mass"])

    def test_expanding_dust(self):
        # Choose exterior labels x with x^2=w^3-t>1, eqs. (577), (581), (584).
        # Compute S from U in the exact solution, not from the receiver model.
        for t, w0, ref, G in product(
            [1, 2, 8], [3, 4, 10], [F(1, 5), F(1, 2)], [1, F(31, 7)]
        ):
            obs = []
            for w in (w0, w0 + 1, w0 + 3):
                x2 = w**3 - t
                self.assertGreater(x2, 1)
                R = F(8, 15) * w**2
                u = F(2, 3 * (t + x2))
                obs.append((R, ref / (1 + F(9, 5) * u**4)))
            d = T.receive(obs, G, "1/2")
            self.assertEqual(d["mass_enclosure"], [str(F(1024, 30375) / G)] * 2)
            self.assertEqual(d["current_sum"], [str(ref)] * 2)
            self.assertEqual(d["stored_compatible"], ref == F(1, 2))

    def test_input(self):
        for obs in [
            [],
            [(1, ".25")],
            [(0, 0), (1, 0)],
            [(1, "1/3"), (1, "1/3")],
            [(1, 0), (3, "1/4")],
            [(1, "NaN"), (2, "1/4")],
            [(1, 0.3), (2, "1/3")],
            [("1/0", "1/4"), (2, "1/3")],
            [(1, "-1/4"), (2, 0)],
            [(1, 0, "1/4"), (2, "1/3")],
            [(1, "1/4", "1/6"), (2, "1/3")],
            [(1, "3/4"), (2, "1/3")],
        ]:
            with self.assertRaises(ValueError):
                T.receive(obs)
        for kwargs in [
            dict(G=0),
            dict(G=-1),
            dict(bits=0),
            dict(bits=1025),
            dict(stored="-1/3"),
            dict(stored="1/1"),
        ]:
            with self.assertRaises(ValueError):
                T.receive(STAR, **kwargs)
        with redirect_stderr(io.StringIO()), self.assertRaises(SystemExit) as t:
            T.main(["--sphere", "1", "0", "--sphere", "3", "1/4"])
        self.assertEqual(t.exception.code, 2)

    def test_admission(self):
        for u, v in [
            ("1/3", "1/4"),
            ("1/128", "1/2"),
            ("1/129", "1/2"),
            ("1/3", "1/2"),
        ]:
            with self.assertRaisesRegex(ValueError, "no common"):
                T.receive([(1, u), (2, v)])

    def test_noise(self):
        d = run(
            "--band",
            "1",
            ".249",
            ".251",
            "--band",
            "2",
            ".491",
            ".494",
            "--stored",
            ".49",
        )
        self.assertEqual(d["status"], "bounded")
        self.assertEqual(d["current_sum"], ["2588061/5191000", "1/2"])
        self.assertEqual(d["mass_squared"], ["6400/46719", "1255/8964"])
        self.assertFalse(d["stored_compatible"])
        self.assertTrue(d["strictly_positive_mass"])
        self.assertIsNone(d["signal_if_stored"])
        e = T.receive(NOISY, stored="1/2")
        self.assertTrue(e["stored_compatible"])
        self.assertEqual(e["signal_if_stored"], ["249/251", "251/249"])

    def test_mixed_and_touching(self):
        d = T.receive([(1, "1/5", "1/4"), (2, "1/4")], stored="1/4")
        self.assertEqual(d["signal"][0], "0")
        self.assertGreater(F(d["signal"][1]), 0)
        self.assertFalse(d["strictly_positive_mass"])
        self.assertEqual(d["signal_if_stored"], ["0", "0"])

    def test_projection(self):
        choices = [
            ("1/6", "1/6"),
            (".10", ".26"),
            (".03", ".05"),
            ("1/8", "1/7"),
            (".22", ".23"),
            (".12", ".42"),
            ("1/2", "1/2"),
            (".31", ".34"),
        ]
        for v in product(choices, repeat=3):
            rows = [(r, *obs) for r, obs in zip([1, 2, 4], v, strict=True)]
            pts = list(vertices(rows))
            if not pts:
                with self.assertRaises(ValueError):
                    T.receive(rows)
                continue
            d = T.receive(rows)
            for values, key in zip(zip(*pts), ["current_sum", "signal"], strict=True):
                self.assertEqual(d[key], [str(min(values)), str(max(values))])
            self.assertEqual(
                d["strictly_positive_mass"],
                max(F(x) for x, _ in v) > min(F(y) for _, y in v),
            )
            for k in [F(n) for n in d["current_sum"]]:
                self.assertTrue(T.receive(rows, stored=k)["stored_compatible"])

    def test_roots(self):
        for bits, q in product(
            [1, 12, 80, 256, 1024],
            [F(0), F(9, 121), F(5, 36), F(2, 10**420), F(10**180, 3)],
        ):
            a, b = T.bracket(q, bits)
            self.assertLessEqual(a * a, q)
            self.assertGreaterEqual(b * b, q)
            self.assertLessEqual(b - a, F(1, 1 << bits))

    def test_close_radii(self):
        r = 1 + F(1, 10**60)
        obs = [(x, F(1, 2) / (1 + F(1, x**6))) for x in [F(1), r]]
        self.assertEqual(T.receive(obs)["signal"], ["1", "1"])
        self.assertFalse(
            T.receive([(x, ".249", ".251") for x, _ in obs])["strictly_positive_mass"]
        )


EXPECTED = """
Report.restore Report.decoded Report.unique Report.positive_slope Report.admission
Report.strict Report.more visible blank usable straight fit current succeeds
detects_source independent identifies two_epochs dark_failure single_collision
indistinct_radii sample spurious_third normalized cap stale enclose bounds_raw
sharp_bound project cross cut zero_test endpoint expanding available
""".split()
ALLOWED = {"propext", "Classical.choice", "Quot.sound"}


def check_report(text):
    names = []
    for row in text.splitlines():
        if not row.strip():
            continue
        match = re.fullmatch(
            r"'SymmetryOrder\.TwoSphere\.([\w.]+)' depends on axioms: \[([^\]]+)\]", row
        )
        if not match or not set(match[2].split(", ")) <= ALLOWED:
            raise ValueError(f"unexpected Lean output {row}")
        names.append(match[1])
    if names != EXPECTED:
        raise ValueError("incomplete theorem inventory")


class Audit(unittest.TestCase):
    def test_rejects_forged_or_partial(self):
        ref = "\n".join(
            f"'SymmetryOrder.TwoSphere.{x}' depends on axioms: [propext, Quot.sound]"
            for x in EXPECTED
        )
        check_report(ref)
        for s in [
            ref.split("\n", 1)[1],
            ref.replace("propext", "sorryAx", 1),
            ref.replace("Quot.sound", "Lean.ofReduceBool", 1),
            ref + "\nwarning",
            ref + "\n" + ref,
        ]:
            with self.assertRaises(ValueError):
                check_report(s)


def lean():
    here = Path(__file__).resolve().parent
    src = (here / "TwoSphere.lean").read_text(encoding="utf-8")
    if re.findall(r"^theorem (\w+)", src, re.M) != [s.split(".")[-1] for s in EXPECTED]:
        raise ValueError("changed declarations")
    if re.findall(r"^#print axioms ([\w.]+)$", src, re.M) != EXPECTED:
        raise ValueError("changed checks")
    if re.search(r"\b(sorry|admit|axiom|native_decide|unsafe)\b", src):
        raise ValueError("disallowed declaration or proof shortcut")
    result = subprocess.run(
        ["lake", "env", "lean", "-DwarningAsError=true", "../TwoSphere.lean"],
        cwd=here / "formal",
        stdout=subprocess.PIPE,
        stderr=subprocess.STDOUT,
        encoding="utf-8",
        check=False,
    )
    print(result.stdout, end="")
    result.check_returncode()
    check_report(result.stdout)
    print(
        f"Checked {len(EXPECTED)} external two-sphere theorems and their axiom reports."
    )


if __name__ == "__main__":
    with_lean = "--lean" in sys.argv
    if with_lean:
        sys.argv.remove("--lean")
    run_tests = unittest.main(
        exit=False, testRunner=unittest.TextTestRunner(verbosity=2, stream=sys.stdout)
    )
    if not run_tests.result.wasSuccessful():
        sys.exit(1)
    if with_lean:
        lean()
