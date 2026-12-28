"""Finite examples for the scale supplement. Use --lean for the theorems."""

from fractions import Fraction as F
from itertools import permutations, product
from pathlib import Path
import re
import subprocess
import sys
import unittest


def preserves(data, step):
    return all(data[x] == data[y] for x, y in enumerate(step))


def decodes(data, energy):
    return all(
        energy[i] == energy[j]
        for i, j in product(range(3), repeat=2)
        if data[i] == data[j]
    )


def plane(c, radius, label):
    # Directly evaluate sectional curvatures via the squared radial metric factor.
    r = radius * label
    if r <= radius:
        q2 = 1 - c * r**2
        dq2 = -2 * c * r
    else:
        q2 = 1 - c * radius**3 / r
        dq2 = c * radius**3 / r**2
    if q2 <= 0:
        raise ValueError("nonpositive q^2")
    return (1 - q2) / r**2, -dq2 / (2 * r)


def surface(c, r, G):
    # Independent reading at the surface in the spherical convention.
    q2 = 1 - c * r**2
    return r * (1 - q2) / (2 * G)


class Scale(unittest.TestCase):
    def test_reversible(self):
        inv = [s for s in permutations(range(3)) if all(s[s[x]] == x for x in range(3))]
        self.assertEqual(len(inv), 4)
        for data in product(range(3), repeat=3):
            for energy in product(range(3), repeat=3):
                self.assertEqual(
                    all(preserves(energy, s) for s in inv if preserves(data, s)),
                    decodes(data, energy),
                )

    def test_restricted(self):
        # Check all directed loop-free transition graphs on three states.
        pairs = list(permutations(range(3), 2))
        for data in product(range(3), repeat=3):
            for mask in product(range(2), repeat=6):
                edges = [
                    (i, j)
                    for a, (i, j) in zip(mask, pairs, strict=True)
                    if a and data[i] == data[j]
                ]
                reached = [{i} for i in range(3)]
                for i, j in edges:
                    reached[i].add(j)
                    reached[j].add(i)
                for i in range(3):
                    reached[i].update(
                        set().union(*(reached[j] for j in tuple(reached[i])))
                    )
                enough = all(j in reached[i] for i, j in pairs if data[i] == data[j])
                automatic = all(
                    decodes(data, e)
                    for e in product(range(2), repeat=3)
                    if all(e[i] == e[j] for i, j in edges)
                )
                self.assertEqual(automatic, enough)

    def test_stars(self):
        # Include the limiting compactness 3/4 and a wide range of sizes.
        for rmax in [F(1, 13), F(1), F(9), F(10**6)]:
            c = F(3, 4) / rmax**2
            for label in [F(1, 1000), F(1, 2), F(1), F(1001, 1000), F(2), F(99)]:
                normal, tangent = plane(c, rmax, label)
                for i in range(24):
                    radius = rmax / 2**i
                    a, b = plane(c, radius, label)
                    self.assertEqual((a, b), (normal, tangent))
                    if label > 1:
                        self.assertEqual(a + 2 * b, 0)
                        self.assertEqual(
                            a * (label * radius) ** 3 / 2, surface(c, radius, 1)
                        )
                    else:
                        self.assertEqual((a, b), (c, c))
                    self.assertEqual(surface(c, rmax, 1) / surface(c, radius, 1), 8**i)

    def test_gain_recovery(self):
        # Use the trace and deviatoric norm for the emitter, then square the meter.
        for G, c, ref, label in product(
            [F(1, 3), F(1), F(13)],
            [F(1, 7), F(3, 4)],
            [F(1, 11), F(1, 2)],
            [F(2), F(3), F(7, 3)],
        ):
            same = set()
            for i in range(11):
                R = F(1, 1 << i)
                a, b = plane(c, R, label)
                d = (a + 2 * b) ** 2 + F(4, 5) * (a - b) ** 2
                s = ref / (1 + d)
                same.add((s, ref - s))
                square = (label * R) ** 6 * F(5, 36) * (ref / s - 1) / G**2
                self.assertEqual(square, surface(c, R, G) ** 2)
            self.assertEqual(len(same), 1)

    def test_unbounded_masses(self):
        for G, m in product([F(2, 3), F(1), F(19)], [F(1, 2), F(7), F(10**71)]):
            R = 4 * G * m
            c = 1 / (2 * R**2)
            self.assertEqual(c * R**2, F(1, 2))
            self.assertEqual(surface(c, R, G), m)

    def test_best_absolute_error(self):
        M = surface(F(3, 4), F(1), F(1))
        self.assertEqual(M, F(3, 8))
        samples = [surface(F(3, 4), F(1, 1 << i), F(1)) for i in range(32)]
        self.assertEqual(max(abs(x - M / 2) for x in samples), M / 2)
        for y in [M / 2 - F(1, 10**20), M / 2 + F(1, 10**20)]:
            self.assertGreater(max(abs(x - y) for x in samples), M / 2)


EXPECTED = """
levels factorization allowed reachability external internal profiles
two_outputs one_output metric positive mass_order same_mass supplement
radius_suffices absolute_scale every_mass no_calibration_from_sum extreme
upper shrink tiny interval minimax only_center no_factor unbounded_error
separation decoded single_gain one_radius one_supplement
""".split()


def lean():
    here = Path(__file__).resolve().parent
    src = (here / "ScaleTest.lean").read_text(encoding="utf-8")
    if (
        re.findall(r"^theorem (\w+)", src, re.M) != EXPECTED
        or re.findall(r"^#print axioms (\w+)", src, re.M) != EXPECTED
        or re.search(r"\b(sorry|admit|axiom|native_decide|unsafe)\b", src)
    ):
        raise ValueError("unexpected declarations or proof shortcuts")
    result = subprocess.run(
        ["lake", "env", "lean", "-DwarningAsError=true", "../ScaleTest.lean"],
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
            r"'SymmetryOrder\.ScaleTest\.(\w+)' depends on axioms: \[([^\]]+)\]", line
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
    print(f"Checked {len(found)} external scale theorems and their axiom reports.")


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
