"""Independent symbolic cross-checks for Part II, using exact arithmetic.

This script recomputes local equations, observations and examples. The
universal implications and the optimization over unrestricted spaces
are checked in Lean. This file has no dependence on Lean output or PDFs.
"""

import sympy as sp

import review_checks as audit

check = audit.check
D = sp.diff
R = sp.Rational


def experimental():
    u, v = sp.symbols("u v", real=True)
    x, y, z, w = sp.symbols("x y z w", real=True)
    c = sp.Matrix([u, -u, v, -v])
    a = sp.Matrix([x, y, z, w])
    p, q = (sp.ones(4, 1) + c) / 4, (sp.ones(4, 1) - c) / 4
    risk = sum((p[i] * (1 - a[i]) ** 2 + q[i] * (1 + a[i]) ** 2) / 2 for i in range(4))
    gain = 1 - risk
    check(
        "normalized four-outcome laws, risk and the two optimal tests",
        sum(p) - 1,
        sum(q) - 1,
        risk - 1 + c.dot(c) / 4 - (a - c).dot(a - c) / 4,
        gain.subs(dict(zip(a, c))) - (u**2 + v**2) / 2,
        gain.subs({w: z}) - u**2 / 2 + ((x - u) ** 2 + (y + u) ** 2 + 2 * z**2) / 4,
    )
    b = sp.Matrix([u, -u, 0, 0])
    resid = c.dot(a) / 2 - b.dot(a) / 2 - a.dot(a) / 4
    check(
        "residual fit and loss of contrast when the two labels are erased",
        resid - v**2 / 2 + (a - c + b).dot(a - c + b) / 4,
        gain.subs({w: x, y: x, z: x}) + x**2,
        R(1, 2) * (u**2 + v**2) - c.dot(c) / 4,
    )
    j, k, L = sp.symbols("j k L", positive=True)

    def correct(m, n):
        i = (m / (1 + m + n) + n / (1 + m + n)) / 2
        return 2 * i / (1 - 2 * i)

    first, second = correct(j / L, k / L), correct(j / L, 2 * k / L)
    check(
        "two-arm inverse, two settings and the degenerate single setting",
        correct(j, k) - j - k,
        L * (2 * first - second) - j,
        L * (second - first) - k,
        correct(j, k) - correct(k, j),
    )


def matrices():
    a, x, y = sp.symbols("a x y", positive=True)

    def f(z):
        return (z - a) ** 2 / (2 * (z + a))

    check(
        "strict tangent identity for the fixed-white quantum statistic",
        D(f(x), x) - R(1, 2) + 2 * a**2 / (x + a) ** 2,
        f(x)
        - f(y)
        - D(f(y), y) * (x - y)
        - 2 * a**2 * (x - y) ** 2 / ((x + a) * (y + a) ** 2),
        f(0).subs(a, R(1, 2)) + f(1).subs(a, R(1, 2)) - R(1, 3),
    )
    # Solve the normal equation on a noncommuting, complex qubit pair.
    imag = sp.I
    p = sp.Matrix([[3, 1], [1, 1]]) / 4
    q = sp.Matrix([[2, imag], [-imag, 3]]) / 5
    avg, signal = (p + q) / 2, (p - q) / 2
    h, k, imag_part, r = sp.symbols("h k imag_part r", real=True)
    A = sp.Matrix([[h, k + imag * imag_part], [k - imag * imag_part, r]])
    gain = sp.expand(sp.trace(2 * signal * A - avg * A * A))
    sol = sp.solve(
        [D(gain, v) for v in (h, k, imag_part, r)], (h, k, imag_part, r), dict=True
    )[0]
    B = A.subs(sol)
    unit = sp.Matrix([[3, 4 * imag], [4 * imag, 3]]) / 5

    def rot(m):
        return unit * m * unit.H

    optimum = gain.subs(sol)
    check(
        "complex qubit optimum, squared loss gap and unitary transport",
        p.trace() - 1,
        q.trace() - 1,
        p.det() - R(1, 8),
        q.det() - R(1, 5),
        avg * B + B * avg - 2 * signal,
        optimum - gain - sp.trace(avg * (A - B) ** 2),
        unit * unit.H - sp.eye(2),
        optimum - sp.trace(2 * rot(signal) * rot(B) - rot(avg) * rot(B) ** 2),
        optimum - sp.trace(signal * B),
    )


def surface():
    z = sp.Symbol("z", real=True)
    E, F, H = [sp.Function(name)(z) for name in ("E", "F", "H")]
    q = sp.Matrix([[E, F], [F, H]])
    area = sp.sqrt(q.det())
    a, R0, G = sp.symbols("a R0 G", positive=True)
    C, v, b, w, U, Q = sp.symbols("C v b w U Q", real=True)

    def hawking(R, c):
        return R / (2 * G) * (1 + c / (16 * sp.pi))

    def moving(s, u):
        return hawking(s * R0, 16 * sp.pi * R0**2 * u**2 - C)

    check(
        "nondiagonal area metric, null expansions and nonround dilation",
        D(area, z) / area - (q.inv() * D(q, z)).trace() / 2,
        (a**2 * q).det() - a**4 * q.det(),
        hawking(R0, 4 * sp.pi * R0**2 * (2 * (U + Q) / R0) * (2 * (U - Q) / R0))
        - R0 * (1 + U**2 - Q**2) / (2 * G),
        moving(a, v) - a / b * moving(b, w) - a * R0**3 * (v**2 - w**2) / (2 * G),
    )
    t, x = sp.symbols("t x", real=True)
    Rf, Xf = [sp.Function(name)(x) for name in ("R", "X")]
    L, B, N = [sp.Function(name)(t, x) for name in ("L", "B", "N")]
    radius = Rf * L
    du, dq = D(radius, t) / N, D(radius, x) / (B * Xf)
    mass = radius / (2 * G) * (1 + du**2 - dq**2)
    m0 = Rf / (2 * G) * (1 - (D(Rf, x) / Xf) ** 2)
    check(
        "independent radial and angular strains in the normal two-metric",
        -(du**2)
        + dq**2
        - sp.trace(
            sp.diag(-(N**2), (B * Xf) ** 2).inv()
            * sp.Matrix([D(radius, t), D(radius, x)])
            * sp.Matrix([[D(radius, t), D(radius, x)]])
        ),
        dq - (D(Rf, x) * L + Rf * D(L, x)) / (B * Xf),
        mass - L * m0 - radius / (2 * G) * (du**2 + (D(Rf, x) / Xf) ** 2 - dq**2),
        mass.subs({L: 1, B: 1}).doit() - m0,
    )


def proper_round():
    t, x, theta, phi = sp.symbols("t x theta phi", real=True)
    a = sp.Function("a")(t)
    v, w = D(a, t), D(a, t, 2)
    G = sp.Symbol("G", positive=True)
    diagonal = (
        -sp.Integer(1),
        a**2,
        (a * sp.sin(x)) ** 2,
        (a * sp.sin(x) * sp.sin(theta)) ** 2,
    )
    tensor = audit.trace_reverse(audit.mixed_ricci((t, x, theta, phi), diagonal))
    rho = 3 * (1 + v**2) / (8 * sp.pi * G * a**2)
    p = -(1 + v**2 + 2 * a * w) / (8 * sp.pi * G * a**2)
    check(
        "all mixed Einstein entries of the closed proper-time metric",
        tensor - 8 * sp.pi * G * sp.diag(-rho, p, p, p),
    )
    K, V = rho + p, (rho - p) / 2
    check(
        "autonomous scalar stress and field equation from metric derivatives",
        K / 2 + V - rho,
        K / 2 - V - p,
        3 * v / a * K + D(K, t) / 2 + D(V, t),
    )
    r = a * sp.sin(x)
    mass = r / (2 * G) * (1 + D(r, t) ** 2 - (D(r, x) / a) ** 2)
    peak = a * (1 + v**2) / (2 * G)
    check(
        "geometric sphere mass, pressure work and two oriented caps",
        mass - peak * sp.sin(x) ** 3,
        mass - 4 * sp.pi * r**3 * rho / 3,
        D(mass, t) + 4 * sp.pi * r**2 * D(r, t) * p,
        mass.subs(x, 0),
        mass.subs(x, sp.pi),
        sp.integrate(D(mass, x), (x, 0, sp.pi / 2))
        - sp.integrate(D(mass, x), (x, sp.pi / 2, sp.pi))
        - 2 * peak,
    )
    cyc = 1 + (4 * sp.sin(2 * t) - sp.sin(3 * t) - sp.sin(t)) / 128
    speed = (8 * sp.cos(2 * t) - 3 * sp.cos(3 * t) - sp.cos(t)) / 128
    acc = (-16 * sp.sin(2 * t) + 9 * sp.sin(3 * t) + sp.sin(t)) / 128
    obs = cyc * (1 + D(cyc, t) ** 2) / (2 * G)
    zero, later = [obs.subs(t, at) for at in (0, sp.pi)]
    check(
        "one history, two expanding observations and exact lower bound",
        D(cyc, t) - speed,
        D(cyc, t, 2) - acc,
        cyc.subs(t, 0) - 1,
        cyc.subs(t, sp.pi) - 1,
        speed.subs(t, 0) - R(1, 32),
        speed.subs(t, sp.pi) - R(3, 32),
        zero - 1025 / (2048 * G),
        later - 1033 / (2048 * G),
        later - zero - 1 / (256 * G),
        2 * (later - zero) - 1 / (128 * G),
        (later + zero) / 2 - zero - 1 / (512 * G),
    )


def gas():
    t = sp.Symbol("t", real=True)
    a, E = sp.Function("a")(t), sp.Function("E")(t)
    m, k, b, c, r = sp.symbols("m k b c r", positive=True)
    redshift = E * D(E, t) + (E**2 - m**2) * D(a, t) / a
    eps = sp.sqrt(m**2 + (k / b) ** 2)
    lo = sp.sqrt(m**2 + (k / c) ** 2)
    check(
        "geodesic redshift, shell dispersion and both sharp scale bounds",
        D(a**2 * (E**2 - m**2), t) - 2 * a**2 * redshift,
        eps**2 - lo**2 - k**2 * (c**2 - b**2) / (b**2 * c**2),
        lo**2 - (b / c) ** 2 * eps**2 - m**2 * (c**2 - b**2) / c**2,
        eps.subs(k, 0) - m,
        eps.subs(m, 0) - k / b,
        D(eps, b) + k**2 / (eps * b**3),
        4 * sp.pi * b**3 / 3 * r * eps / (2 * sp.pi**2 * b**3)
        - 2 * r * eps / (3 * sp.pi),
    )


def tide():
    chi = sp.Symbol("chi", real=True)
    a, G, b = sp.symbols("a G b", positive=True)
    r, n = a * sp.sin(chi), 1 + b * sp.cos(chi)
    p = (-3 + 2 / n) / (8 * sp.pi * G * a**2)
    space = r / (2 * G) * (1 - (D(r, chi) / a) ** 2)
    active = r**3 / G * D(n, chi) / (a * n) * D(r, chi) / (a * r)
    check(
        "fixed spatial metric and pressure-dependent tidal calibration",
        space - a * sp.sin(chi) ** 3 / (2 * G),
        active + a * b * sp.cos(chi) * sp.sin(chi) ** 3 / (G * n),
        active - space - 4 * sp.pi * r**3 * p,
        active.subs(b, 0),
        active.subs(chi, sp.pi / 3) + 3 * sp.sqrt(3) * a * b / (8 * G * (2 + b)),
    )


if __name__ == "__main__":
    print(f"SymPy {sp.__version__}")
    experimental()
    matrices()
    surface()
    proper_round()
    gas()
    tide()
    print(
        f"PASS: {audit.group_count} groups, {audit.zero_count} exact scalar residuals."
    )
    print(
        "Universal quantifiers, inequalities and limits are checked separately by Lean."
    )
