"""Coordinate checks on the moving spherical metrics in Appendix D.

Run in a fresh process. Derive mixed Einstein components from the raw
diagonal chart. Use those components (not a postulated balance law) in
the mass and work residuals. No numerical tolerance or network is used.
"""

import sympy as sp

import review_checks as audit

D = sp.diff
check = audit.check


def evolving():
    t, x, theta, phi = sp.symbols("t x theta phi", real=True)
    G = sp.Symbol("G", positive=True)
    n, X, Y = [sp.Function(label)(t) for label in ("N", "X", "Y")]
    f = sp.Function("f")(x)
    R = Y * f
    q = D(R, x) / X
    speed = D(R, t) / n
    longitudinal = D(X, t) / (n * X)
    angular = D(Y, t) / (n * Y)
    u = D(D(X, t) / n, t) / (n * X)
    v = D(D(Y, t) / n, t) / (n * Y)
    k = (1 - q**2) / R**2
    r = -D(q, x) / (X * R)
    diagonal = (-(n**2), X**2, R**2, (R * sp.sin(theta)) ** 2)
    mixed = audit.trace_reverse(audit.mixed_ricci((t, x, theta, phi), diagonal))
    # Orthonormal covariant components, with time direction future pointing.
    rho = k + 2 * r + 2 * longitudinal * angular + angular**2
    pr = -k - angular**2 - 2 * v
    pt = -r - longitudinal * angular - u - v
    j = 2 * (longitudinal - angular) * q / R
    expect = sp.diag(-rho, pr, pt, pt)
    expect[0, 1] = -X * j / n
    expect[1, 0] = n * j / X
    check("all mixed Einstein components for N(t), X(t), Y(t), f(x)", mixed - expect)
    m = R * (1 + speed**2 - q**2) / (2 * G)
    check(
        "spherical mass, pressure and flux with covariant frame signs",
        m - R**3 * (k + angular**2) / (2 * G),
        D(speed, t) / n - v * R,
        D(q, t) / n - (angular - longitudinal) * q,
        D(m, t) / n - R**2 / (2 * G) * (-speed * mixed[1, 1] + q * X / n * mixed[1, 0]),
    )
    a = sp.Function("a")(t)
    dilation = {n: 1, X: a, Y: a}
    m_a = m.subs(dilation).doit()
    v_a = D(a, t)
    ratio = m_a / (a * f)
    null = (mixed[1, 1] - mixed[0, 0]).subs(dilation).doit().subs(D(a, t, 2), 0)
    check(
        "dilation, coasting null contraction and outward mass ratio",
        m_a - a * f * (1 + v_a**2 * f**2 - D(f, x) ** 2) / (2 * G),
        v_a**2 - 2 * G * m_a / (a * f**3) - (D(f, x) ** 2 - 1) / f**2,
        mixed[1, 0].subs(dilation).doit(),
        null - 2 * (v_a**2 * f - D(f, x, 2)) / (a**2 * f),
        D(ratio, x) - D(f, x) * (v_a**2 * f - D(f, x, 2)) / G,
        D(ratio, x) - D(f, x) * a**2 * f * null / (2 * G),
    )
    tangent = (mixed[2, 2] - mixed[0, 0]).subs(dilation).doit().subs(D(a, t, 2), 0)
    check(
        "tangential null contraction and outward derivative of mass times radius",
        mixed[0, 2].subs(dilation).doit(),
        tangent
        - (f * (v_a**2 * f - D(f, x, 2)) + 1 + v_a**2 * f**2 - D(f, x) ** 2)
        / (a**2 * f**2),
        D(m_a * a * f, x) - a**4 * f**3 * D(f, x) * tangent / G,
    )
    # Vary the end profile at the same proper-time speed. Evaluate
    # the two null tests from separately derived coordinate components.
    b = sp.Symbol("b", real=True)
    y = sp.exp(-x)
    profile = sp.exp(x) - y / 4 + b * y**2
    end = {n: 1, X: t, Y: t, f: profile}
    sphere = m.subs(end).doit()
    radial_test = (mixed[1, 1] - mixed[0, 0]).subs(end).doit()
    angular_test = (mixed[2, 2] - mixed[0, 0]).subs(end).doit()
    amplitude = 3 + 5 * y**2 / 4 - 6 * b * y**3
    check(
        "moving ends, two null signs and the factored mass",
        D(profile, x) - (sp.exp(x) + y / 4 - 2 * b * y**2),
        D(profile, x, 2) - profile - 3 * b * y**2,
        sphere
        - t
        / (2 * G)
        * (1 - y**2 / 4 + b * y**3)
        * (6 * b + b * y**2 / 2 - 3 * b**2 * y**3),
        radial_test + 6 * b * y**2 / (t**2 * profile),
        angular_test - b * y * amplitude / (t**2 * profile**2),
        sp.limit(sp.expand(sphere), x, sp.oo) - 3 * b * t / G,
        sp.limit(amplitude, x, sp.oo) - 3,
    )
    check(
        "the zero member is vacuum with nonconstant scale",
        mixed.subs(end).doit().subs(b, 0),
        sphere.subs(b, 0),
        speed.subs(end).doit().subs(b, 0) - profile.subs(b, 0),
    )
    initial, velocity = sp.symbols("initial velocity", positive=True)
    base = initial * f * (1 + velocity**2 * f**2 - D(f, x) ** 2) / (2 * G)
    check(
        "two-time mass identity at finite radius",
        m_a - a / initial * base - a * f**3 / (2 * G) * (v_a**2 - velocity**2),
    )
    flat = {n: t, X: t, Y: t, f: x}
    flat_mass = m.subs(flat).doit()
    check(
        "flat radiation tensor, vanishing spatial curvature and sphere mass",
        mixed.subs(flat).doit() - sp.diag(-3, 1, 1, 1) / t**4,
        k.subs(flat).doit(),
        r.subs(flat).doit(),
        flat_mass - x**3 / (2 * G * t),
        D(flat_mass, t) + x**3 / (2 * G * t**2),
    )


def local():
    s, p = sp.symbols("s p", positive=True)
    k, r = sp.symbols("k r", real=True)
    mean = (k + 2 * r) / 3
    variance = ((k - mean) ** 2 + 2 * (r - mean) ** 2) / 3
    w = audit.response(s**2 * p)
    check(
        "one-probe inversion and two independent curvature combinations",
        sp.sqrt(sp.cancel(w / (1 - w))) / s**2 - p,
        variance - 2 * (k - r) ** 2 / 9,
        mean + 2 * (k - r) / 3 - k,
        mean.subs({k: 5, r: 2}) - mean.subs({k: 1, r: 4}),
        variance.subs({k: 5, r: 2}) - variance.subs({k: 1, r: 4}),
    )


if __name__ == "__main__":
    print(f"SymPy {sp.__version__}")
    local()
    evolving()
    print(
        f"PASS: {audit.group_count} groups, {audit.zero_count} exact scalar residuals."
    )
    print("Limit and monotonicity arguments are checked separately by Lean.")
