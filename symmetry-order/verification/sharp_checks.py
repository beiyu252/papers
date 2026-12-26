"""Exact cross-checks of the two-rate calculation and its four-event test.

These identities do not assume the separator theorem. The sign comparisons,
integral estimates and extremum statements are verified in Lean. For the
Einstein and Euler components with general X,R see rate_checks.spacetime.
"""

import sympy as s
import review_checks as audit

check, D, R = audit.check, s.diff, s.Rational
v, w, z, n, r = s.symbols("v w z n r", real=True)
A = 1 + (v + w) * (v - 2 * w)
C = v * w + 4 * w * w
H = 2 * w**2
L = A + C / 3 - H / 5
F = 1 + (v + w * (1 - z)) * (v + w * (1 - z) - 3 * w * (1 - z - n**2))
eps = s.Symbol("epsilon", positive=True)


def frames():
    a, t = s.symbols("a t", positive=True)
    f, b, u, h, k = s.symbols("f b u h k", real=True)
    # z=cos² chi. A dot at a round visit has a'=v, f'=w/a.
    W = 1 + f * (1 - z)
    X = a / W**2
    Y = a * W * t

    def speed(x):
        return (a * (v * D(x, a) + w / a * D(x, f)) / x).subs(f, 0)

    alpha, beta = speed(X), speed(Y)
    check(
        "volume and both principal responses (169–170)",
        X * Y**2 - a**3 * t**2,
        alpha - v + 2 * w * (1 - z),
        beta - v - w * (1 - z),
        alpha + 2 * beta - 3 * v,
        r * alpha + (1 - r) * beta - v - (1 - 3 * r) * (1 - z) * w,
    )
    U = s.Matrix([u, h])
    M = beta * s.eye(2) - 3 * w * U * U.T
    check(
        "determinant in an arbitrary tangent frame (171–172)",
        (1 + M.det() - F).expand().subs(h**2, 1 - z - n**2 - u**2),
        (1 + (-M).det() - F).expand().subs(h**2, 1 - z - n**2 - u**2),
        (a * s.sqrt(t)) ** 3 * (b / t) / a**2 - a * s.sqrt(t) * b,
    )
    neg = 1 + (v - w) ** 2
    check(
        "branches, separating polynomial and sign gap (173–174,179)",
        F - A - C * z + H * z**2 - 3 * w * (v + w * (1 - z)) * n**2,
        L - 1 - v**2 + 2 * v * w / 3 + 16 * w * w / 15,
        L - neg - 4 * v * w / 3 + 31 * w * w / 15,
        L - neg - 3 * w * w / 5 - 4 * w * (v - 2 * w) / 3,
        F.subs({w: -w, z: 0, n: 1}) - neg,
        F.subs(w, 0) - 1 - v**2,
    )
    theta = s.Symbol("theta", real=True)
    j = s.Symbol("j", integer=True, positive=True)
    for_delta = 1 - s.cos(theta) ** (2 * j)
    check(
        "antipodal weighting and endpoint disagreement (175–178)",
        for_delta.subs(theta, s.pi - theta) * (s.pi - theta)
        + theta * for_delta
        - s.pi * for_delta,
        *(
            abs((x - y) / 2) - (1 - x * y) / 2
            for x in (s.S.One, -s.S.One)
            for y in (1, -1)
        ),
        (1 - u**2) * (1 - k) / 2 - (1 - u**2 - k + k * u**2) / 2,
    )


def polar():
    x, p, q, b, h, level, g, M = s.symbols("x p q b h level g M", real=True)
    h0 = p - q * z
    y = x * (1 - (1 - z) * h0)
    d = 1 - p + 3 * (p + q) * z - 5 * q * z**2
    B = 1 + 2 * z * h0 - z * (1 - z) * h0**2
    T = (h0 - 2 * z * q - z * h0**2) * (B + d)
    check(
        "matched latitude derivative and projection (180–181)",
        D(y.subs(z, x**2), x) - d.subs(z, x**2),
        L * d.subs({p: (C / 3 - H / 5) / L, q: H / (5 * L)}) - A - C * z + H * z**2,
        (1 - y**2 - (1 - z) * B).subs(z, x**2),
        y.subs({x: 1, z: 1}) - 1,
        y.subs({x: -1, z: 1}) + 1,
        B - d - (1 - z) * (h0 - 2 * z * q - z * h0**2),
    )
    # First compute Gram determinants with independent entries.
    Q, V = s.symbols("Q V", nonzero=True)
    u = s.Matrix([x, h])
    U = s.Matrix([x, h, n])

    def det(U):
        return (Q * s.eye(U.rows) - V / Q * U * U.T).det()

    check(
        "tangent and volume Gram identities (182)",
        det(u) - Q**2 + V * (x**2 + h**2),
        det(U) - Q**3 + Q * V * (x**2 + h**2 + n**2),
        B**2 - T * (1 - z - n**2) - d**2 - T * n**2,
        B**3 - B * T * (1 - z) - B * d**2,
    )
    check(
        "squared comparison and opposite branch (183–184)",
        (level * d + g * n**2) ** 2
        - level**2 * (d**2 + T * n**2)
        - level * (2 * d * g - level * T) * n**2
        - g**2 * n**4,
        F.subs(w, -w)
        - 1
        - (v - w * (1 - z)) ** 2
        - 3 * w * (v - w * (1 - z)) * (1 - z - n**2),
    )
    cs = (
        4 * p - 2 * p**2,
        -4 * q + 2 * p**2 + 4 * p * q,
        -4 * p * q - 2 * q * q,
        2 * q * q,
    )
    pol = sum(c * z**j for j, c in enumerate(cs, 1))
    U = 4 * (s.sqrt(B) - 1)
    check(
        "square-root recursion and two shifts (185–186)",
        pol - 2 * (B - 1),
        U + U**2 / 8 - pol,
        *(
            z**j
            * (
                U ** (i + 1)
                - sum(c * z**k * U**i for k, c in enumerate(cs, 1))
                + U ** (i + 2) / 8
            )
            for j, i in [(0, 1), (2, 2)]
        ),
    )
    check(
        "signed volume expansion and area compensation (187–191)",
        d * (1 + h / 4)
        - (1 - p)
        - 3 * (p + q) * z
        + 5 * q * z * z
        - (1 - p) * h / 4
        - 3 * (p + q) * z * h / 4
        + 5 * q * z * z * h / 4,
        1 - 4 * b * (1 - b) - (2 * b - 1) ** 2,
        r * (1 - (r**2 - 1) / 4) - 1 - (r - 1) * (1 - r * (r + 1) / 4),
        2 * (b * level / (2 * M)) - b * level / M,
    )


def axes():
    y = s.Symbol("y")
    raw = F.subs(z, r**2 * y**2).subs(n**2, (1 - r**2) * y**2)
    rot = s.integrate(raw, (y, -1, 1)) / 2
    orig = F.subs(z, 1 - r**2).subs(n**2, r**2)
    check(
        "perpendicular latitude moments and mass (192–194)",
        *(s.integrate(y**j, (y, -1, 1)) / 2 - R(1, j + 1) for j in [0, 2, 4]),
        raw
        - A
        - w * (3 * v + 3 * w - (2 * v - w) * r**2) * y**2
        + w * w * r**2 * (3 - r**2) * y**4,
        rot
        - 1
        - v**2
        + w**2
        + (2 * v * w / 3 + 4 * w * w / 15) * r**2
        - w * w * r**4 / 5,
        rot.subs(r, 1) - L,
        orig - 1 - (v + w * r * r) ** 2,
        orig.subs(w, -w) - 1 - (v - w * r * r) ** 2,
    )
    x, b, c = s.symbols("x b c")
    check(
        "monotonicity polynomial and the four displayed curves (195)",
        D(r**3 * (x - b * r**2 + c * r**4), r)
        - r**2 * (3 * x - 5 * b * r**2 + 7 * c * r**4),
        *(
            (U.subs({v: 2 * eps, w: k * eps}) - 1) / eps**2 - Y
            for U, k, Y in [
                (rot, 1, 3 - 8 * r**2 / 5 + r**4 / 5),
                (rot, -1, 3 + 16 * r**2 / 15 + r**4 / 5),
                (orig, 1, (2 + r * r) ** 2),
                (orig, -1, (2 - r * r) ** 2),
            ]
        ),
    )
    a = rot.subs({v: 2 * eps, w: eps, r: 1})
    b = orig.subs({v: 2 * eps, w: -eps, r: 1})
    m = (a + b) / 2
    check(
        "exact optimum gap and common-input midpoint (196–197)",
        a - 1 - 8 * eps**2 / 5,
        b - 1 - eps**2,
        a - b - 3 * eps**2 / 5,
        a - m - 3 * eps**2 / 10,
        m - b - 3 * eps**2 / 10,
    )


def gain(x):
    return 1 / (1 + x**2)


def pos(x, y):
    return 1 + x * x - 2 * x * (y - x) / 3 - 16 * (y - x) ** 2 / 15


def inversion():
    u, p, q, d, b, x = s.symbols("u p q d b x", real=True)
    tag = s.Symbol("reference", positive=True)
    rod = v + (1 - 3 * r) * (1 - z) * w
    check(
        "orientation and two calibrated rods (198–201)",
        rod.subs({r: (1 - x) / 3, z: 0}) - v - x * w,
        rod.subs(r, R(1, 3)) - v,
        rod.subs({r: 0, z: 0}) - v - w,
        *(tag / (tag * gain(y)) - 1 - y * y for y in (v, p, -v, -p)),
    )
    check(
        "decoder, switch and gains at epsilon=1/200 (202–204)",
        pos(v, v + w) - L,
        pos(v, v) - 1 - v * v,
        (pos(v, x * v) - 1) / v**2 - (9 + 22 * x - 16 * x**2) / 15,
        (x**2 * v**2) / v**2 - x**2,
        gain(R(1, 100)) - R(10000, 10001),
        gain(R(3, 200)) - R(40000, 40009),
        gain(R(1, 200)) - R(40000, 40001),
    )
    y = (p + q) / (v + u)
    check(
        "squared-rate secant coefficients (205–206)",
        pos(v, p)
        - pos(u, q)
        - (9 + 11 * y) * (v**2 - u**2) / 15
        - (11 / y - 16) * (p**2 - q**2) / 15,
        2 * (v * p - u * q) - (p + q) * (v - u) - (v + u) * (p - q),
        (9 + 11 * R(3, 2)) / 15 - R(17, 10),
        (16 - 11 * R(2, 3)) / 15 - R(26, 45),
        R(17, 10) + R(26, 45) - R(41, 18),
    )
    t = (p * p - v * v) / (p * p - v * v + u * u - q * q)
    m = (1 - t) * v**2 + t * u**2
    check(
        "diagonal in squared coordinates (207)",
        m - (1 - t) * p**2 - t * q**2,
        m - v * v - t * (u * u - v * v),
        u * u - m - (1 - t) * (u * u - v * v),
    )
    e = 12 * b * d + 9 * d * d
    check(
        "sharp one-sided perturbation (208)",
        (2 * b + 3 * d) ** 2 - 4 * b * b - e,
        9 * b * b - (3 * b - 2 * d) ** 2 - e + 13 * d * d,
        pos(2 * b + 3 * d, 3 * b - 2 * d)
        - pos(2 * b, 3 * b)
        - R(41, 18) * e
        + R(169, 6) * d * d,
        s.limit(d * d / e, d, 0, dir="+"),
    )
    check(
        "gain error transfer and exact slack (209)",
        (1 + v * v) * (1 + u * u) * (gain(u) - gain(v)) - v * v + u * u,
        R(1001, 1000) - (1 + R(9, 40000)) ** 2 - R(879919, 1600000000),
    )


def visits():
    t, k, G = s.symbols("t lambda G", real=True)
    J = (s.cos(t) - s.cos(t / 2) + s.sin(t / 2)) / 2
    M = (1 + s.cos(t / 2) + s.sin(t / 2)) / 2
    B = 1 + k * J / 2
    a = 1 + eps * s.sin(2 * t) * B
    f = eps * s.sin(t) * M
    V, S = D(a, t), a * D(f, t)
    x = V + k * S
    points = [i * s.pi for i in range(4)]

    def at(expr):
        return [expr.subs(t, P) for P in points]

    check(
        "round geometry and indistinguishable signal pairs (210–211)",
        *at(a - 1),
        *at(f),
        at(x)[0] - at(x)[2],
        at(x)[1] - at(x)[3],
    )
    data = ((0, 1, 2, 1), (0, 1, 2, -1), (1, 0, 2 + k, 0), (-1, 0, 2 - k, 0))
    for i, row in enumerate(data):
        check(
            f"harmonics and two independent rates at visit {i} (212–213)",
            *(at(u)[i] - y for u, y in zip([J, M, V / eps, S / eps], row, strict=True)),
        )
    check(
        "derivatives and products used for the uniform bounds (214–215)",
        D(B, t, 2) - k * (-s.cos(t) + s.cos(t / 2) / 4 - s.sin(t / 2) / 4) / 4,
        D(M, t, 2) + (s.cos(t / 2) + s.sin(t / 2)) / 8,
        D(a, t, 2)
        - eps * ((D(B, t, 2) - 4 * B) * s.sin(2 * t) + 4 * D(B, t) * s.cos(2 * t)),
        D(f, t, 2) - eps * ((D(M, t, 2) - M) * s.sin(t) + 2 * D(M, t) * s.cos(t)),
        (4 * R(5, 2) + 4 + R(3, 4)) / 1000 - R(59, 4000),
        (R(3, 2) + 1 + R(1, 4)) / 1000 - R(11, 4000),
    )
    values = []
    for i in range(4):
        U, T = at(V)[i], at(S)[i]
        values.append(
            s.factor(((pos(U, U + T) if i == 0 else 1 + (U + T) ** 2) - 1) / eps**2)
        )
    check(
        "four normalized totals (216)",
        *(
            a - b
            for a, b in zip(
                values, (R(8, 5), 1, (2 + k) ** 2, (2 - k) ** 2), strict=True
            )
        ),
    )
    d1, d2 = values[2] - values[0], values[3] - values[1]
    K = R(3, 40)
    check(
        "optimal split and lower-bound factorization (217–218)",
        d1 - d2 - 8 * (k - K),
        d1 - R(4329, 1600) - (k - K) * (4 + k + K),
        d2 - R(4329, 1600) - (K - k) * (4 - k - K),
        (1 - K) / 3 - R(37, 120),
    )
    E = [(1 + eps**2 * h.subs(k, K)) / G for h in values]
    check(
        "all four attaining errors (219)",
        *(
            a * ((E[i] + E[(i + 2) % 4]) / 2 - E[i]) - R(4329, 3200) * eps**2 / G
            for i, a in enumerate([1, 1, -1, -1])
        ),
    )


if __name__ == "__main__":
    print(f"SymPy {s.__version__}")
    frames()
    polar()
    axes()
    inversion()
    visits()
    print(
        f"PASS: {audit.group_count} groups, {audit.zero_count} exact scalar residuals."
    )
    print("Identities only. Inequalities and optimization use the Lean proofs.")
