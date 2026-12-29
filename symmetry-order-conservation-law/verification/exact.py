"""Exact rational tests for Sections 17.7–17.11 of the bilingual paper.

Use NumPy for array operations only. All matrix and polynomial arithmetic here
is over Python integers and fractions. The user supplies a Hermitian pencil
B(x) and a real coordinate generator dx/dt = Lx. Completeness of the state
trajectory must be checked separately. No finite sampling in time is used.
"""

from __future__ import annotations

from fractions import Fraction as Q
from math import comb, prod
from numbers import Integral

import numpy as np


def rational(z):
    if isinstance(z, Integral):
        return Q(int(z))
    if isinstance(z, Q):
        return z
    raise TypeError("Supply integers or fractions.Fraction, never floats")


def exact_matrix(m):
    a = np.asarray(m, dtype=object)
    if a.ndim != 2 or a.shape[0] != a.shape[1]:
        raise ValueError("Square matrices required")
    b = np.empty_like(a)
    for k, z in np.ndenumerate(a):
        t = rational(z)
        b[k] = t.numerator if t.denominator == 1 else t
    return b


def realify(real, imaginary=None):
    """A+iB as [[A,-B],[B,A]]. Traces of Hermitian powers are doubled."""
    a = exact_matrix(real)
    b = np.zeros_like(a) if imaginary is None else exact_matrix(imaginary)
    if a.shape != b.shape or not (a == a.T).all() or not (b == -b.T).all():
        raise ValueError("Not a Hermitian pencil")
    return np.block([[a, -b], [b, a]])


def increment(alpha, j):
    return alpha[:j] + (alpha[j] + 1,) + alpha[j + 1 :]


def derive(poly, generator):
    """Directional derivative along the field x -> Lx in monomial form."""
    out = {}
    for a, c in poly.items():
        for i, n in enumerate(a):
            if not n:
                continue
            minus = a[:i] + (n - 1,) + a[i + 1 :]
            for j, v in enumerate(generator[i]):
                if v:
                    b = increment(minus, j)
                    out[b] = out.get(b, 0) + c * n * v
    return {a: v for a, v in out.items() if v}


def evaluate(poly, x):
    return sum(
        (c * prod(v**k for v, k in zip(x, a, strict=True)) for a, c in poly.items()),
        Q(0),
    )


def trace_polynomials(basis, dimension):
    """Yield the degree-m homogeneous polynomial Tr(B(x)^m) for m=1..d."""
    p = len(basis)
    powers = {(0,) * p: np.eye(2 * dimension, dtype=object)}
    for m in range(1, dimension + 1):
        new = {}
        for a, mat in powers.items():
            for j, b in enumerate(basis):
                key = increment(a, j)
                new[key] = new.get(key, 0) + mat @ b
        powers = new
        yield m, {a: Q(v, 2) for a, mat in new.items() if (v := mat.trace())}


def obstruction(pencil, generator, initial=None):
    """Return None for the law, or a nonzero derivative witness (m,k,value).

    Each pencil entry is (real_part,) or (real_part, imaginary_part).
    When initial is omitted, check ALL initial coordinates. In that case
    the returned value is the nonzero first-derivative polynomial. Reading
    the all-parameter result on physical histories uses the spanning and
    convexity assumptions in Corollary 7.
    """
    L = exact_matrix(generator)
    basis = [realify(*entry) for entry in pencil]
    p = len(basis)
    if not p or L.shape != (p, p):
        raise ValueError("Generator must act on pencil coordinates")
    d = len(basis[0]) // 2
    if d == 0 or any(a.shape != (2 * d, 2 * d) for a in basis):
        raise ValueError("Inconsistent dimension")
    if initial is not None:
        x = list(map(rational, initial))
        if len(x) != p:
            raise ValueError("Wrong number of coordinates")
    for m, poly in trace_polynomials(basis, d):
        count = comb(p + m - 1, m) if initial is not None else 1
        for k in range(1, count + 1):
            poly = derive(poly, L)
            if not poly:
                break
            if initial is None:
                return m, k, poly
            value = evaluate(poly, x)
            if value:
                return m, k, value
    return None


def order_indicators():
    """Check cyclic weights from Theorem 20, including both orientations.

    Labels are zero-indexed and the first is fixed to remove cyclic repeats.
    All weights are rational. The two reference examples use an orthonormal
    Hermitian basis I,X,Z divided by sqrt(2). Basis factors occur in pairs.
    """
    from itertools import pairwise, permutations
    from math import factorial

    total = 0
    for m in range(4, 10):
        r = m // 2
        a, b = Q(1, 3), Q(2, 3)

        def f(k, m=m, a=a, b=b):
            # diag(a,b) as reference, two identical insertions summed over
            # all three basis matrices. The diagonal terms contribute a
            # constant, and the X term varies strictly with distance.
            return (
                a ** (m - 2)
                + b ** (m - 2)
                + (a ** (k - 1) * b ** (m - k - 1) + b ** (k - 1) * a ** (m - k - 1))
                / 2
            )

        values = [f(j) for j in range(1, r + 1)]
        if not all(x > y for x, y in pairwise(values)):
            raise AssertionError("Distance values not strictly ordered")
        flag = {
            k: prod((f(k) - u) / (values[0] - u) for u in values[1:])
            for k in range(1, r + 1)
        }
        if flag != {i: Q(int(i == 1)) for i in range(1, r + 1)}:
            raise AssertionError(flag)
        # For a commuting reference I/2 there are nine basis pairs.
        # Two ordered pairs (X,Z) and (Z,X) change sign upon alternation.
        C = Q(9, 2) * Q(1, 2) ** (m - 4)
        D = Q(5, 2) * Q(1, 2) ** (m - 4)
        alternation = {
            (v, w, y): (C - (D if v < w < y or y < w < v else C)) / (C - D)
            for v, w, y in permutations(range(1, m), 3)
        }
        target = {(0, *range(1, m)), (0, *reversed(range(1, m)))}
        count = 0
        for tail in permutations(range(1, m)):
            seq = (0,) + tail
            pos = [0] * m
            for i, j in enumerate(seq):
                pos[j] = i
            keep1 = keep2 = 1
            for j in range(m - 2):
                k = abs(pos[j] - pos[j + 1])
                if not flag[min(k, m - k)]:
                    keep1 = 0
                    break
            for j in range(2, m - 1):
                if not alternation[pos[1], pos[j], pos[j + 1]]:
                    keep2 = 0
                    break
            if keep1 != keep2 or keep1 != int(seq in target):
                raise AssertionError((seq, keep1, keep2))
            count += 1
        if count != factorial(m - 1):
            raise AssertionError(count)
        total += count
    print(f"PASS  {total} cyclic orders of lengths 4 through 9, both indicators")


def worked_examples():
    eye2 = np.eye(2, dtype=object)
    basis = [(eye2,), (eye2[::-1],), (np.diag([1, -1]),)]
    turn = [[0, 0, 0], [0, 0, -1], [0, 1, 0]]
    elliptic = [[0, 0, 0], [0, 0, 3], [0, Q(-1, 3), 0]]
    if obstruction(basis, turn) is not None:
        raise AssertionError("Rotation must conserve every spectrum")
    if obstruction(basis, elliptic, [Q(1, 2), 0, 0]) is not None:
        raise AssertionError("The stationary center must pass")
    if obstruction(basis, elliptic) != (2, 1, {(0, 1, 1): Q(32, 3)}):
        raise AssertionError("Elliptic generator has the wrong first polynomial")
    print("PASS  circular rotation, stationary center, elliptic polynomial")
    result = obstruction(basis, elliptic, [Q(1, 2), 0, Q(1, 8)])
    if result != (2, 2, Q(1, 2)):
        raise AssertionError(result)
    print(f"PASS  elliptic signal, time in radians: s_2''(0) = {result[2]}")
    a = np.array(
        [[0, 1, 2, 0], [0, 0, 1, -1], [0, 0, 0, 2], [0, 0, 0, 0]], dtype=object
    )

    def harmonic(b):
        return [
            (np.eye(len(b), dtype=object),),
            (b + b.T,),
            (np.zeros_like(b), b - b.T),
        ]

    if obstruction(harmonic(a), turn) is not None:
        raise AssertionError("Example 7 must be isospectral")
    print("PASS  Example 7, every single-system coordinate")
    pair = harmonic(np.kron(a, a))
    result = obstruction(pair, 2 * np.array(turn), [Q(1, 16), Q(1, 256), 0])
    if result != (5, 2, Q(-2880, 256**5)):
        raise AssertionError(result)
    print(f"PASS  correlated pair: s_5''(0) = {result[2]}")
    # A nonzero first moment derivative also has to be detected.
    if obstruction([(eye2,)], [[1]], [Q(1, 2)]) != (1, 1, 1):
        raise AssertionError("The trace condition was missed")
    try:
        obstruction([(eye2,)], [[1.0]], [Q(1, 2)])
    except TypeError:
        pass
    else:
        raise AssertionError("Floating-point input should be rejected")
    print("PASS  trace and input-type controls")


if __name__ == "__main__":
    worked_examples()
    order_indicators()
