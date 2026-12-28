"""Recover a current gain and a spherical mass from simultaneous exterior gains.

An algebraic receiver for Appendix F, equations (572)-(575).
Run with --help for units and examples. Requires Python 3.10+ only.
"""

import argparse
from dataclasses import dataclass
from fractions import Fraction as F
from math import isqrt
import json


CAP = F(1, 2)


@dataclass(frozen=True)
class Band:
    radius: F
    lo: F
    hi: F

    @property
    def x(self):
        return self.radius**6

    def lower(self, k):
        return self.lo * (1 + k / self.x)

    def upper(self, k):
        return self.hi * (1 + k / self.x)


def rational(s):
    if isinstance(s, (bool, float)):
        raise ValueError("use rational or decimal strings instead of floats")
    try:
        return F(s)
    except (ValueError, TypeError, ZeroDivisionError) as err:
        raise ValueError(f"invalid rational value {s!r}") from err


def bracket(q, bits):
    """Gap at most 2**(-bits), exact for rational square roots."""
    if q < 0:
        raise ValueError("negative square")
    a, b = q.numerator, q.denominator
    u, v = isqrt(a), isqrt(b)
    if u * u == a and v * v == b:
        return F(u, v), F(u, v)
    scale = 1 << bits
    t = isqrt(a * scale**2 // b)
    lo, hi = F(t, scale), F(t + 1, scale)
    if not (lo**2 < q < hi**2):
        raise ArithmeticError("invalid root bounds")
    return lo, hi


def clip(span, c, d):
    """Intersect a closed interval with c*k <= d. None means empty."""
    if span is None:
        return None
    lo, hi = span
    if c < 0:
        lo = max(lo, d / c)
    elif c > 0:
        hi = min(hi, d / c)
    elif d < 0:
        return None
    return (lo, hi) if lo <= hi else None


def signals(bands, fixed=None):
    """Exact projection for k >= 0. Optionally fix the current sum to fixed."""
    upper = min(e.x * (CAP / e.lo - 1) for e in bands)
    if upper < 0:
        return None
    span = F(0), upper
    for e in bands:
        if fixed is None:
            for f in bands:
                span = clip(span, e.lo / e.x - f.hi / f.x, f.hi - e.lo)
        else:
            span = clip(span, e.lo / e.x, fixed - e.lo)
            span = clip(span, -e.hi / e.x, e.hi - fixed)
        if span is None:
            break
    return span


def gains(bands, k):
    """Exact vertical section. Sections at the two k extremes give the i extremes."""
    return max(e.lower(k) for e in bands), min(CAP, *(e.upper(k) for e in bands))


def strings(a):
    return None if a is None else [str(x) for x in a]


def receive(observations, G="1", stored=None, bits=80):
    """Rows are (areal radius, gain) or (areal radius, lower gain, upper gain).

    All radii are exact. Returns marginal intervals, not a Cartesian product.
    A dark output is a separate branch and has no mass value or bound.
    """
    G = rational(G)
    if G <= 0:
        raise ValueError("G must be positive")
    if not isinstance(bits, int) or isinstance(bits, bool) or not 1 <= bits <= 1024:
        raise ValueError("bits must be an integer from 1 to 1024")
    if stored is not None:
        stored = rational(stored)
        if not 0 <= stored <= CAP:
            raise ValueError("stored sum must lie in [0,1/2]")
    bands = []
    for row in observations:
        if len(row) not in (2, 3):
            raise ValueError("expected a radius and either one gain or two bounds")
        r, lo, *upper = map(rational, row)
        hi = upper[0] if upper else lo
        if r <= 0:
            raise ValueError("areal radii must be positive")
        if not 0 <= lo <= hi <= CAP:
            raise ValueError("require 0 <= lower <= upper <= 1/2")
        if lo == 0 and hi != 0:
            raise ValueError("use strictly positive lower bounds or exact dark gains")
        bands.append(Band(r, lo, hi))
    bands.sort(key=lambda e: e.radius)
    if len(bands) < 2 or len({e.radius for e in bands}) != len(bands):
        raise ValueError("supply at least two distinct radii, each once")
    out = {"radii": strings(e.radius for e in bands), "G": str(G)}
    if any(e.lo == 0 for e in bands):
        if not all(e.hi == 0 for e in bands):
            raise ValueError("incompatible dark and positive gains")
        out.update(
            status="dark",
            current_sum=["0", "0"],
            signal=None,
            mass_squared=None,
            mass_enclosure=None,
            strictly_positive_mass=None,
        )
        if stored is not None:
            out["stored_sum"] = str(stored)
            out["stored_compatible"] = stored == 0
        return out

    span = signals(bands)
    if span is None:
        raise ValueError("no common normalized gain and nonnegative squared mass")
    k0, k1 = span
    i0, i1 = gains(bands, k0)[0], gains(bands, k1)[1]
    for i, k in ((i0, k0), (i1, k1)):
        if not (0 < i <= CAP and all(e.lower(k) <= i <= e.upper(k) for e in bands)):
            raise ArithmeticError("missing endpoint witness")
    q0, q1 = [5 * k / (36 * G**2) for k in span]
    out.update(
        status="unique" if k0 == k1 and i0 == i1 else "bounded",
        current_sum=strings((i0, i1)),
        signal=strings(span),
        mass_squared=strings((q0, q1)),
        mass_enclosure=strings((bracket(q0, bits)[0], bracket(q1, bits)[1])),
        strictly_positive_mass=k0 > 0,
        sqrt_bits=bits,
    )
    if stored is not None:
        old = signals(bands, stored)
        out.update(
            stored_sum=str(stored),
            stored_compatible=old is not None,
            signal_if_stored=strings(old),
        )
        if all(e.lo == e.hi for e in bands):
            out["stored_residuals"] = strings(
                e.x * (stored / e.lo - 1) - k0 for e in bands
            )
    return out


def main(argv=None):
    p = argparse.ArgumentParser(
        description=__doc__,
        epilog=(
            "Same time, exterior and preparation pair, in the fixed units of Appendix F. "
            "Give exact fractions, integers or decimal strings. No test of spherical "
            "symmetry, source conditions or isolation is implicit. Example: "
            "python two_sphere.py --sphere 1 1/4 --sphere 2 32/65 --stored 1/3"
        ),
    )
    p.add_argument(
        "--sphere",
        nargs=2,
        action="append",
        default=[],
        metavar=("R", "S"),
        help="exact radius and symmetry gain, repeat for each sphere",
    )
    p.add_argument(
        "--band",
        nargs=3,
        action="append",
        default=[],
        metavar=("R", "LO", "HI"),
        help="exact radius and closed positive gain interval, repeat as needed",
    )
    p.add_argument(
        "--G", default="1", help="positive gravitational constant in chosen units"
    )
    p.add_argument("--stored", help="optional old sum, tested only after decoding")
    p.add_argument(
        "--bits", type=int, default=80, help="binary places for outward root bounds"
    )
    o = p.parse_args(argv)
    try:
        ans = receive([*o.sphere, *o.band], o.G, o.stored, o.bits)
    except ValueError as err:
        p.error(str(err))
    print(json.dumps(ans, indent=2))


if __name__ == "__main__":
    main()
