"""Independent exact checks for the change-rate experiments in Part III.

In particular we recompute the Einstein tensor in a coordinate basis and
differentiate the material Lagrangian along the identity map. Lean uses a
moving orthonormal frame. No Lean output or paper text enters these checks.
"""

import sympy as s
import review_checks as audit

check, D, R = audit.check, s.diff, s.Rational


def detector():
    x, t, y, z, d, i = s.symbols("x t y z d i", real=True)
    a, b = s.symbols("a b", real=True)

    def gain(a, b):
        return (2 * d * a - a * a - b * b) / 2

    n = s.Matrix([1, x])
    P = n * n.T / (1 + x * x)
    J = 2 * P - s.eye(2)
    base = s.Matrix([d, 0])
    check(
        "fixed and odd scores under the cost-preserving reflection",
        J * J - s.eye(2),
        J.T * J - s.eye(2),
        J * n - n,
        J * s.Matrix([-x, 1]) + s.Matrix([-x, 1]),
        gain(a, x * a)
        - d**2 / (2 * (1 + x**2))
        + (1 + x**2) * (a - d / (1 + x**2)) ** 2 / 2,
        (base - P * base).dot(base - P * base) - d * d * x * x / (1 + x * x),
    )
    S = i / (1 + x * x)
    T = i * (1 + x) ** 2 / (2 * (1 + x * x))
    check(
        "circle, signed inversion, scale change and derivative",
        (2 * S - i) ** 2 + (2 * T - i) ** 2 - i * i,
        2 * T - i - 2 * x * S,
        i / S - 1 - x * x,
        i / S.subs(x, t * x) - 1 - t * t * (i / S - 1),
        D(S, x) + 2 * i * x / (1 + x * x) ** 2,
    )
    old = [1, 0, 0, 0, 0, 0]
    new = [s.sqrt(3), 1, 1, 1, 1, 1]
    check(
        "identical six sparse readings from two different preparations",
        *(
            S.subs({x: u, i: R(1, 4)}) - S.subs({x: v, i: R(1, 2)})
            for u, v in zip(old, new)
        ),
    )
    check(
        "resolution of the previous two visits",
        S.subs(x, R(1, 32)) - 1024 * i / 1025,
        S.subs(x, R(3, 32)) - 1024 * i / 1033,
        i / S.subs(x, R(3, 32)) - i / S.subs(x, R(1, 32)) - R(1, 128),
    )


def quantum():
    # A trace state is not used in the weak-contrast calculation.
    t, u, v, w, a, b = s.symbols("t u v w a b", real=True)
    X, Y, Z = (
        s.Matrix([[0, 1], [1, 0]]),
        s.Matrix([[0, -s.I], [s.I, 0]]),
        s.diag(1, -1),
    )
    ident = s.eye(2)
    rho = (ident + R(1, 2) * Z) / 2
    H = X + Y + Z - ident / 2
    A = u * X + v * Y + w * Z

    def avg(m):
        return s.trace(rho * m)

    norm = 1 + t**2 * avg(H**2)
    p, q = [((ident + c * H) * rho * (ident + c * H)) / norm for c in (t, -t)]
    L = s.trace((p - q) * (2 * t * A)) / 2
    Q = s.trace((p + q) * (2 * t * A) ** 2) / 2
    check(
        "nontracial weak perturbations, exact normalization and fourth-order remainder",
        avg(H),
        s.trace(p) - 1,
        s.trace(q) - 1,
        norm * (2 * L - Q)
        - 4 * t**2 * (avg(H**2) - avg((A - H) ** 2) - t**2 * avg(H * A**2 * H)),
    )
    check(
        "anticommuting qubit and independent copy",
        (X * Z + Z * X) / 2,
        X**2 - ident,
        s.trace(X) / 2,
        s.trace(X**2) / 2 - 1,
        R(1, 2) / (1 + 1**2) - R(1, 4),
    )
    B = 2 * ident + Z
    C = a * X + b * Z
    P, Q = A + C, A - C
    weight = avg(B.H * B)

    def m(V):
        return avg((V * B).H * (V * B)) / weight

    def gain(V):
        return R(1, 2) / (1 + t * t * m(V))

    diff = (R(1, 2) / gain(A) - R(1, 2) / gain(C)) / t**2
    check(
        "radius first, noncommuting null rates and filtered moment decoder",
        (P * Q + Q * P) / 2 - A**2 + C**2,
        diff - m(A) + m(C),
        weight * (1 + diff) - avg(B.H * (ident + A**2 - C**2) * B),
    )
    # Reversing filter and rate can change an observable prediction.
    check(
        "ordering witness, the two experiments differ by four",
        avg(X * B**2 * X) - avg(B * X**2 * B) + 4,
        avg(X * B**2 * X) - 3,
        weight - 7,
    )


def calibration():
    r, G, z, k = s.symbols("R G z k", positive=True)
    p, q, c, d = s.symbols("p q c d", real=True)
    x, y, v, u, w, f = s.symbols("x y v u w f", real=True)

    def F(x, y):
        return r * (1 + x * y) / (2 * G)

    slope = 1 / s.sqrt(1 + 2 * z)
    check(
        "boost, flat normalization, orbit limit and trapped extension",
        F(z * p, q / z) - F(p, q),
        F(1, -1),
        s.limit(F(slope, -slope) / z, z, 0, dir="+") - r / G,
        (F(1, 1) + r / G) - 2 * F(1, 1),
    )
    diag = s.diag(1, -1, -1)

    def M(x, y, v):
        return s.Matrix([[x + y, v], [v, x - y]])

    A, B = s.Matrix([x, y, v]), s.Matrix([u, w, f])
    T, S = M(x, y, v), M(u, w, f)
    check(
        "polarization and the tangent sectional curvature term",
        ((A + B).T * diag * (A - B))[0] - T.det() + S.det(),
        T.det() - (x * x - y * y - v * v),
        M(1, 1, 0).det(),
        (s.Matrix([p, 0, 0]).T * diag * s.Matrix([q, 0, 0]))[0] - p * q,
    )
    v0, a, x1, y1 = s.symbols("v0 a x1 y1", positive=True)
    C = 1 + v0 * v0
    check(
        "dust and radiation reach opposite algebraic turning bounds",
        s.solve(2 * G * (a * C / (2 * G)) - r, r)[0] - a * C,
        a * C * a / (a * s.sqrt(C)) - a * s.sqrt(C),
        F(v0, v0).subs(r, a) - a * C / (2 * G),
        (r * x1 / (2 * G) - r / a * (a * y1 / (2 * G))) - r / (2 * G) * (x1 - y1),
    )


def spacetime():
    t, x, y, z = s.symbols("t chi theta phi", real=True)
    X, L = (s.Function(n)(t, x) for n in ("X", "R"))
    coords = t, x, y, z
    metric = [-s.S.One, X**2, L**2, L**2 * s.sin(y) ** 2]
    mixed = audit.trace_reverse(audit.mixed_ricci(coords, metric))

    def radial(f):
        return D(f, x) / X

    A, B = D(X, t) / X, D(L, t) / L
    Q = radial(L)
    U, V = D(X, t, 2) / X, D(L, t, 2) / L
    K, J = (1 - Q**2) / L**2, -radial(Q) / L
    rho = K + 2 * J + 2 * A * B + B**2
    j = 2 * ((A - B) * Q / L - radial(B))
    p, q = -K - B**2 - 2 * V, -J - A * B - U - V
    predicted = s.diag(-rho, p, q, q)
    predicted[0, 1], predicted[1, 0] = -X * j, j / X
    check(
        "all sixteen mixed Einstein entries from coordinate Christoffel symbols",
        mixed - predicted,
    )
    H = s.diag(*metric) * (predicted + 2 * s.eye(4))
    V0 = (rho - p - 2 * q) / 2 - 2
    volume = X * L**2 * s.sin(y)
    check(
        "target tensor, scalar potential and stress",
        sum(H[i, i] / g for i, g in enumerate(metric)) / 2 + V0 - 2,
        H[1, 0] - H[0, 1],
        H - 2 * s.diag(*metric) - s.diag(*metric) * predicted,
    )

    def equation(a):
        divergence = sum(
            D(volume * H[i, a] / g, coords[i]) for i, g in enumerate(metric)
        )
        trace = sum(D(H[i, i], coords[a]) / g for i, g in enumerate(metric))
        return divergence / volume - trace / 2 - D(V0, coords[a])

    check(
        "four Euler equations by coordinate differentiation of the sigma model",
        *(equation(a) for a in range(4)),
    )
    check(
        "sectional curvature interpretation and angular mass",
        L**3 * (K + B**2) - L * (1 + D(L, t) ** 2 - Q**2),
    )


def shear():
    z, e = s.symbols("z epsilon", real=True)
    a, f, fp, D0, G = s.symbols("a f fd D G", real=True)
    w = 1 + f * z
    B = w**2 * (1 + 3 * f * z)
    X = a / w**2
    R2 = a**2 * w**2 * z
    Q2 = B**2 * (1 - z)
    K = (1 - Q2) / R2
    L = w * (B - 2 * (1 - z) * D(B, z)) / a**2
    diff = s.cancel((L - K) * a * a * w * w / z)
    check(
        "regularity at both poles and exact volume",
        X * R2 - a**3 * z,
        K.subs(z, 1) - 1 / (a**2 * (1 + f) ** 2),
        s.limit(K, z, 0) - L.subs(z, 0),
        s.denom(diff) - 1,
        s.cancel((X**2 - a * a * w * w) / z).subs(z, 0) + 6 * a * a * f,
    )
    ca = fp * z / w
    A, T = D0 - 2 * ca, D0 + ca
    check(
        "equal expansion traces, momentum flux and radial gradient",
        A + 2 * T - 3 * D0,
        2 * D(T, z) / X - 2 * fp / a,
        2 * ((A - T) * B / (a * w * z) - 2 * D(T, z) / X)
        + 2 * fp * (5 + 9 * f * z) / a,
    )
    t, x = s.symbols("t x", real=True)
    a0 = 1 + e * s.sin(2 * t)
    W = 1 + e * s.sin(t) * s.sin(x) ** 2
    X0, R0 = a0 / W**2, a0 * W * s.sin(x)
    mass = R0 * (1 + D(R0, t) ** 2 - (D(R0, x) / X0) ** 2) / (2 * G)

    def view(t0):
        return mass.subs(t, t0)

    check(
        "same intrinsic slice, repeated volume history, distinct speeds",
        X0.subs(t, 0) - X0.subs(t, s.pi),
        R0.subs(t, 0) - R0.subs(t, s.pi),
        (X0 * R0**2).subs(t, t + s.pi) - X0 * R0**2,
        D(a0, t).subs(t, 0) - D(a0, t).subs(t, s.pi),
        D(R0, t).subs({t: 0, x: s.pi / 2}) - 3 * e,
        D(R0, t).subs({t: s.pi, x: s.pi / 2}) - e,
    )
    check(
        "mass profiles and gap in two-cap variation",
        *(
            view(time)
            - s.sin(x) ** 3 * (1 + e**2 * (2 + sign * s.sin(x) ** 2) ** 2) / (2 * G)
            for time, sign in ((0, 1), (s.pi, -1))
        ),
        2 * (view(0) - view(s.pi)).subs(x, s.pi / 2) - 8 * e**2 / G,
    )


def sweeps():
    u, w, r, a = s.symbols("u w r a", real=True)
    lat = r + s.sin(r) * s.sin(w * u) / 2
    g11 = a**2 * (D(lat, u) ** 2 + s.sin(lat) ** 2 / (1 - u * u))
    g22 = a**2 * s.sin(lat) ** 2 * (1 - u * u)
    J2 = s.sin(lat) ** 2 * (s.sin(lat) ** 2 + (1 - u * u) * D(lat, u) ** 2)
    b = u / 2 + s.sin(2 * w * u) / (4 * w) - u**3 / 3
    check(
        "radial graphs, Gram determinant and primitive of the area lower bound",
        g11 * g22 - a**4 * J2,
        D(lat, r) - 1 - s.cos(r) * s.sin(w * u) / 2,
        D(b, u) - s.cos(w * u) ** 2 + u * u,
        b.subs(u, 1) - b.subs(u, -1) - R(1, 3) - s.sin(2 * w) / (2 * w),
    )


def tomography():
    h, x, r, t, u, w = s.symbols("h x r t u w", real=True)
    check(
        "order bound from two positive filters, variance and the sharp pooled gap",
        (h - x) * (h + x) * (h - x)
        + (h + x) * (h - x) * (h + x)
        - 2 * h * (h * h - x * x),
        (x - u) ** 2 - (x * x - 2 * x * u + u * u),
        ((x - w) ** 2 + (u - w) ** 2) / 2 - (x - u) ** 2 / 4 - ((x + u) / 2 - w) ** 2,
        ((r - w) ** 2 + (-r - w) ** 2) / 2 - r**2 - w**2,
    )
    # Two point masses at the endpoints are indistinguishable on constants.
    # For X = diag(h,-h), the gap is 2h and r=h saturates (136).
    check(
        "weak template and the sharp two-point loss witness",
        (2 * t * r - t * t * h * h) / 2
        - r * r / (2 * h * h)
        + (h * t - r / h) ** 2 / 2,
        (2 * t * r - t * t * h * h).subs({r: h, t: 1 / h}) - 1,
        (2 * t * r - t * t * h * h).subs(r, 0) + t * t * h * h,
    )


def rescaling():
    r, a, G, ell = s.symbols("R0 a G ell", positive=True)
    v, d, k, p, q, w, A, B = s.symbols("v d k p q w A B", real=True)
    # Constant scaling of the spatial metric gives Y = R0*v times identity.
    X = a * r * v * D(s.log(a * ell), a)
    check(
        "normal rate, area scaling, static term and cubic radius coefficient",
        X - r * v,
        (a * r) ** 2 * k / a**2 - r * r * k,
        (a * r) * d / a - r * d,
        a * r * (k - d + X**2) / (2 * G)
        - a * (r * (k - d) / (2 * G) + v * v * r**3 / (2 * G)),
    )
    # A triangular filter gives a noncommuting radius and directional terms.
    F = s.Matrix([[1, 2], [0, 1]])
    L = F.H * F
    K = s.Matrix([[k, 1 + s.I], [1 - s.I, d]])
    rho = s.diag(R(3, 4), R(1, 4))
    Fa = s.sqrt(a) * F

    def ev(m):
        return s.trace(rho * m)

    check(
        "filter before velocity with radius fluctuations",
        Fa.H * Fa - a * L,
        ev(Fa.H * (K + (v * L) ** 2) * Fa)
        - a * (ev(F.H * K * F) + v * v * ev((L * F).H * (L * F))),
        ev((L * F).H * (L * F)) - ev(F.H * (L**2) * F),
        ev(Fa.H * Fa) - a * ev(L),
    )
    f = A + p * B
    g = A + q * B
    check(
        "recovering two profiles before variation and predicting a third",
        (f - g) / (p - q) - B,
        (q * f - p * g) / (q - p) - A,
        ((q - w) * f + (w - p) * g) / (q - p) - A - w * B,
    )
    check(
        "unbounded cubic coefficient and one possible cancellation",
        (A + p * r**3 / (2 * G)) - (A + q * r**3 / (2 * G)) - (p - q) * r**3 / (2 * G),
        (A + p * B).subs(A, -q * B) - (p - q) * B,
    )


def angular():
    t, u = s.symbols("theta u", real=True)
    a, z = s.symbols("a z", positive=True)
    vol = 2 * s.pi**2 * a**3
    density = 2 * s.sin(t) ** 2 / s.pi
    angle = s.integrate(t * density, (t, 0, s.pi))
    projection = s.integrate(abs(u) / 2, (u, -1, 1))
    area = 2 * z * (1 - z) * vol / (a * angle * projection)
    check(
        "normalized angular averages, area bound and half-volume equality",
        s.integrate(density, (t, 0, s.pi)) - 1,
        angle - s.pi / 2,
        projection - R(1, 2),
        area / (4 * s.pi * a * a) - 4 * z * (1 - z),
        area.subs(z, R(1, 2)) - 4 * s.pi * a * a,
    )


def separators():
    # Work in a basis given by position, surface tangents and the outward
    # normal. The polar axis w is unit. Keep the residual of this constraint
    # explicit when squaring the ambient linear map.
    x, u, v, n, k, lmb, d, t = s.symbols("x u v n k lambda d t", real=True)
    w = s.Matrix([x, u, v, n])
    sig = (w.T * w)[0]
    P = w * w.T
    L = s.eye(4) + (lmb - 1) * P
    H = 1 - d * x * x
    check(
        "ambient compression, with the frame constraint kept explicit",
        L.T * L - (s.eye(4) - (1 - lmb**2) * P) - (lmb - 1) ** 2 * (sig - 1) * P,
        (1 + lmb) ** 2 / 4 - lmb - (1 - lmb) ** 2 / 4,
    )
    # Differentiate the normalized map along each tangent direction by
    # applying the projection orthogonal to the transformed position.
    B = s.eye(4) - d * P
    g = (B[1:, 1:] - B[1:, 0] * B[0, 1:] / H) / H
    block = s.eye(3) / H - d * P[1:, 1:] / H**2
    check(
        "pullback and both Gram determinants of the spherical comparison map",
        g - block,
        s.factor(g[:2, :2].det() - (1 - d + d * n**2) / H**3 - d * (1 - sig) / H**3),
        s.factor(g.det() - (1 - d) / H**4 - d * (1 - sig) / H**4),
    )
    # The rank-one correction uses the radial unit vector as a tangent covector.
    p = 2 + k * (1 - x * x)
    M = p * s.eye(2) - 3 * k * P[1:3, 1:3]
    D = M.det()
    J = (M[0, 0] + M[1, 1]) ** 2 / 4 - (M[0, 0] - M[1, 1]) ** 2 / 4 - M[0, 1] ** 2
    check(
        "two sheared visits, arbitrary tangent planes and three-gain decoder",
        D - J,
        D - p * (p - 3 * k * (u * u + v * v)),
        D.subs(k, 1)
        - (3 - x * x) * (2 * x * x + 3 * n * n)
        - 3 * (3 - x * x) * (1 - sig),
        D.subs(k, -1) - (1 + x * x) * (1 + x * x + 3 * (u * u + v * v)),
        p - 3 * k * (1 - x * x) - (2 - 2 * k * (1 - x * x)),
    )
    z, eta = s.symbols("z eta", real=True)
    delta = R(13, 5) * eta
    change = 1 - delta / 2 + delta * n * n / 2 + R(20, 13) * delta * x * x
    check(
        "compression constants and retained lower bound after integration",
        (1 + R(40, 13) * z) * (1 - 3 * z) - 1 - z * (1 - 120 * z) / 13,
        (1 - z / 2) ** 2 - (1 - z) - z**2 / 4,
        change - (1 - R(13, 10) * eta + R(13, 10) * eta * n * n + 4 * eta * x * x),
        1 - eta / 20 + R(13, 10) * eta - (1 + R(5, 4) * eta),
        ((1 + R(5, 4) * eta) - (1 + eta)) / 2 - eta / 8,
    )
    # Half-volume equality on the equator and a noncompact illustration.
    c, r = s.symbols("c r", real=True)
    check(
        "round equator and the exceptional speed on a hyperbolic reference space",
        2 * s.integrate(s.sin(t) ** 2, (t, 0, s.pi / 2)) / s.pi - R(1, 2),
        s.integrate(R(3, 4) * (1 - u * u), (u, -1, 1)) - 1,
        s.trigsimp(1 + s.sinh(t) ** 2 - s.cosh(t) ** 2),
        r * (1 + (c * r) ** 2 - (1 + r * r)) / 2 - (c * c - 1) * r**3 / 2,
    )


if __name__ == "__main__":
    print(f"SymPy {s.__version__}")
    detector()
    quantum()
    calibration()
    spacetime()
    shear()
    sweeps()
    tomography()
    rescaling()
    angular()
    separators()
    print(
        f"PASS: {audit.group_count} groups, {audit.zero_count} exact scalar residuals."
    )
    print("The algebraic checks complement the proofs of bounds and limits in Lean.")
