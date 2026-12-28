"""Independent checks for the explicit laboratory in Laboratory.lean."""

from fractions import Fraction as F
from itertools import product
import re
import sys
from pathlib import Path
import subprocess
import unittest


def exterior(w):
    # Fixed dust label 2, t=w^3-4 and G=1. Build both gains from the two
    # independent maximizations with a common diagonal prediction amplitude.
    t = w**3 - 4
    R = F(8, 15) * w**2
    u = F(2, 3 * (t + 4))
    d = F(9, 5) * u**4
    # Maximum of (2x - (1+d)x^2)/2 and its complementary residual.
    x = 1 / (1 + d)
    S = (2 * x - (1 + d) * x**2) / 2
    gain_o = ((1 - x) ** 2 + d * x * x) / 2
    return t, R, S, gain_o


def source():
    # Exact shell integral, eqs. (576), (583). Convolve coefficients of F,F,F'.
    f = {1: F(1), 3: F(-2, 3), 5: F(1, 5)}
    return sum(
        F(2, 3) * f[i] * f[j] * k * f[k] / (i + j + k)
        for i, j, k in product(f, repeat=3)
    )


class Laboratory(unittest.TestCase):
    def test_quantum_reference(self):
        # Self-adjoint qubit observable with diagonal a,b and upper entry u+iv.
        for a, b, u, v in product([F(k, 2) for k in range(-2, 3)], repeat=4):
            score = (a - b - (a * a + b * b) / 2 - u * u - v * v) / 2
            self.assertLessEqual(score, F(1, 2))
            self.assertEqual(score == F(1, 2), (a, b, u, v) == (1, -1, 0, 0))

    def test_motion(self):
        for i, j in product(range(-9, 10), range(1, 8)):
            t = F(i, j)
            scale = 1 + t * t
            slope = 2 * t / scale
            self.assertLessEqual(abs(slope), 1)
            self.assertEqual(slope * scale, 2 * t)
            self.assertGreaterEqual(scale, 1)

    def test_two_epochs(self):
        self.assertEqual(exterior(2), (4, F(32, 15), F(5760, 11521), F(1, 23042)))
        self.assertEqual(
            exterior(4), (60, F(128, 15), F(23592960, 47185921), F(1, 94371842))
        )
        _, a, s, o = exterior(2)
        _, b, t, p = exterior(4)
        self.assertEqual(b / a, 4)
        self.assertEqual(o / s, 4096 * p / t)

    def test_entire_scan(self):
        target = source()
        self.assertEqual(target, F(1024, 30375))
        prev = (0, 1)
        for w in range(2, 102):
            _, r, s, o = exterior(w)
            self.assertEqual(s + o, F(1, 2))
            self.assertGreater(s, prev[0])
            self.assertLess(o, prev[1])
            # The meter knows R and S and a past sum. It does not see the source.
            self.assertEqual(F(5, 36) * r**6 * (F(1, 2) / s - 1), target**2)
            prev = (s, o)

    def test_static(self):
        for i in range(1, 32):
            r = F(i + 1)
            q2 = 1 - 1 / (8 * r)
            p = (1 - q2) / r**2
            S = F(1, 2) / (1 + F(9, 5) * p**2)
            self.assertEqual(F(5, 36) * r**6 * (F(1, 2) / S - 1), F(1, 16) ** 2)


EXPECTED = """
different_programs speed response curve value sealed distinguishable slice score stored contrast
coverage integral exterior agreement changing stellar static_example
first_pair last_pair length_values six_powers raw_meter joint
""".split()


def lean():
    here = Path(__file__).resolve().parent
    src = (here / "Laboratory.lean").read_text(encoding="utf-8")
    if (
        re.findall(r"^theorem (\w+)", src, re.M) != EXPECTED
        or re.findall(r"^#print axioms (\w+)", src, re.M) != EXPECTED
        or re.search(r"\b(sorry|admit|axiom|native_decide|unsafe)\b", src)
    ):
        raise ValueError("unexpected declarations or proof shortcuts")
    result = subprocess.run(
        ["lake", "env", "lean", "-DwarningAsError=true", "../Laboratory.lean"],
        cwd=here / "formal",
        stdout=subprocess.PIPE,
        stderr=subprocess.STDOUT,
        encoding="utf-8",
        check=False,
    )
    print(result.stdout, end="")
    result.check_returncode()
    found = []
    for line in result.stdout.splitlines():
        if not line.strip():
            continue
        m = re.fullmatch(
            r"'SymmetryOrder\.Laboratory\.(\w+)' depends on axioms: \[([^\]]+)\]", line
        )
        if not m or not set(m[2].split(", ")) <= {
            "propext",
            "Classical.choice",
            "Quot.sound",
        }:
            raise ValueError(f"Unexpected output {line}")
        found.append(m[1])
    if found != EXPECTED:
        raise ValueError("missing theorem or axiom report")
    print(f"Checked {len(found)} external laboratory theorems and their axiom reports.")


if __name__ == "__main__":
    formal = "--lean" in sys.argv
    if formal:
        sys.argv.remove("--lean")
    suite = unittest.main(
        exit=False, testRunner=unittest.TextTestRunner(verbosity=2, stream=sys.stdout)
    )
    if not suite.result.wasSuccessful():
        sys.exit(1)
    if formal:
        lean()
