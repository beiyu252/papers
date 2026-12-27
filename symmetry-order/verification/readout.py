"""Decode later gain measurements using the transported reference (Part IV, E).

All arguments are readings or independent settings. A solution label, initial
energy or target mass is never an input. Commands cover local tensors and two specified
geometries, not an absolute energy prescription. See README.en.md for units.
"""

from __future__ import annotations

import argparse
import json
from fractions import Fraction as F

import mpmath as mp
import sympy as sp


def require(test, explanation):
    if not test:
        raise ValueError(explanation)


def rational(raw):
    # Parse decimal and fractional data as numbers. Never evaluate expressions.
    try:
        return F(raw)
    except (ValueError, ZeroDivisionError, OverflowError):
        raise argparse.ArgumentTypeError(
            f"expected a rational number, got {raw!r}"
        ) from None


def exact(x):
    return sp.Rational(x.numerator, x.denominator)


def gain(raw):
    """a or a,b for a + b sqrt(5). No symbolic input or eval."""
    parts = raw.split(",")
    if not 1 <= len(parts) <= 2:
        raise argparse.ArgumentTypeError("expected a or a,b for a+b sqrt(5)")
    a = exact(rational(parts[0]))
    return a if len(parts) == 1 else a + exact(rational(parts[1])) * sp.sqrt(5)


def reference(pair):
    # The comparison with the later slice is conditional on Theorem 61.
    s, o = pair
    require(
        s > 0 and o >= 0 and s + o <= F(1, 2),
        "the earlier pair must have S>0, O>=0 and S+O<=1/2",
    )
    return s + o


def clean(x):
    return sp.expand(sp.radsimp(x))


def tensor(i, samples):
    """Equations (250), (244). Return the matrix in the marked frame."""
    require(len(samples) == 7, "need zero and six unit offsets")
    require(all(v > 0 and v <= i for v in samples), "expected 0 < S <= i")
    D = [clean(i / s - 1) for s in samples]
    x = [clean((1 + 6 * (D[0] - dj)) / 2) for dj in D[1:]]
    require(
        clean(sum(v * v for v in x) - 6 * D[0]) == 0,
        "these exact gains are inconsistent with one tensor and this reference",
    )
    m = [(x[2 * j] + x[2 * j + 1]) / 2 for j in range(3)]
    K = sp.zeros(3)
    w = sp.sqrt(5)
    for j in range(3):
        a, b, c = (m[k % 3] for k in range(j, j + 3))
        K[j, j] = clean(((3 - w) * a - 2 * b + (3 + w) * c) / 4)
        K[j, (j + 1) % 3] = K[(j + 1) % 3, j] = clean(w * (x[2 * j] - x[2 * j + 1]) / 4)
    return K


def directional(i, samples, hopf=None):
    """Exact local data. In the Hopf case assume the frame of Section 64."""
    K = tensor(exact(i), samples)
    theta = clean(sp.trace(K) / 3)
    shear = K - theta * sp.eye(3)
    result = {
        "reference": str(i),
        "K": [[str(v) for v in row] for row in K.tolist()],
        "mean_rate": str(theta),
        "shear_norm_squared": str(clean(sp.trace(shear**2))),
        "zero_at_this_event": K == sp.zeros(3),
    }
    if hopf is not None:
        a, b, G = map(exact, hopf)
        require(min(a, b, G) > 0, "a, b and G must be positive")
        require(
            K == sp.diag(K[0, 0], K[0, 0], K[2, 2]),
            "Hopf requires the horizontal, horizontal, fibre principal frame",
        )
        R = sp.sqrt(sp.pi * a * b / 2)
        U, V = K[0, 0] / R, K[2, 2] / R
        peak = sp.simplify(R**3 * ((b / a**2) ** 2 + U * V) / (2 * G))
        # Both ends of this particular profile have a genuine zero limit.
        total = sp.simplify(2 * abs(peak))
        result.update(
            {
                "proper_rates": [str(U), str(V)],
                "signed_central_mass": str(peak),
                "hopf_variation": str(total),
                "approximation": str(total.evalf(17)),
            }
        )
    return result


def choose(i, z, t, L, bend, eps):
    """Intersect the open range of S with the closed observed interval."""
    require(
        t > 0 and L > 0 and bend > 0,
        "need t,L,lambda>0; the ordinary setting cannot identify a history",
    )
    require(eps >= 0, "epsilon must be nonnegative")
    x = L / t
    base = 1 + x**2 * (1 + bend * x) ** 2 / 5
    coeff = 4 * bend * x**3 * (3 + 2 * bend * x) / 15
    left, right = i / base, i / (base - coeff * F(4, 27))
    s = (max(z - eps, left) + min(z + eps, right)) / 2
    require(
        left < s < right and abs(z - s) <= eps,
        "no compatible reading in the open ordered sector",
    )
    return s, (base - i / s) / coeff


def bracket(D):
    """Exact bisection for f=-q. Both endpoints f=0 and f=1/3 are excluded."""
    require(0 < D < F(4, 27), "outside the ordered sector")
    a, b = F(0), F(1, 3)
    for _ in range(2048):
        mid = (a + b) / 2
        if mid**2 * (1 + mid) < D:
            a = mid
        else:
            b = mid
        if (b - a) * (1 << 144) < min(a, F(1, 3) - b):
            return a, b
    raise ValueError("input too near a sector boundary for this bisection budget")


def num(x):
    return mp.mpf(x.numerator) / x.denominator


def factors(y):
    """Equation (374), using symmetry on a quarter period; no subtraction of close numbers."""

    def mean(fn):
        def integrand(w):
            h = mp.cos(w) ** 2
            return h * fn(mp.sqrt(1 + y * h))

        return (2 / mp.pi) * mp.quad(integrand, [0, mp.pi / 2])

    excess = y * mean(lambda W: 1 / (W + 1))
    A = mp.expm1(mp.mpf("1.5") * mp.log1p(excess))
    B = mp.sqrt(1 + excess) * y * mean(lambda W: 1 / W)
    return A, B


def show(x):
    return mp.nstr(x, 18)


def forecast(i, z, t, L, bend, target, G, eps):
    """Equations (363), (367), (375). All input arguments are fractions."""
    require(G > 0 and target > 0, "G and the forecast time must be positive")
    require(
        not eps or t == L == bend == target == 1,
        "Theorem 105 covers noisy input only at unit t, L, lambda and target",
    )
    s, D = choose(i, z, t, L, bend, eps)
    lo, hi = bracket(D)
    with mp.workdps(66):
        f = num((lo + hi) / 2)
        gap = num(F(1, 3) - (lo + hi) / 2)
        r = (1 + f + mp.sqrt(3 * gap * (1 + f))) / 2
        p, q = f * (1 + f) / r, -f
        time = num(target)
        a, b, c = [time**k for k in (p, q, r)]
        h1, h2, h3 = [k / time for k in (p, q, r)]
        A, B = factors((c / a) ** 2)
        E = (mp.pi * a * b) ** mp.mpf("1.5") * (-h2) * (h1 * A + (h3 - h1) * B) / num(G)
        require(mp.isfinite(E) and E > 0, "unable to evaluate the positive variation")
        result = {
            "reference": str(i),
            "compatible_gain": str(s),
            "minus_determinant": str(D),
            "exact_bracket_minus_q": [str(lo), str(hi)],
            "u": show(r / p),
            "powers": list(map(show, (p, q, r))),
            "target": str(target),
            "scales": list(map(show, (a, b, c))),
            "proper_rates": list(map(show, (h1, h2, h3))),
            "corrugated_variation": show(E),
            "parallel_variation": "0",
        }
        if eps:
            C = mp.pi ** mp.mpf("1.5") * (A + B) / num(G)
            result["theorem_105_bound_before_roundoff"] = show(
                2 * C * mp.sqrt(5 * num(eps / i))
            )
        return result


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--pair",
        type=rational,
        nargs=2,
        required=True,
        metavar=("S", "O"),
        help="earlier raw gains in the units of (53)",
    )
    groups = parser.add_subparsers(dest="mode", required=True)
    for name in ("tensor", "hopf"):
        sub = groups.add_parser(
            name, help="decode (250)" if name == "tensor" else "evaluate (286)"
        )
        sub.add_argument(
            "samples",
            nargs=7,
            type=gain,
            metavar="S",
            help="zero then six positive unit offsets. Use a,b for a+b sqrt(5)",
        )
        if name == "hopf":
            sub.add_argument(
                "--geometry",
                type=rational,
                nargs=3,
                required=True,
                metavar=("a", "b", "G"),
                help="two measured scales and gravitational calibration",
            )
    sub = groups.add_parser("kasner", help="forecast the marked sector of Appendix E")
    sub.add_argument("sample", type=rational, metavar="S", help="one raw symmetry gain")
    sub.add_argument(
        "--setting", type=rational, nargs=3, required=True, metavar=("t", "L", "lambda")
    )
    sub.add_argument(
        "--target", type=rational, required=True, help="forecast proper time"
    )
    sub.add_argument(
        "--G", type=rational, required=True, help="positive gravitational calibration"
    )
    sub.add_argument(
        "--error",
        type=rational,
        default=F(0),
        help="absolute error of S. Unit setting and target only",
    )
    args = parser.parse_args()
    try:
        i = reference(args.pair)
        if args.mode == "kasner":
            obj = forecast(
                i, args.sample, *args.setting, args.target, args.G, args.error
            )
        else:
            obj = directional(i, args.samples, getattr(args, "geometry", None))
    except (ValueError, ArithmeticError) as exc:
        parser.error(str(exc))
    print(json.dumps(obj, indent=2, ensure_ascii=False))


if __name__ == "__main__":
    main()
