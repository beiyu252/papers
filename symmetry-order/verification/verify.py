#!/usr/bin/env python3
"""Reproduce the algebra and experiments in the symmetry–order preprint.

The default checks use SymPy and mpmath, with no network calls.  --lean also
asks Lake to run the proof checker in the sibling formal project.  Prepare
the pinned Lean/Mathlib project as explained in README.md before that step.
Failures are fatal even under 'python -O'.  No numerical sample is counted
as a theorem about arbitrary channels or arbitrary spacetimes.
"""

from __future__ import annotations

import argparse
import hashlib
from functools import lru_cache
from pathlib import Path
import re
import sys
import subprocess

import mpmath as mp
import sympy as s

from editions import FILES, appendix, check_editions, match_counts, supplement_counts

ROOT = Path(__file__).resolve().parent
R = s.Rational
pi = s.pi
diff = s.diff


class Audit:
    def __init__(self):
        self.groups = 0
        self.scalars = 0
        self.inequalities = 0
        self.numerics = 0

    def ck(self, label, terms):
        """Verify a list of symbolic residuals; handle trigonometric identities too."""
        terms = list(terms)
        if not terms:
            raise ValueError(f"empty check: {label}")
        for j, e in enumerate(terms, 1):
            if e == 0:
                continue
            v = s.factor(s.cancel(e))
            if v != 0:
                v = s.simplify(s.trigsimp(v))
            if v != 0:
                v = s.simplify(s.expand_trig(v))
            if v != 0:
                raise ArithmeticError(f"{label}, residual {j}: {v}")
        self.scalars += len(terms)
        self.groups += 1
        print(f"  {self.groups:02d}  {label}  [{len(terms)}]")

    def require(self, condition, label):
        if not bool(condition):
            raise ArithmeticError(label)
        self.inequalities += 1

    def near(self, label, actual, expected, tol):
        if not mp.isfinite(actual) or abs(actual - expected) > mp.mpf(tol):
            raise ArithmeticError(f"{label}: {actual} vs {expected} (tolerance {tol})")
        self.numerics += 1


def phi(y):
    return y**2 / (1 + y**2)


def f(c, x):
    return x**2 / (1 + c * x**2)


def hs(X):
    return s.trace(X * X.H)


def response(X, c):
    XX = X * X
    return s.trace(XX * (s.eye(X.rows) + c * XX).inv())


def channel(K, X):
    return sum((B * X * B.H for B in K), s.zeros(X.rows))


def comm(A, B):
    return A * B - B * A


def quantum(audit):
    ck = audit.ck
    print("\n[1] Projections, detector, majorization and the qubit cut-off")
    t = s.symbols("theta", real=True)
    x, y, c, z, b = s.symbols("x y c z b", real=True)
    e = s.Matrix([s.cos(t), s.sin(t)])
    rho = e * e.T
    Z = s.diag(1, -1)
    avg = (rho + Z * rho * Z) / 2
    ck(
        "Eq. 1: phase group and orthogonal remainder",
        [
            hs(avg) - 1 + s.sin(2 * t) ** 2 / 2,
            hs(rho - avg) - s.sin(2 * t) ** 2 / 2,
            s.trace(avg * (rho - avg)),
            hs(avg) + hs(rho - avg) - hs(rho),
            hs(rho - avg) - hs(rho - Z * rho * Z) / 4,
        ],
    )
    k = s.symbols("k", integer=True, positive=True)
    A = phi(y)
    ck(
        "Eqs. 2-3: scale composition, flow and moment recurrence",
        [
            phi(b**2 * y) - b**4 * A / (1 + (b**4 - 1) * A),
            phi(b**2 * x) - b**4 * f(b**4, x),
            2 * y * diff(A, y) - 4 * A * (1 - A),
            2 * y * diff(A**k, y) - 4 * k * (A**k - A ** (k + 1)),
            *[
                sum((-1) ** j * s.binomial(n, j) * y ** (j + 1) for j in range(n + 1))
                - y * (1 - y) ** n
                for n in range(1, 7)
            ],
        ],
    )
    den = (1 + c * x * x) ** 2 * (1 + c * y * y) ** 2
    num = 1 - 2 * c * x * y - c**2 * x * y * (x**2 + x * y + y**2)
    ck(
        "Eqs. 6-7: derivative, numerator and denominator bounds reduced to factors",
        [
            (diff(f(c, x), x) - diff(f(c, y), y)) * den - 2 * (x - y) * num,
            num
            - (1 + c / 4) * (1 - 3 * c / 4)
            - 2 * c * (R(1, 4) - x * y)
            - c**2
            * ((R(1, 4) - x * y) * (R(3, 4) - x * y) + x * y * (1 - (x + y) ** 2)),
            1
            + c
            - (1 + c * x * x) * (1 + c * y * y)
            - c * (1 - (x + y) ** 2)
            - c * x * y * (2 - c * x * y),
            1 - 4 * x * y - (x - y) ** 2 - (1 - (x + y) ** 2),
        ],
    )
    # Check both polarized summation-by-parts identities on symbolic vectors.
    a = s.symbols("a:5")
    h = s.symbols("h:4")
    H = (0, *h, 0)
    d = [H[i + 1] - H[i] for i in range(5)]
    w = [a[i] - d[i] for i in range(5)]
    delta = sum(v * v - u * u for v, u in zip(a, w))
    sq = sum(v * v for v in d)
    ck(
        "Eq. 8: summation by parts on five symbolic components",
        [
            delta + sq - 2 * sum(h[i] * (a[i] - a[i + 1]) for i in range(4)),
            delta - sq - 2 * sum(h[i] * (w[i] - w[i + 1]) for i in range(4)),
        ],
    )
    for spec in [(R(3, 4), R(1, 4), 0), (1, 0, 0), (R(1, 2), R(1, 3), R(1, 6))]:
        for u0 in (R(1, 2), R(3, 4), R(9, 10)):
            target = [u0 * xi + (1 - u0) / 3 for xi in spec]
            gap = min(xx - yy for xx, yy in zip(spec, spec[1:]) if xx > yy)
            for C in [s.S.Zero, R(1, 5), s.S.One, R(4, 3)]:
                kval = ((1 + C / 4) * (1 - 3 * C / 4) + C * gap**2 / 8) / (1 + C) ** 2
                lhs = sum(f(C, vv) - f(C, uu) for vv, uu in zip(spec, target))
                rhs = kval * (
                    sum(vv * vv for vv in spec) - sum(uu * uu for uu in target)
                )
                audit.require(lhs >= rhs > 0, "majorization, Eq. 8")
    xp = R(1, 2) + z
    xm = R(1, 2) - z
    v = x * (1 - x)
    ck(
        "Eqs. 9-10: both identities as rational functions",
        [
            f(c, xp)
            + f(c, xm)
            - 2 * f(c, R(1, 2))
            - z
            * z
            * (4 - 3 * c + 4 * c * z * z)
            / (2 * (1 + c / 4) * (1 + c * xp * xp) * (1 + c * xm * xm)),
            f(c, x)
            + f(c, 1 - x)
            - f(c, 1)
            - v
            * (c * (c + 2) * v - 2)
            / ((1 + c) * (1 + c * x * x) * (1 + c * (1 - x) ** 2)),
        ],
    )
    print("\n[2] Explicit trace-preserving channels and the stability identities")
    identity = s.eye(2)
    u = identity / 2
    D = s.diag(R(3, 4), R(1, 4))
    plus = s.Matrix([1, 1]) / s.sqrt(2)
    minus = Z * plus
    P = plus * plus.H
    Q = identity - P
    E0 = s.diag(1, 0)
    E1 = identity - E0

    def tp(K):
        return sum((B.H * B for B in K), s.zeros(2)) - identity

    # z=1/4 at c=16/11.  The second family spans c=2 and c>2.
    K = [P, plus * minus.H / s.sqrt(2), Q / s.sqrt(2)]
    C = R(16, 11)
    ck(
        "Sec. 6: nonunital channel with three equal readouts",
        [
            *tp(K),
            *(channel(K, u) - R(3, 4) * P - R(1, 4) * Q),
            *[response(channel(K, X), C) - response(X, C) for X in (u, D, P)],
        ],
    )
    audit.require(hs(channel(K, u) - u) > 0, "nonunital witness")
    for C in [s.Integer(2), s.Integer(4)]:
        xx = (1 + s.sqrt(1 - 8 / (C * (C + 2)))) / 2
        K = [
            s.sqrt(2 * xx - 1) * identity,
            s.sqrt(2 - 2 * xx) * E0,
            s.sqrt(2 - 2 * xx) * E1,
        ]
        ck(
            f"Sec. 6: dephasing family at c={C}",
            [*tp(K), *[response(channel(K, X), C) - response(X, C) for X in (u, D, P)]],
        )
        audit.require(s.simplify(hs(channel(K, P))) < 1, "strictly mixed witness")

    # A nonunital complex channel. Sum over ALL Kraus pairs, including a=b.
    K = [s.diag(1, 3 * s.I / 5), s.Matrix([[0, R(4, 5)], [0, 0]])]
    pairs = [A.H * B for A in K for B in K]
    W = channel(K, identity) - identity
    tau = s.Matrix(2, 2, lambda i, j: s.trace(K[i].H * K[j]) / 2)
    diff2 = sum(hs(C - s.trace(C) * identity / 2) for C in pairs)
    ck(
        "Eqs. 14-15: Kraus Gram and trace corrections",
        [
            *tp(K),
            s.trace(tau) - 1,
            sum(hs(C) for C in pairs) - hs(channel(K, identity)),
            diff2 - hs(W) - 2 * (1 - hs(tau)),
        ],
    )
    for X, name in (
        (D, "D"),
        (P, "P+"),
        (s.Matrix([[4, 1 + s.I], [1 - s.I, 1]]) / 5, "complex"),
    ):
        ck(
            f"Eq. 14: commutator sum ({name})",
            [
                sum(hs(comm(X, C)) for C in pairs) / 2
                - s.trace(channel(K, X * X) * channel(K, identity))
                + hs(channel(K, X))
            ],
        )
    for C in pairs:
        L = s.diag(*C.diagonal())
        N = C - L
        center = s.trace(C) * identity / 2
        audit.require(hs(comm(P, N)) <= hs(N), "projection commutator")
        audit.require(
            hs(C - center) <= 12 * hs(comm(D, C)) + 2 * hs(comm(P, C)), "Eq. 15"
        )
        audit.require(hs(comm(P, L)) == hs(L - center), "diagonal commutator")
    CK = [identity / s.sqrt(3), s.sqrt(R(2, 3)) * Z]
    X = s.Matrix([[x, 1 + s.I], [z, 1 - s.I]])
    Y = channel(CK, X)
    Zs = [Y * B - B * X for B in CK]
    ck(
        "Eq. 32: matrix defect for a dephasing map",
        [
            *tp(CK),
            *(sum((U * U.H for U in Zs), s.zeros(2)) - channel(CK, X * X.H) + Y * Y.H),
        ],
    )
    # Isospectrality of D along the sharpness family holds at every t.
    tt = s.symbols("t", positive=True)
    bt = tt / (2 * (1 + s.sqrt(1 - tt**2)))
    zz = tt**2 * (1 + (1 - 2 * bt) ** 2) / 16

    # On 0<t<1 the output is Hermitian; use trace of its square below.
    def qubit_err(C, zz):
        return (
            zz
            * (4 - 3 * C + 4 * C * zz)
            / (2 * (1 + C / 4) * ((1 + C * (R(1, 4) + zz)) ** 2 - C**2 * zz))
        )

    def Et(X):
        return (1 - tt) * X + tt * (
            s.trace(P * X) * P + s.trace(Q * X) * s.diag(1 - bt, bt)
        )

    ck(
        "Sec. 9: isospectrality, displacement and exact leading powers",
        [
            (1 - 2 * tt * bt) ** 2 + tt**2 - 1,
            *(Et(P) - P),
            Et(D).det() - D.det(),
            s.trace((Et(u) - u) ** 2) - 2 * zz,
            s.limit(zz / tt**2, tt, 0) - R(1, 8),
            s.limit(qubit_err(s.S.One, zz) / tt**2, tt, 0) - R(4, 125),
            s.limit(qubit_err(R(4, 3), zz) / tt**4, tt, 0) - R(9, 512),
        ],
    )
    X = s.Matrix([[4, 1 + s.I], [1 - s.I, 1]]) / 5
    ck(
        "Eq. 16 and the unbounded excitation example",
        [
            2 * hs((X + P) / 2) - hs(X) / 2 - hs(P) / 2 - s.trace(X * P),
            s.summation(2 ** (-k), (k, 1, s.oo)) - 1,
            s.summation(2**k * 2 ** (-k), (k, 1, 7)) - 7,
        ],
    )


def geometry(audit):
    ck = audit.ck
    print("\n[3] Scale integrals")
    r, t, y, a, z, G, x, v, eta = s.symbols("r t y a z G x v eta", positive=True)

    def fn(n, x):
        return s.Function(n)(x)

    ck(
        "Eqs. 4, 19, 24: two scale integrals and the cubic kernel",
        [
            s.integrate(1 / (1 + x**4), (x, 0, s.oo)) - pi / (2 * s.sqrt(2)),
            s.integrate(x / (1 + x**4), (x, 0, s.oo)) - pi / 4,
            s.integrate(x**2 / (1 + x**6), (x, 0, s.oo)) - pi / 6,
            (phi(x**2 * y) / x**4).subs(x, z / s.sqrt(y)) / s.sqrt(y)
            - y ** R(3, 2) / (1 + z**4),
            (phi(x**2 * y) / x**3).subs(x, z / s.sqrt(y)) / s.sqrt(y)
            - z * y / (1 + z**4),
        ],
    )
    print("\n[4] Four-dimensional geometry with time-dependent lapse")
    th, ph = s.symbols("theta phi", real=True)
    C = (t, z, th, ph)
    N = s.Function("N")(t, z)
    r0 = fn("r", z)
    q = diff(r0, z)
    g = s.diag(-(N**2), 1, r0**2, r0**2 * s.sin(th) ** 2)
    ginv = g.inv()

    @lru_cache(None)
    def Gamma(i, j, k):
        return s.factor(
            sum(
                ginv[i, b]
                * (diff(g[b, k], C[j]) + diff(g[b, j], C[k]) - diff(g[j, k], C[b]))
                / 2
                for b in range(4)
            )
        )

    @lru_cache(None)
    def ri(i, j, k, ell):
        return s.factor(
            diff(Gamma(i, ell, j), C[k])
            - diff(Gamma(i, k, j), C[ell])
            + sum(
                Gamma(i, k, m) * Gamma(m, ell, j) - Gamma(i, ell, m) * Gamma(m, k, j)
                for m in range(4)
            )
        )

    Ric = s.Matrix(4, 4, lambda i, j: s.simplify(sum(ri(b, i, b, j) for b in range(4))))
    curv = s.factor(s.trace(ginv * Ric))
    EE = (ginv * Ric - s.eye(4) * curv / 2).applyfunc(s.factor)
    kt = (1 - q * q) / r0**2
    kr = -diff(q, z) / r0
    lnN = diff(N, z) / N
    den = kt + 2 * kr
    press = 2 * q / r0 * lnN - kt
    side = diff(N, z, 2) / N + q / r0 * lnN - kr
    ck(
        "all mixed components of the Einstein tensor",
        EE - s.diag(-den, press, side, side),
    )
    ck(
        "sectional curvatures, mass derivative, local pressure relation",
        [
            ri(2, 3, 2, 3) / (r0**2 * s.sin(th) ** 2) - kt,
            ri(2, 1, 2, 1) - kr,
            ri(3, 1, 3, 1) - kr,
            diff(r0 * (1 - q**2) / (2 * G), z) - r0**2 * q * den / (2 * G),
            diff(press, z) + (den + press) * lnN + 2 * q / r0 * (press - side),
        ],
    )

    # Tidal measurements in the static normal and in two opposite boost directions.
    def T(w):
        e = s.Matrix([1 / N, 0, w / r0, 0]) / s.sqrt(1 - w * w)
        return sum(ri(3, i, 3, j) * e[i] * e[j] for i in range(4) for j in range(4))

    ck(
        "opposite local massive probes isolate the tangential curvature",
        [((1 - v * v) * (T(v) + T(-v)) / 2 - T(0)) / v**2 - kt],
    )
    # Orthonormal tetrad along the equator. Momentum unit = 1.
    gamma = 1 / s.sqrt(1 - v * v)
    n = s.Matrix([1 / N, 0, 0, 0])
    er = s.Matrix([0, 1, 0, 0])
    ep = s.Matrix([0, 0, 0, 1 / r0])
    U = gamma * (n + v * ep)
    Z = gamma * (v * n + ep)

    def inner(A, B):
        return (A.T * g * B)[0].subs(th, pi / 2)

    def cov(B):
        return s.Matrix(
            [
                sum(
                    U[j]
                    * (diff(B[i], C[j]) + sum(Gamma(i, j, k) * B[k] for k in range(4)))
                    for j in range(4)
                ).subs(th, pi / 2)
                for i in range(4)
            ]
        )

    ck(
        "geodesic constraint and the rotation rate of a transported spin",
        [
            inner(U, U) + 1,
            inner(U, Z),
            inner(Z, Z) - 1,
            *(cov(U) - gamma**2 * (lnN - v * v * q / r0) * er),
            inner(cov(er), Z) / U[3] - gamma * (q - r0 * lnN),
            inner(cov(Z), er) / U[3] + gamma * (q - r0 * lnN),
            gamma * (q - v**2 * q) - q / gamma,
        ],
    )
    m = fn("m", r)
    ur = G * m / r
    P = 1 - 2 * ur
    ww = ur / P
    lp = ww / r
    ck(
        "cluster density, stress, spin and two mass calibrations",
        [
            -diff(P, r) / r + (1 - P) / r**2 - 2 * G * diff(m, r) / r**2,
            2 * P * lp / r - (1 - P) / r**2,
            P * (diff(lp, r) + lp**2 + lp / r)
            + diff(P, r) * (lp + 1 / r) / 2
            - G * diff(m, r) * ww / r**2,
            P * (1 - ww) - (1 - 3 * ur),
            ww / (1 + 2 * ww) - ur,
            r * (1 - P * (1 - ww)) / (3 * G) - m,
            diff(r**2 * ur / (1 - 3 * ur), r)
            - r * (ur * (1 - 6 * ur) + G * diff(m, r)) / (1 - 3 * ur) ** 2,
        ],
    )
    k0 = 2 * G * m / r**3
    k1 = G * diff(m, r) / r**2 - G * m / r**3
    A = (k0 + 2 * k1) / 3
    B = s.sqrt(2) * (k0 - k1) / 3
    ck(
        "rotation average, trace-free norm and radial constraint",
        [
            A - 2 * G * diff(m, r) / (3 * r**2),
            ((k0 - A) ** 2 + 2 * (k1 - A) ** 2) / 3 - B**2,
            k0 - A - s.sqrt(2) * B,
            r * diff(k0, r) + 3 * s.sqrt(2) * B,
            diff(r**3 * k0, r) - 3 * r**2 * A,
            k0**2 + 2 * k1**2 - 3 * (A * A + B * B),
        ],
    )
    print("\n[5] Closed universes and the homogeneous cylinder")
    N3 = 1 + eta * s.tanh(t / a) * s.cos(z / a)
    r3 = a * s.sin(z / a)

    def extr(expr):
        return s.trigsimp(expr.subs({r0: r3, N: N3}).doit())

    ck(
        "closed three-sphere curvature and stress including variable lapse",
        [
            extr(kt) - 1 / a**2,
            extr(kr) - 1 / a**2,
            extr(den) - 3 / a**2,
            extr(press) - (-3 + 2 / N3) / a**2,
            extr(side) - (-3 + 2 / N3) / a**2,
            extr(curv) - (12 - 6 / N3) / a**2,
            diff((12 - 6 / N3) / a**2, t).subs(t, 0) - 6 * eta * s.cos(z / a) / a**3,
            diff((12 - 6 / N3) / a**2, z).subs(t, 0),
        ],
    )
    ck(
        "sphere energies and product sectional curvatures",
        [
            s.integrate(4 * pi * a**3 * s.sin(y) ** 2, (y, 0, pi)) - 2 * pi**2 * a**3,
            2 * s.integrate(R(3, 2) * a / G * s.cos(y) * s.sin(y) ** 2, (y, 0, pi / 2))
            - a / G,
            2 * pi**2 * a**3 * 3 / (8 * pi * G * a**2) - 3 * pi * a / (4 * G),
            den.subs(r0, a).doit() - 1 / a**2,
            press.subs({r0: a, N: 1}).doit() + 1 / a**2,
            side.subs({r0: a, N: 1}).doit(),
        ],
    )

    # The embeddings are smooth at the poles. The coordinates below are local.
    sphere = s.Matrix(
        [
            s.cos(z / a),
            s.sin(z / a) * s.cos(th),
            s.sin(z / a) * s.sin(th) * s.cos(ph),
            s.sin(z / a) * s.sin(th) * s.sin(ph),
        ]
    )
    h3 = s.diag(1, r3**2, r3**2 * s.sin(th) ** 2)
    jac = sphere.jacobian((z, th, ph))
    C0 = 1 / (8 * pi * G * a * a)
    Lam = 2 * C0 / N3
    ck(
        "Sec. 18: induced metric, scalar constraint, pressure and multiplier",
        [
            (sphere.T * sphere)[0] - 1,
            *(a * a * jac.T * jac - h3),
            s.trace(h3.inv() * jac.T * jac) - 3 / a**2,
            N3 * Lam - 2 * C0,
            Lam - 3 * C0 - C0 * (-3 + 2 / N3),
        ],
    )
    vol = r3**2 * s.sin(th)

    def lap(Y):
        return (
            sum(
                diff(vol * diff(Y, dj) / h3[i, i], dj)
                for i, dj in enumerate((z, th, ph))
            )
            / vol
        )

    ck(
        "Sec. 18: all four components of the sphere harmonic map",
        [lap(Y) + 3 * Y / a**2 for Y in sphere],
    )
    ck(
        "Secs. 18-20: closed and cylindrical signals",
        [
            (2 * pi**2 * a**3) * (pi / (2 * s.sqrt(2))) / a**3 - pi**3 / s.sqrt(2),
            (r3**3 / (2 * a * a * G)).subs(z, a * pi / 2) - a / (2 * G),
            ((1 / a**2 - 1 / (3 * a**2)) ** 2 + 2 / (3 * a**2) ** 2) / 3
            - 2 / (9 * a**4),
            2 / (a**2) * a * a * C0 / 2 - C0,
        ],
    )
    print("\n[6] Calibration, asymptotic estimates and the divergent-mass family")
    # B above is the signed anisotropy. The local response is even in B.
    sig, lam = s.symbols("sigma lam", positive=True)
    W = G * sig**2 * m / r**3
    ck(
        "Eqs. 24-27: exact coefficients, threshold and tail reduction",
        [
            pi / 4 * 4 * pi * r * r * A - 2 * pi * pi * G * diff(m, r) / 3,
            4 * pi * s.sqrt(2) * G * pi / 6 - 2 * s.sqrt(2) * pi * pi * G / 3,
            r * diff(W, r) + 3 * W - G * sig**2 * diff(m, r) / r**2,
            s.sqrt(2) * r * diff(W, r) / 3 + sig**2 * B,
            y / 2 - phi(y) - y * (1 - y) ** 2 / (2 * (1 + y * y)),
            phi(s.sqrt(2) * y / 3)
            - 2 * y**2 / 27
            - 4 * y * y * (9 - y * y) / (27 * (9 + 2 * y * y)),
            s.integrate(x**-4, (x, r, s.oo)) - 1 / (3 * r**3),
            (pi / (2 * s.sqrt(2))) * 4 * pi * 2 ** R(3, 2) * R(2, 3) - 8 * pi * pi / 3,
        ],
    )
    zz = x * x / (1 + x * x)
    ll = 1 + s.log(1 + x * x)
    profile = x * zz / ll
    u = lam * zz / ll
    ck(
        "Eq. 28: positive-slope factors, lapse and exact tail primitive",
        [
            diff(ll - zz, x) - 2 * x**3 / (1 + x * x) ** 2,
            x * diff(profile, x) / profile - 3 + 2 * zz * (1 + 1 / ll),
            3 - 2 * y * (1 + 1 / (1 + y)) - (1 - y) * (3 + 2 * y) / (1 + y),
            u / (x * (1 - 2 * u))
            - lam * diff(ll, x) / (2 * ll)
            - 2 * u**2 / (x * (1 - 2 * u)),
            diff(2 / s.sqrt(s.log(x)), x) + 1 / (x * s.log(x) ** R(3, 2)),
            s.limit(profile / x**3, x, 0) - 1,
            s.limit(2 * profile * s.log(x) / x, x, s.oo) - 1,
        ],
    )
    Pstep = 1 / (1 + s.exp(1 / x - 1 / (1 - x)))
    ck(
        "Secs. 17 and 20: smooth step and shell normalization",
        [Pstep.subs(x, R(1, 2)) - R(1, 2), diff(Pstep, x).subs(x, R(1, 2)) - 2],
    )


def examples(audit, manuscript=None):
    """Numerical stress tests, not proofs of existence or convergence."""
    print("\n[7] Independent quadratures of the measurements in the appendix")
    mp.mp.dps = 42
    lam = mp.mpf(1) / 16
    sq2 = mp.sqrt(2)

    # In units a=G=1 the finite comparison profile has m = lam*x^3/(1+x^2)^(3/2).
    # Its unweighted proper matter energy differs from the calibrated mass.
    def dm(t):
        return 3 * mp.sin(t) ** 2 * mp.cos(t)

    proper = mp.quad(
        lambda t: dm(t) / mp.sqrt(1 - 2 * lam * mp.sin(t) ** 2 * mp.cos(t)),
        [0, mp.pi / 6, mp.pi / 2],
    )
    audit.near("weighted S integral", mp.quad(dm, [0, mp.pi / 2]), 1, "1e-36")
    audit.require(proper > 1, "positive binding correction")
    print("  proper / calibrated =", mp.nstr(proper, 17))

    @lru_cache(None)
    def nodes(n):
        X, W = mp.gauss_quadrature(n, "legendre")
        return tuple(zip(X, W))

    def panels(breaks, n):
        bounds = sorted(set(map(mp.mpf, breaks)))
        for low, hi in zip(bounds, bounds[1:]):
            c = (hi + low) / 2
            h = (hi - low) / 2
            for x, w in nodes(n):
                yield c + x * h, w * h

    def finite(S, n, step):
        # Integrate in log radius. The lower and upper omissions are < 1e-30
        # on the displayed grid (Phi<=1 below, Phi<=v^2 and q>0.8 above).
        ss = mp.mpf(S) ** 2
        accS = mp.mpf(0)
        accO = mp.mpf(0)
        h = mp.mpf(step)
        limits = [-26, 50, mp.log(S) * 2 / 3, mp.log(S) * 2 / 5]
        limits.extend(h * k for k in range(-70, 100) if -26 < h * k < 50)
        for logx, w in panels(limits, n):
            x = mp.exp(logx)
            base = 1 + x * x
            q = mp.sqrt(1 - 2 * lam * x * x / (base * mp.sqrt(base)))
            den = base**2 * mp.sqrt(base)
            A = 2 * lam / den
            B = sq2 * lam * x * x / den
            factor = 4 * mp.pi * w * x**3 / (ss * q)
            accS += factor * phi(ss * A)
            accO += factor * phi(ss * B)
        pref = 3 / (2 * sq2 * mp.pi**2 * lam)
        return pref * accO, pref * (accO + accS)

    print("  s/a         O estimate/M         total estimate/M")
    data = []
    for S in (100, 10000, 100000000):
        o, total = finite(S, 42, "1.19")
        oo, both = finite(S, 36, "0.83")
        audit.near("O grids", o, oo, "1e-18")
        audit.near("sum grids", total, both, "1e-18")
        audit.require(total > o > 0, "positive signal pair")
        data.append((S, o, total))
        print(f"  {S:<11} {mp.nstr(o, 16):<21} {mp.nstr(total, 16)}")
    audit.near("large-s O readout", o, 1, "0.000002")
    audit.near("large-s total readout", total, 1, "0.00001")

    def log_moments(n, power):
        # Eq. (28). At t=log(x)>1, u=t^(-1/power) maps the infinite tail
        # to a finite interval. Use log1p and exp(-2t), never exp(+2t).
        JS = mp.mpf(0)
        JO = mp.mpf(0)

        def add(Z, L, weight):
            nonlocal JS, JO
            q = mp.sqrt(1 - 2 * lam * Z / L)
            slope = 3 - 2 * Z * (1 + 1 / L)
            # x^2 times A and B
            a2 = 2 * lam * Z * slope / (3 * L)
            b2 = sq2 * lam * Z * (3 - slope) / (3 * L)
            coef = 4 * mp.pi * (mp.pi / (2 * sq2)) * weight / q
            JS += coef * a2 * mp.sqrt(a2)
            JO += coef * b2 * mp.sqrt(b2)

        for x, w in panels([0, "0.25", 1, 2, mp.e], n):
            add(x * x / (1 + x * x), 1 + mp.log1p(x * x), w / x)
        for u, w in panels([0, "0.2", "0.4", "0.6", "0.8", 1], n):
            t = u ** (-power)
            a = mp.exp(-2 * t)
            add(1 / (1 + a), 1 + 2 * t + mp.log1p(a), w * power * t / u)
        return JS, JO

    js, jo = log_moments(42, 2)
    ks, ko = log_moments(36, 4)
    audit.near("log tail JS", js, ks, "1e-24")
    audit.near("log tail JO", jo, ko, "1e-24")
    audit.require(js > 0 and jo > 0, "finite positive readings")
    print("  Eq. 28, JS =", mp.nstr(js, 17), " JO =", mp.nstr(jo, 17))
    p = mp.quad(lambda y: abs(mp.cos(y)) * mp.sin(y) ** 2, [0, mp.pi / 2, mp.pi])
    audit.near("closed sphere variation", 3 * p / 2, 1, "1e-36")
    print("  Eq. 31, G/a times maximum and variation = 0.5, " + mp.nstr(3 * p / 2, 10))

    if manuscript is not None:
        # Cross-check the rounded numbers printed in the submitted appendix.
        rows, other = appendix(manuscript)
        if len(rows) != len(data):
            raise ArithmeticError("Unexpected number of rows in Appendix A.1")
        for (s0, o0, t0), (S, o, total) in zip(rows, data):
            if int(s0.replace(" ", "")) != S:
                raise ArithmeticError(f"Unexpected measurement scale {s0}")
            audit.near(f"A.1 O, s={S}", o, mp.mpf(o0), "5e-11")
            audit.near(f"A.1 total, s={S}", total, mp.mpf(t0), "5e-11")
        if len(other) != 3:
            raise ArithmeticError("Unexpected number of quoted integral values")
        for label, measured, printed in zip(
            ["proper", "JS", "JO"], [proper, js, jo], other
        ):
            audit.near("appendix " + label, measured, mp.mpf(printed), "5e-11")
        print(
            "  All nine reported appendix values agree in both editions after rounding."
        )


def check_files():
    manifest = ROOT / "paper.sha256"
    base = ROOT.parent
    paths = set()
    for row in manifest.read_text("utf-8").splitlines():
        digest, name = row.split("  ", 1)
        path = (base / name).resolve()
        if (
            not path.is_relative_to(base)
            or name in paths
            or not re.fullmatch("[0-9a-f]{64}", digest)
        ):
            raise ValueError("Invalid paper manifest")
        if hashlib.sha256(path.read_bytes()).hexdigest() != digest:
            raise ArithmeticError("File differs from the preprint: " + name)
        paths.add(name)
    if paths != FILES:
        raise ArithmeticError("Incomplete paper manifest")
    check_editions(ROOT)
    from size_plot import figure, OUTPUT

    if OUTPUT.read_bytes() != figure().encode("utf-8"):
        raise ArithmeticError("Figure 28 differs from its two formulas")
    from prediction_plots import figures

    for svg, content in figures().items():
        if svg.read_bytes() != content.encode("utf-8"):
            raise ArithmeticError(
                f"Prediction figure {svg.name} differs from its formulas"
            )
    from rate_plots import figures as rate_figures

    for svg, content in rate_figures().items():
        if svg.read_bytes() != content.encode("utf-8"):
            raise ArithmeticError(f"Rate figure {svg.name} differs from its formulas")
    from sharp_plots import figures as sharp_figures

    for svg, content in sharp_figures().items():
        if svg.read_bytes() != content.encode("utf-8"):
            raise ArithmeticError(
                f"Two-rate figure {svg.name} differs from its formulas"
            )
    from directional_plots import figures as directional_figures

    for svg, content in directional_figures().items():
        if svg.read_bytes() != content.encode("utf-8"):
            raise ArithmeticError(
                f"Directional figure {svg.name} differs from its formulas"
            )
    from kasner_plots import figures as kasner_figures

    for svg, content in kasner_figures().items():
        if svg.read_bytes() != content.encode("utf-8"):
            raise ArithmeticError(
                f"Triaxial figure {svg.name} differs from its formulas"
            )
    from intrinsic_plots import figures as intrinsic_figures

    for svg, content in intrinsic_figures().items():
        if svg.read_bytes() != content.encode("utf-8"):
            raise ArithmeticError(
                f"Nonlinear figure {svg.name} differs from its formulas"
            )
    from reaction_plots import figures as reaction_figures

    for svg, content in reaction_figures().items():
        if svg.read_bytes() != content.encode("utf-8"):
            raise ArithmeticError(
                f"Backreaction figure {svg.name} differs from its formulas"
            )
    from control_plot import FIGURES as controller_draw
    from editions import CONTROL_FIGURES

    for name in CONTROL_FIGURES:
        svg = ROOT / ("control-" + name + ".svg")
        if svg.read_bytes() != controller_draw[name]().encode("utf-8"):
            raise ArithmeticError(f"Controller figure {name} differs from its formulas")
    from network_plot import FIGURES as network_draw
    from calibration_plot import FIGURES as calibration_draw
    from editions import CIRCUIT_FIGURES

    for name in CIRCUIT_FIGURES:
        collection, stem = name.split("-", 1)
        draw = {"network": network_draw, "calibration": calibration_draw}[collection]
        if (ROOT / (name + ".svg")).read_bytes() != draw[stem]().encode("utf-8"):
            raise ArithmeticError(f"Figure {name} differs from its formulas")
    print("  Rebuilt Figures 6–62, exact SVG matches.")
    print(
        "  All 205 printed Lean extracts match the original source in both languages and formats."
    )
    print("  Checked preprint files:", len(paths))
    print(
        "  Chinese and English equations, figures, source references and appendix values agree."
    )


def run_supplements(check_files: bool):
    """Use separate processes so that the supplements cannot share counters."""
    totals = []
    for script, record in [
        ("review_checks.py", "REVIEW.txt"),
        ("moving_checks.py", "MOVING.txt"),
        ("prediction_checks.py", "PREDICTION.txt"),
        ("rate_checks.py", "RATE.txt"),
        ("sharp_checks.py", "SHARP.txt"),
        ("directional_checks.py", "DIRECTIONAL.txt"),
        ("kasner_checks.py", "KASNER.txt"),
        ("intrinsic_checks.py", "INTRINSIC.txt"),
        ("reaction_checks.py", "REACTION.txt"),
    ]:
        result = subprocess.run(
            [sys.executable, "-B", str(ROOT / script)],
            cwd=ROOT,
            text=True,
            encoding="utf-8",
            stdout=subprocess.PIPE,
            check=True,
        )
        counts = supplement_counts(result.stdout)
        if (
            check_files
            and result.stdout.strip() != (ROOT / record).read_text("utf-8").strip()
        ):
            raise ValueError(f"Live symbolic results differ from {record}")
        print(f"  {script}: {counts[0]} groups, {counts[1]} exact residuals.")
        totals.extend(counts)
    if check_files:
        match_counts({4: totals})


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--lean", action="store_true", help="also run the pinned Lean 4 formalization"
    )
    parser.add_argument(
        "--check-files",
        action="store_true",
        help="check both editions and the shared figures against the SHA-256 manifest",
    )
    args = parser.parse_args()
    print(
        f"Python {sys.version.split()[0]}, SymPy {s.__version__}, mpmath {mp.__version__}"
    )
    if args.check_files:
        check_files()
    audit = Audit()
    quantum(audit)
    geometry(audit)
    examples(
        audit,
        (ROOT.parent / "paper.md").read_text("utf-8") if args.check_files else None,
    )
    if args.check_files:
        match_counts(
            {3: [audit.groups, audit.scalars, audit.inequalities, audit.numerics]}
        )
    print(
        "\n[8] Appendices D–G and Parts II–IV, independent symbolic checks", flush=True
    )
    run_supplements(args.check_files)
    if args.lean:
        from check_lean import check_lean

        print("\n[9] Lean build, kernel replay and proof index", flush=True)
        check_lean()
    print(
        f"\nPASS: main suite, {audit.groups} groups, {audit.scalars} exact scalar residuals, "
        f"{audit.inequalities} assertions and {audit.numerics} numerical comparisons."
    )
    print(
        "Lean: passed."
        if args.lean
        else "Lean: not requested. Use --lean for formal verification."
    )
    print(
        "Scope: see README.md. Numerical experiments do not prove the general integral claims."
    )


if __name__ == "__main__":
    main()
