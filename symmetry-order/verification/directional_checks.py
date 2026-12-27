"""Independent coordinate tests for Part IV. Run with the pinned SymPy.

The connection below is computed directly from the coordinate metric,
independently of the frame table used by Lean. The open chart has z=sin(chi)^2 in (0,1).
All identities are algebraic or differential checks on the indicated
branches. No finite grid is used to establish a universal inequality.
"""

from functools import lru_cache
from itertools import combinations, product

import sympy as s
import review_checks as audit

check, D, R = audit.check, s.diff, s.Rational
t, z, phi, psi = coords = s.symbols("t z phi psi", real=True)
a, b, N = [s.Function(i, positive=True)(t) for i in ("a", "b", "N")]
U, V, y = D(a, t) / (N * a), D(b, t) / (N * b), b / a**2
G, L = s.symbols("G L", positive=True)
Lambda, mu = s.symbols("Lambda mu", real=True)
idx = range(4)


def proper(expr):
    return D(expr, t) / N


def curvature(metric):
    """Coordinate Levi-Civita connection, R^i_jkl and Ricci contraction."""
    inv = metric.inv().applyfunc(s.factor)

    @lru_cache(None)
    def gamma(i, j, k):
        if j > k:
            return gamma(i, k, j)
        return s.factor(
            sum(
                inv[i, r]
                * (
                    D(metric[k, r], coords[j])
                    + D(metric[j, r], coords[k])
                    - D(metric[j, k], coords[r])
                )
                for r in idx
                if inv[i, r] != 0
            )
            / 2
        )

    @lru_cache(None)
    def riemann(i, j, k, ell):
        v = D(gamma(i, ell, j), coords[k]) - D(gamma(i, k, j), coords[ell])
        return s.factor(
            v
            + sum(
                gamma(i, k, r) * gamma(r, ell, j) - gamma(i, ell, r) * gamma(r, k, j)
                for r in idx
            )
        )

    ricci = s.Matrix(
        4, 4, lambda j, ell: s.factor(sum(riemann(i, j, i, ell) for i in idx))
    )
    return inv, riemann, ricci


def berger():
    w = z * (1 - z)
    # Columns of covector components. The horizontal frame need not be
    # left invariant because its two Ricci eigenvalues coincide.
    T = s.Matrix([N, 0, 0, 0])
    eta = s.Matrix([0, 0, 1, -1])
    alpha = b * s.Matrix([0, 0, 1 - z, z])
    time, fiber = T * T.T, alpha * alpha.T
    base = a**2 * (s.diag(0, 1 / (4 * w), 0, 0) + w * eta * eta.T)
    metric = -time + base + fiber
    inv, riemann, ricci = curvature(metric)
    Rt = -2 * (proper(U) + U**2) - proper(V) - V**2
    Rh = proper(U) + (2 * U + V) * U + 4 / a**2 - 2 * y**2
    Rv = proper(V) + (2 * U + V) * V + 2 * y**2
    check(
        "Berger chart, inverse and all Ricci components",
        metric * inv - s.eye(4),
        metric.det() + (N * a**2 * b / 2) ** 2,
        ricci - Rt * time - Rh * base - Rv * fiber,
    )
    angular = metric[2:, 2:]
    det = angular.det()
    ar = 4 * s.pi**2 * a * b * s.sqrt(w)
    length_sq = ar / (4 * s.pi)
    time_second = angular.diff(t) / (2 * N)
    space_second = angular.diff(z) * s.sqrt(w) / a
    tidal = sum(metric[2, i] * riemann(i, 3, 2, 3) for i in idx)
    check(
        "Hopf area, temporal and transverse shape and sectional curvature",
        det - a**2 * b**2 * w,
        length_sq**2 - s.pi**2 * det,
        time_second.det() / det - U * V,
        space_second.det() / det + y**2,
        (angular.inv() * time_second).trace() - U - V,
        (angular.inv() * space_second).trace() - (1 - 2 * z) / (a * s.sqrt(w)),
        tidal / det - U * V - y**2,
    )
    density = 4 / a**2 - y**2 + U**2 + 2 * U * V - Lambda
    einstein = ricci - metric * (inv * ricci).trace() / 2 + Lambda * metric
    check("Constraint before a choice of matter", einstein[0, 0] / N**2 - density)
    f = (1 + 2 * mu * t - t**2) / (1 + t**2)
    taub = {a: L * s.sqrt(1 + t**2), b: 2 * L * s.sqrt(f), N: L / (2 * s.sqrt(f))}
    check(
        "Taub metric on F>0, vacuum in coordinates",
        ricci.xreplace(taub).doit(),
        (density + Lambda).xreplace(taub).doit(),
    )
    # A mixed curvature component on the plane at the regular zero.
    # The horizontal pair X,Y may be rotated together. At z=1/2 take
    # X=(1/a)∂z, Y=(∂phi-∂psi)/a, Z=(∂phi+∂psi)/b.
    mixed_component = sum(
        metric[k, i] * riemann(i, j, 0, 1) * (1 if j == 2 else -1)
        for k in [2, 3]
        for j in [2, 3]
        for i in idx
    ) / (N * a**2 * b)
    check(
        "Mixed curvature at the regular zero, before using the field equations",
        mixed_component.subs(z, R(1, 2)) - (V - U) * y,
    )
    x0 = {mu: 1, L: 1}
    signed = s.factor((tidal / det).xreplace(taub).doit().subs(x0))
    check(
        "A nonflat Taub zero of the entire torus profile",
        signed - 4 * (1 - t) * (1 + 4 * t + t**2) / (1 + t**2) ** 3,
        signed.subs(t, 1),
        D(signed, t).subs(t, 1) + 3,
        ((V - U) * y).xreplace(taub).doit().subs(x0).subs(t, 1) + 2,
    )
    maxwell(T, alpha, eta, base, metric, inv)
    return ricci


def maxwell(T, alpha, eta, base, metric, inv):
    def wedge(u, v):
        return u * v.T - v * u.T

    def exterior(m, i, j, k):
        return D(m[j, k], coords[i]) + D(m[k, i], coords[j]) + D(m[i, j], coords[k])

    E, B = [s.Function(i, real=True)(t) for i in ("E", "B")]
    vertical = wedge(T, alpha)
    horizontal = a**2 / 2 * wedge(s.Matrix([0, 1, 0, 0]), eta)
    em = E * vertical + B * horizontal
    up = (inv * em * inv).applyfunc(s.factor)
    dual = s.Matrix(
        4,
        4,
        lambda i, j: N
        * a**2
        * b
        / 4
        * sum(
            s.LeviCivita(i, j, k, ell) * up[k, ell] for k, ell in product(idx, repeat=2)
        ),
    )
    scalar = sum(em[i, j] * up[i, j] for i, j in product(idx, repeat=2))
    stress = em * inv * em.T - scalar * metric / 4
    rho = (E**2 + B**2) / 2
    check(
        "Coordinate Hodge dual and electromagnetic stress",
        dual - B * vertical + E * horizontal,
        scalar - 2 * (B**2 - E**2),
        stress - rho * (T * T.T + base - alpha * alpha.T),
    )
    dE, dB = proper(E) + 2 * U * E - 2 * y * B, proper(B) + 2 * U * B + 2 * y * E
    check(
        "Independent components of dF and d(*F)",
        *(
            exterior(m, *triple) - N * a**2 * rhs * sign / 2
            for m, rhs in [(em, dB), (dual, -dE)]
            for triple, sign in zip(combinations(idx, 3), [1, -1, 0, 0], strict=True)
        ),
    )


def scalar_history():
    # Flat spatial torus. Reuse only the coordinate contraction.
    metric = s.diag(-1, a**2, a**2, a**2)
    inv, _, ricci = curvature(metric)
    h = D(a, t) / a
    einstein = ricci - metric * (inv * ricci).trace() / 2
    check(
        "Flat torus, full Einstein tensor",
        einstein - s.diag(3 * h**2, *([-(a**2) * (2 * D(h, t) + 3 * h**2)] * 3)),
    )
    u, x = s.symbols("u x", positive=True)
    potential = 3 * (1 + 8 * x ** R(7, 4) / 7) ** 2 - 8 * x ** R(3, 2)
    force = D(potential, x)
    scale = s.exp(-u - u**8 / 7)
    field = u**4
    speed = D(field, u)
    H = s.factor(D(scale, u) / scale)
    pot = potential.subs(x, field)
    pressure = speed**2 / 2 - pot
    check(
        "Released branch and Klein-Gordon equation",
        H + 1 + 8 * u**7 / 7,
        3 * H**2 - speed**2 / 2 - pot,
        2 * D(H, u) + 3 * H**2 + pressure,
        D(speed, u) + 3 * H * speed + force.subs(x, field),
        pot
        - R(13, 7)
        - R(192, 49) * u**14
        - R(8, 7) * (u - 1) ** 2 * sum((j + 1) * u**j for j in range(6)),
    )
    check(
        "Join, regularity of the potential and leading force",
        s.limit(potential, x, 0, dir="+") - 3,
        s.limit(force, x, 0, dir="+"),
        s.limit(force / s.sqrt(x), x, 0, dir="+") + 12,
        *(D(scale - s.exp(-u), u, k).subs(u, 0) for k in range(8)),
        *(D(field, u, k).subs(u, 0) for k in range(4)),
    )


def matter(ricci):
    # Dynamic and static calculations are kept separate.
    x, Y, h, k, E, B, dust = s.symbols("x Y h k E B dust", real=True)
    W = (E**2 + B**2) / 2
    constraint = 4 * x**2 - Y**2 + h**2 + 2 * h * k - Lambda - W - dust
    variables = [x, Y, h, k, E, B]
    rhs = [
        -h * x,
        (k - 2 * h) * Y,
        Lambda + dust / 2 + W - 4 * x**2 + 2 * Y**2 - (2 * h + k) * h,
        Lambda + dust / 2 - W - 2 * Y**2 - (2 * h + k) * k,
        -2 * h * E + 2 * Y * B,
        -2 * h * B - 2 * Y * E,
    ]

    def rate(value):
        return sum(D(value, q) * speed for q, speed in zip(variables, rhs, strict=True))

    mixed = Y**2 + h * k
    drive = (k - h) * (3 * Y**2 - dust / 2) - h * W
    check(
        "Dust evolution, radiation and signed transport off the constraint",
        rate(W) + 4 * h * W,
        rate(constraint) + (2 * h + k) * (dust + 2 * constraint),
        rate(mixed) - h * (Lambda - 3 * mixed) - drive + k * constraint,
        2 * mixed - (Lambda + dust + W - 4 * x**2 + 3 * Y**2 - h**2) - constraint,
        rate((mixed - Lambda / 3) / x**3) - (drive - k * constraint) / x**3,
    )
    A, C = s.symbols("a0 b0", positive=True)
    # Differentiating the signed maximum and the squared total
    # also tests the formula at a zero of the measured magnitude.
    area = (s.pi * A * C / 2) ** R(3, 2) / G
    prefactor = (D(area, A) * A * h + D(area, C) * C * k) / area
    power = h * (Lambda - W) + (k - h) * (R(3, 2) * mixed + 3 * Y**2 - dust / 2)
    check(
        "Signed power, lapse-free prefactor and matter constraint",
        prefactor - R(3, 2) * (h + k),
        prefactor * mixed + rate(mixed) - power + k * constraint,
        power.subs({h: 0, k: 0}),
    )
    vacuum = {dust: 0, Lambda: 0, E: 0, B: 0}
    zeta = mixed + 2 * Y**2
    shape = mixed * (k - h) * zeta
    force = power.subs(vacuum)
    check(
        "Squared reading and two factors of stationary vacuum power",
        force - R(3, 2) * (k - h) * zeta,
        (rate(mixed**2) + 2 * prefactor * mixed**2 + 2 * mixed * k * constraint).subs(
            vacuum
        )
        - 3 * shape,
        (rate(zeta) + k * constraint).subs(vacuum)
        + 3 * h * zeta
        - (7 * k - 5 * h) * Y**2,
        rate(k - h).subs(vacuum).subs(k, h) - 4 * (x**2 - Y**2),
    )
    decrease = rate(shape).subs(vacuum)
    check(
        "Both critical branches decrease the sign-bearing factor",
        (decrease - 4 * mixed * (x**2 - Y**2) * zeta).subs(k, h),
        (decrease + 2 * Y**4 * (k - h) * (7 * k - 5 * h))
        .subs(k, -3 * Y**2 / h)
        .subs(x**2, (7 * Y**2 - h**2) / 4),
        (force - 3 * (k - h) * Y**2).subs(k, -(Y**2) / h),
    )
    rot = s.symbols("phase", real=True)
    xx, yy = 1 / A, C / A**2
    # Real amplitudes for 0 < b0 <= a0.
    amp = 2 * s.sqrt(xx**2 - yy**2)
    angle = 2 * yy * t + rot
    wave = {E: amp * s.sin(angle), B: amp * s.cos(angle)}
    W0 = s.trigsimp(W.subs(wave))
    L0, cosmo = 2 * yy**2, 2 * xx**2 - yy**2
    frame = s.diag(1, 0, 0, 0)
    vertical = C * s.Matrix([0, 0, 1 - z, z])
    horizontal = A**2 * (
        s.diag(0, 1 / (4 * z * (1 - z)), 0, 0)
        + z * (1 - z) * s.Matrix([0, 0, 1, -1]) * s.Matrix([[0, 0, 1, -1]])
    )
    tensor = (L0 / 2 - cosmo + W0) * frame + (L0 / 2 + cosmo + W0) * horizontal
    tensor += (L0 / 2 + cosmo - W0) * vertical * vertical.T
    check(
        "Static lengths, rotating phase and every coupled Ricci component",
        D(wave[E], t) - 2 * yy * wave[B],
        D(wave[B], t) + 2 * yy * wave[E],
        W0 - 2 * (xx**2 - yy**2),
        ricci.xreplace({a: A, b: C, N: s.S.One}).doit() - tensor,
    )


def temporal():
    # Work off the round section until all differentiations are complete.
    X, Y, H, Z = s.symbols("X Y H Z", real=True)
    vars_ = (X, Y, H, Z)
    rates = (
        -2 * (H + Z) * X,
        -2 * (H + 4 * Z) * Y,
        -(H**2) - 2 * Z**2,
        R(4, 3) * (Y - X) - 3 * H * Z,
    )

    def evolve(p):
        return s.expand(sum(D(p, x0) * w for x0, w in zip(vars_, rates, strict=True)))

    Q, w = H**2 + R(4, 5) * Z**2, Z**2
    history = [Q]
    for _ in range(3):
        history.append(evolve(history[-1]))
    q, q1, q2, q3 = [p.subs(Y, X) for p in history]
    check(
        "Round scalar at unit reference length, proper derivatives through order three",
        q - q.subs(Z, -Z),
        q1 - q1.subs(Z, -Z),
        q2 - q2.subs(Z, -Z),
        q3 - q3.subs(Z, -Z) - 256 * X * Z**3,
    )
    h1, w1 = -(H**2) - 2 * w, -6 * H * w
    h2, w2 = -2 * H * h1 - 2 * w1, -16 * w * X - 6 * (h1 * w + H * w1)
    h3, w3_even = (
        -2 * (h1**2 + H * h2) - 2 * w2,
        208 * H * w * X - 6 * (h2 * w + 2 * h1 * w1 + H * w2),
    )
    bias = 6 * h1 * h2 + 2 * H * h3 + R(4, 5) * w3_even
    check(
        "Recovery of the signed shear and both rates from scalar derivatives",
        q1 + H * (2 * H**2 + R(44, 5) * w),
        9 * H**2 + 4 * (w - H**2) - 5 * q,
        q2 - 2 * (h1**2 + H * h2) - R(4, 5) * w2,
        q3 - bias - 128 * X * w * Z,
        (q3 - bias) / (128 * X * w) - Z,
    )
    u, v = H + Z, H - 2 * Z
    check(
        "Vacuum constraint and the shear subsystem",
        4 * X - Y + u**2 + 2 * u * v - (4 * X - Y + 3 * (H**2 - w)),
        (-4 * X + 2 * Y - 3 * H * u - (-2 * Y - 3 * H * v)) / 3 - rates[3],
        (-8 * X + 2 * Y - 9 * H**2) / 3
        - rates[2]
        + R(2, 3) * (4 * X - Y + 3 * (H**2 - w)),
    )

    # Start from Taub's coordinate solution for the two records.
    for r, num in [(s.Integer(2), -94879), (R(-1, 2), -158879)]:
        length = 1 / s.sqrt(1 + r * r)
        mu0 = ((1 + r * r) ** 2 / 4 - 1 + r * r) / (2 * r)
        f0 = (1 + 2 * mu0 * t - t**2) / (1 + t**2)
        u0 = 2 * s.sqrt(f0) * t / (length * (1 + t**2))
        v0 = D(f0, t) / (length * s.sqrt(f0))
        moment = s.cancel(((2 * u0 + v0) ** 2 + R(4, 5) * (u0 - v0) ** 2) / 9)
        velocity = 2 * s.sqrt(f0) / length
        jets = [moment]
        for _ in range(3):
            jets.append(velocity * D(jets[-1], t))
        target = [R(29, 16), -R(357, 32), R(11463, 128), R(num, 128)]
        check(
            f"Proper derivatives at r={r} from Taub coordinates",
            *[expr.subs(t, r) - d for expr, d in zip(jets, target, strict=True)],
        )
    # Eliminate the two squared-mean candidates without choosing a square root.
    i, j, key = s.symbols("i j scalar", real=True)

    def form(u):
        return u * (11 * key - 9 * u) ** 2

    def quadratic(u):
        return 15 * key**2 + 186 * key * u - 189 * u**2

    check(
        "Quadratic roots and uniqueness with a derivative-square witness",
        2 * q2.subs(X, Z**2 - H**2) - 15 * q**2 - 186 * q * H**2 + 189 * H**4,
        form(i) - form(j) - (i - j) * ((11 * key - 9 * (i + j)) ** 2 - 81 * i * j),
        quadratic(i) - quadratic(j) - 3 * (i - j) * (62 * key - 63 * (i + j)),
        11 * key - 9 * (62 * key / 63) - 15 * key / 7,
    )


def taub():
    r = s.Symbol("r", real=True, nonzero=True)
    f = (1 + 2 * mu * t - t**2) / (1 + t**2)
    g = 1 + r**2
    event = {t: r, mu: (g**2 / 4 - 1 + r**2) / (2 * r)}
    u, v = r, -(3 + r**2) / (2 * r)
    check(
        "All unit-radius sections of the paired Taub family",
        f.subs(event) - g / 4,
        D(f, t).subs(event) - v / 2,
        2 * s.sqrt(f.subs(event)) * s.sqrt(g) * r / g - u,
        3 + u**2 + 2 * u * v,
    )
    theta, sigma = (2 * u + v) / 3, (u - v) / 3
    gain = theta**2 + R(4, 5) * sigma**2
    mixed = 1 + u * v
    check(
        "A common scalar record and an unbounded ratio of gravitational totals",
        theta - theta.subs(r, -1 / r),
        sigma + sigma.subs(r, -1 / r),
        gain - gain.subs(r, -1 / r),
        gain.subs(r, 2) - R(29, 16),
        mixed + (1 + r**2) / 2,
        mixed - r**2 * mixed.subs(r, -1 / r),
        (1 + u**2) / (1 + u.subs(r, -1 / r) ** 2) - r**2,
    )


def design_matrix():
    # Kelvin coordinates are an orthonormal basis for the Frobenius norm.
    X, Y, Z, P, Q, T = s.symbols("X Y Z P Q T", real=True)
    K = s.Matrix([[X, P, T], [P, Y, Q], [T, Q, Z]])
    g = s.sqrt(5) / 5
    p, q = (1 - g) / 2, (1 + g) / 2
    taps = []
    for i, j in [(0, 1), (1, 2), (2, 0)]:
        for sign in [1, -1]:
            taps.append(p * K[i, i] + q * K[j, j] + sign * 2 * g * K[i, j])
    W = s.Matrix(taps).jacobian([X, Y, Z, P, Q, T])
    M = W * s.diag(1, 1, 1, *([s.sqrt(2) / 2] * 3))
    v = s.Matrix([1, 1, 1, 0, 0, 0])
    check(
        "Icosahedral Gram operator, frame inverse and average energy",
        M.T * M - R(4, 5) * s.eye(6) - R(2, 5) * v * v.T,
        (M * M.T).inv() - R(5, 4) * s.eye(6) + s.ones(6, 6) / 8,
        W.inv() * s.Matrix(taps) - s.Matrix([X, Y, Z, P, Q, T]),
        sum(u**2 for u in taps) / 6 - (K.trace() ** 2 + 2 * (K * K).trace()) / 15,
    )
    u, v, w = s.symbols("u v w", real=True)
    n = s.Matrix([u, v, w])
    r = K.trace() / 3
    shear = K - r * s.eye(3)
    # Homogenize the norm-one condition by multiplying scalar terms by n.n.
    form = (r**2 - (shear * shear).trace() / 2) * n.dot(n)
    form += n.dot((shear * shear - r * shear) * n)
    check(
        "Cofactor in an arbitrary rest frame",
        n.dot(K.adjugate() * n) - form,
        K.adjugate()[2, 2] - X * Y + P**2,
    )
    values = s.Matrix(s.symbols("u0:6", real=True))
    center = s.zeros(6, 1)
    basis = [s.eye(6).col(j) for j in range(6)]
    scale = s.symbols("i", positive=True)

    def dis(x, c):
        return (x - c).dot(x - c) / 6

    def inverse(c):
        return (1 + dis(values, c)) / scale

    check(
        "Seven calibrated settings and a self-calibrating eighth",
        *(
            (1 + 6 * scale * (inverse(center) - inverse(c))) / 2 - values[j]
            for j, c in enumerate(basis)
        ),
        3 * (inverse(basis[0]) + inverse(-basis[0]) - 2 * inverse(center)) - 1 / scale,
    )
    # The norm of an affine function of independent bounded distance
    # errors takes its maximum at a vertex of the error cube.
    exact = []
    for d in product([-1, 1], repeat=7):
        changes = [3 * (d[0] - e) for e in d[1:]]
        exact.append(R(5, 4) * sum(e**2 for e in changes) - R(1, 8) * sum(changes) ** 2)
    eps = s.Symbol("eps", positive=True)
    A = s.Matrix([*([R(1, 10) + 3 * eps] * 5), 0])
    C = A.subs(eps, -eps)
    check(
        "All 128 error vertices and realizable extremal pair",
        max(exact) - R(225, 2),
        *((dis(A, c) - dis(C, c)) ** 2 - eps**2 for c in [center] + basis),
        (M.inv() * (A - C)).dot(M.inv() * (A - C)) - R(225, 2) * eps**2,
    )


def quantum():
    X = s.Matrix([[0, 1], [1, 0]])
    Z = s.diag(1, -1)
    eye = s.eye(2)
    if X * Z == Z * X:
        raise ArithmeticError("noncommuting witness collapsed")
    shift = s.symbols("d0:6", real=True)
    g = s.sqrt(5) / 5
    p, q = (1 - g) / 2, (1 + g) / 2

    def m(H):
        return s.trace(H.H * H) / 2

    def paired(k):
        return (
            sum(
                m(p * k[j] + q * k[(j + 1) % 3] - shift[2 * j + side] * eye)
                for j in range(3)
                for side in range(2)
            )
            / 6
        )

    def local(k):
        return m((k[0] + k[1]) / 2) - m((k[0] - k[1]) / 2)

    A, C = [X, X, Z], [X, Z, X]
    check(
        "Pauli pair, all six offsets and the marked tangent plane",
        X * X - eye,
        Z * Z - eye,
        X * Z + Z * X,
        paired(A) - paired(C),
        local(A) - 1,
        local(C),
    )
    # Independent generalized eigenvalue check for d relative to Q.
    r = s.Matrix(s.symbols("r0:6", real=True))
    d = r[0] * r[1] - r[3] ** 2
    norm2 = (
        (r[0] + r[1] + r[2]) ** 2
        + 2 * sum(k**2 for k in r[:3])
        + 4 * sum(k**2 for k in r[3:])
    ) / 15
    lam = s.Symbol("lambda")
    op = s.hessian(norm2, tuple(r)).inv() * s.hessian(d, tuple(r))
    check(
        "Spectrum of the marked form relative to the six-ray norm",
        op.charpoly(lam).as_expr() - lam**3 * (lam + R(15, 4)) ** 2 * (lam - R(9, 4)),
    )
    d0, q0 = s.symbols("d0 q0", real=True)
    sm, sz = (45 * q0 + 12 * d0) / 32, (45 * q0 - 20 * d0) / 32
    check(
        "Sharp quantum interval and its decision radius",
        sm - sz - d0,
        (R(20, 3) * sm + 4 * sz) / 15 - q0,
        (R(9, 4) * q0 + R(15, 4) * q0) / 2 - 3 * q0,
    )
    m0, m1, m2, h = s.symbols("m0 m1 m2 h", real=True)
    az = s.symbols("s", positive=True)
    tilt = R(20, 3) * m0**2 - 4 * (m1**2 + m2**2)
    curve = R(20, 3) * m0**2 * (1 + h) ** 2 + 4 * (m1**2 + m2**2) * (h - 1) ** 2
    curve += az * (h - tilt / az) ** 2
    gap = m0**2 * (1 + h) ** 2 - (m1**2 + m2**2) * (h - 1) ** 2
    check(
        "Equal aggregate and unequal targets in the two-tap obstruction",
        curve.subs(h, 1) - curve.subs(h, -1),
        gap.subs(h, 1) - gap.subs(h, -1) - 4 * (m0**2 + m1**2 + m2**2),
    )


def radial_pair():
    radius, scale, slope, contrast = s.symbols(
        "radius scale slope contrast", positive=True
    )
    x = radius / scale
    profiles = [s.sqrt(1 + x**2), 1 + s.log(1 + x**2)]
    central = [1 / (16 * (1 + x**2) * scale**2 * h) for h in profiles]
    compact = [2 * radius**2 * j for j in central]
    check(
        "Finite-radius separation prior to reading a total",
        compact[0].subs(radius, scale) - 1 / (16 * s.sqrt(2)),
        compact[1].subs(radius, scale) - 1 / (16 * (1 + s.log(2))),
        *[k - x**2 / (8 * (1 + x**2) * h) for k, h in zip(compact, profiles)],
    )
    signals = [contrast / (1 + slope**2), contrast]
    outward, temporal = [contrast / v - 1 for v in signals]
    check(
        "Recovered spherical mass including outward calibration",
        radius * (1 + temporal - outward) / (2 * G) - radius * (1 - slope**2) / (2 * G),
        *[
            radius * k / (2 * G) - scale * x**3 / (16 * G * (1 + x**2) * h)
            for k, h in zip(compact, profiles)
        ],
    )


def response():
    u, h = s.symbols("u h", real=True)
    ramp = 3 * u**2 - 2 * u**3
    check(
        "Smooth cascade, endpoint matching and coefficient ceiling",
        ramp.subs(u, 0),
        ramp.subs(u, 1) - 1,
        D(ramp, u).subs(u, 0),
        D(ramp, u).subs(u, 1),
        R(3, 2) - D(ramp, u) - 6 * (u - R(1, 2)) ** 2,
        1 - ramp - (1 - u) ** 2 * (1 + 2 * u),
    )
    p, q = s.symbols("p q", real=True)
    check(
        "An event code of opposite signs has unit cost",
        p * (1 - h) ** 2
        + (1 - p) * (1 + h) ** 2
        + q * (1 + h) ** 2
        + (1 - q) * (1 - h) ** 2
        - 2 * (1 + h**2 - 2 * h * (p - q)),
    )


if __name__ == "__main__":
    print(f"SymPy {s.__version__}")
    response()
    scalar_history()
    design_matrix()
    quantum()
    matter(berger())
    taub()
    radial_pair()
    temporal()
    print(
        f"PASS: {audit.group_count} groups, {audit.zero_count} exact scalar residuals."
    )
    print("Open-chart and algebra checks. Universal claims and joining cases use Lean.")
