"""Independent checks for Appendix F.

The first calculation uses a coordinate connection for unrestricted
spherical data. The quantum tests act on actual matrices in two different
dimensions. The numerical comparisons after the exact checks illustrate
improper integrals and the noise bounds. They are not convergence proofs.
"""

from itertools import combinations

import mpmath as mp
import sympy as s

import directional_checks as chart
import review_checks as audit

check, R, D = audit.check, s.Rational, s.diff


def spherical():
    t, r, theta, _ = chart.coords
    N, A, radius = [s.Function(x, positive=True)(t, r) for x in ("N", "A", "R")]

    def T(y):
        return D(y, t) / N

    def X(y):
        return D(y, r) / A

    co = s.diag(N, A, radius, radius * s.sin(theta))
    metric = co * s.diag(-1, 1, 1, 1) * co
    inverse, riemann, ricci = chart.curvature(metric)
    frame = co.inv()
    tensor = frame * (ricci - metric * (inverse * ricci).trace() / 2) * frame
    a, h = X(N) / N, T(A) / A
    U, q = T(radius), X(radius)
    u, b = U / radius, q / radius
    x = 1 / radius**2 + u**2 - b**2
    y = h * u - X(b) - b**2
    w = T(u) + u**2 - a * b
    z = T(h) + h**2 - X(a) - a**2
    tx, xt = T(b) + u * b - a * u, X(u) + u * b - h * b
    predicted = s.diag(x + 2 * y, -2 * w - x, -z - w - y, -z - w - y)
    predicted[0, 1], predicted[1, 0] = -2 * tx, -2 * xt
    check("Spherical spacetime with independent N, A, R", tensor - predicted, tx - xt)

    # Hodge dual in the oriented orthonormal spatial frame.
    def component(i, j, k, ell):
        return riemann(i, j, k, ell) * co[i, i] / (co[j, j] * co[k, k] * co[ell, ell])

    faces = [(2, 3), (3, 1), (1, 2)]
    block = s.Matrix([[component(i, j, k, ell) for k, ell in faces] for i, j in faces])
    check(
        "Full spatial Riemann block from coordinate curvature", block - s.diag(x, y, y)
    )

    G = chart.G
    mass = radius * (1 + U**2 - q**2) / (2 * G)
    check(
        "Two mass derivatives with nonzero momentum allowed",
        T(mass) - radius**2 * (q * tensor[0, 1] - U * tensor[1, 1]) / (2 * G),
        X(mass) - radius**2 * (q * tensor[0, 0] - U * tensor[1, 0]) / (2 * G),
    )
    g = s.Symbol("rapidity", real=True)
    ch, sh = s.cosh(g), s.sinh(g)
    check(
        "Sphere readout under a radial boost",
        (U * ch + q * sh) ** 2 - (q * ch + U * sh) ** 2 - U**2 + q**2,
    )


def star():
    r, c, G, M, R0, w = s.symbols("r c G M R s", positive=True)

    # Independent equations for static areal coordinates, A = 1/q.
    def stress(q, N):
        B = (1 - q**2) / r**2
        L = -q * D(q, r) / r
        radial = -q * D(q * D(N, r), r) / N
        cross = -(q**2) * D(N, r) / (r * N)
        return B, L, B + 2 * L, -B - 2 * cross, -radial - cross - L

    q = s.sqrt(1 - c * r**2)
    n = (3 * w - q) / 2
    u, v, e, f, g = stress(q, n)
    check(
        "Interior field with isotropic pressure",
        u - c,
        v - c,
        e - 3 * c,
        f - 3 * c * (q - w) / (3 * w - q),
        g - f,
    )
    z = s.sqrt(1 - 2 * G * M / r)
    u, v, e, f, g = stress(z, z)
    check(
        "Vacuum Weyl signal survives the Ricci contraction",
        u - 2 * G * M / r**3,
        v + G * M / r**3,
        e,
        f,
        g,
        4 * (u - v) ** 2 / 5 - R(36, 5) * (G * M / r**3) ** 2,
    )
    surface = {r: R0, M: c * R0**3 / (2 * G), w: s.sqrt(1 - c * R0**2)}
    check(
        "Darmois matching and the core binding margin",
        (z - q).subs(surface),
        (z - n).subs(surface),
        (D(z, r) - D(n, r)).subs(surface),
        s.integrate(R(3, 2) * c * r**2 / G * (1 + c * r**2 / 2), (r, 0, R0))
        - (1 + 3 * c * R0**2 / 10) * c * R0**3 / (2 * G),
    )


def tensors():
    x, y, z, u, v, w, a = s.symbols("x y z u v w a", real=True)
    H = s.Matrix([[x, u, w], [u, y, v], [w, v, z]])
    eye = s.eye(3)
    tau = (1 + s.sqrt(5)) / 2
    axes = [
        s.Matrix(lst)
        for sign in (1, -1)
        for lst in [(1, sign * tau, 0), (0, 1, sign * tau), (sign * tau, 0, 1)]
    ]
    # The independent variable here is an arbitrary symmetric tensor.
    signals = [(3 * (n.T * H * n)[0] / (1 + tau**2)).expand() for n in axes]
    dev = H - H.trace() * eye / 3
    check(
        "Independent six-line fourth moment and shifted readout",
        *(
            s.cancel((v.dot(u)) ** 2 / (1 + tau**2) ** 2) - R(1, 5)
            for v, u in combinations(axes, 2)
        ),
        sum(signals) / 6 - H.trace(),
        sum((v + a) ** 2 for v in signals).expand() / 6
        - (H.trace() + a) ** 2
        - R(6, 5) * (dev**2).trace(),
    )
    delta = (H + eye).adjugate() - H.adjugate() - eye
    check(
        "Reconstruct all signed entries, including singular H",
        delta.trace() * eye / 2 - delta - H,
    )
    B = s.Matrix([[2, -1, 1], [3, 1, 0], [1, -1, -2]])
    # Householder, det = -1. No orientation convention enters the bill.
    n = B[:, 0]
    P = eye - 2 * n * n.T / n.dot(n)
    check(
        "Cofactors in a reflected chart",
        P.T * P - eye,
        P.det() + 1,
        (P.T * H * P).adjugate() - P.T * H.adjugate() * P,
    )


def quantum():
    x = s.Matrix([[0, 1], [1, 0]])
    z = s.diag(1, -1)
    y = s.Matrix([[0, -s.I], [s.I, 0]])
    eye, zero = s.eye(2), s.zeros(2)
    spin = [x, y, z]

    def jordan(a, b):
        return ((a + b) ** 2 - a**2 - b**2) / 2

    check(
        "Polarization, with all ordered Pauli pairs",
        *(jordan(a, b) - (a * b + b * a) / 2 for a in spin for b in spin),
        *(jordan(a, b) for a, b in combinations(spin, 2)),
    )
    H = [[x, y, z + x], [y, z, x - eye], [z + x, x - eye, y + 2 * z]]

    # Cofactors directly from two alternating symbols.
    def minor(arr, i, j):
        a, b = (i + 1) % 3, (i + 2) % 3
        c, d = (j + 1) % 3, (j + 2) % 3
        return jordan(arr[a][c], arr[b][d]) - jordan(arr[a][d], arr[b][c])

    ind = range(3)
    B = [[minor(H, i, j) for j in ind] for i in ind]
    P = s.eye(3) - s.Matrix([1, 2, -2]) * s.Matrix([[1, 2, -2]]) * R(2, 9)

    def rotate(A, i, j):
        return sum((P[k, i] * P[ell, j] * A[k][ell] for k in ind for ell in ind), zero)

    Hr = [[rotate(H, i, j) for j in ind] for i in ind]
    check(
        "Operator covariance with noncommuting off-diagonal entries",
        *(minor(Hr, i, j) - rotate(B, i, j) for i in ind for j in ind),
    )
    tr = sum((B[i][i] for i in ind), zero)
    mean = tr / 3
    dev = sum(
        ((B[i][j] - (mean if i == j else zero)) ** 2 for i in ind for j in ind), zero
    )
    g = 1 / s.sqrt(5)
    p, q = (1 - g) / 2, (1 + g) / 2
    wires = [
        3 * (p * B[i][i] + q * B[j][j] + sign * 2 * g * B[i][j])
        for i, j in [(0, 1), (1, 2), (2, 0)]
        for sign in (-1, 1)
    ]
    Q = sum((a**2 for a in wires), zero) / 6
    check(
        "Operator fourth moment before taking expectations",
        *(a - a.H for a in wires),
        Q - tr**2 - R(6, 5) * dev,
    )
    load = (eye + z) / 2
    mix = s.Rational(1, 2)
    check(
        "Failure of affine mixing for the root of a mean",
        load**2 - load,
        9 * mix - (3 * mix) ** 2 - R(9, 4),
    )
    # Four-dimensional input with a silent, coherent pair of arms.
    B0 = s.Matrix([[0, 1, 0, 0], [1, 0, 0, 0], [0, 0, 1, 0], [0, 0, 0, -1]])
    T = s.diag(1, 2, -1, -2)
    J = B0 * T * B0.H
    arms = [B0 * s.sqrt(3) / 2, s.I * B0 / 2]
    check(
        "Auxiliary Gram matrix and system estimator in dimension four",
        *(a.H * b - s.eye(4) * (a.H * b).trace() / 4 for a in arms for b in arms),
        sum((a.H * a for a in arms), s.zeros(4)) - s.eye(4),
        *(J**n * a - a * T**n for n in (1, 2, 3) for a in arms),
    )

    def error(t):
        return (3 * t + x * t * x) / 4

    A = s.Matrix([[s.Symbol("a"), s.Symbol("b")], [s.Symbol("c"), s.Symbol("d")]])
    left, r = error((eye + z) / 2), error((eye - z) / 2)
    t = z / 2
    check(
        "An invertible channel with a strict score loss",
        (3 * error(A) - x * error(A) * x) / 2 - A,
        left + r - eye,
        left - r - z / 2,
        ((left - r) * t).trace() / 2 - ((left + r) * t**2).trace() / 4 - R(1, 8),
    )


def release():
    x, s0, t = s.symbols("x s t", positive=True)
    w = -s.log(x)
    H = -6 - x**2 * (2 * w**2 + 2 * w + 1) / 8
    speed = x * w**2
    V = 3 * H**2 - speed**2 / 2
    force = -3 * H * speed - x * w**4 + 2 * x * w**3
    check(
        "One potential and two Einstein equations, positive branch",
        D(H, x) + speed / 2,
        D(V, x) - force,
        D(H, x) * speed + (3 * H**2 + speed**2 / 2 - V) / 2,
        D(speed, x) * speed + 3 * H * speed + D(V, x),
        s.limit(V, x, 0, dir="+") - 108,
        s.limit(force, x, 0, dir="+"),
    )
    gate = s.exp(-1 / t)
    pol = s.S.One
    jets = [gate]
    for _ in range(8):
        pol = s.expand((pol - D(pol, s0)) * s0**2)
        jets.append(pol.subs(s0, 1 / t) * gate)
    check(
        "Flat release, eight derivative identities and nine left matches",
        *(D(a, t) - b for a, b in zip(jets, jets[1:])),
        *(s.limit(s.expand(a.subs(t, 1 / x)), x, s.oo) for a in jets),
    )


def calibration():
    ang = s.Symbol("alpha", real=True)
    pi = s.pi
    fraction = (ang - s.sin(ang) * s.cos(ang)) / pi
    error = (3 * pi - 4) / (3 * pi + 4)
    norm = 12 * pi / (3 * pi + 4)
    check(
        "Cap averaging and the matching endpoint errors on S3",
        D(fraction, ang) - 2 * s.sin(ang) ** 2 / pi,
        s.limit(norm * fraction / s.sin(ang) ** 3, ang, 0, dir="+") - 1 + error,
        norm * fraction.subs(ang, pi / 2) - 1 - error,
        8 * R(2, 3) ** 3 * (1 - R(5, 59)) - 2 * (1 + R(5, 59)),
        D(s.sin(ang) ** 3, ang) - 3 * s.sin(ang) ** 2 * s.cos(ang),
    )
    x, t, k, G = s.symbols("x t k G", positive=True)
    denom = 1 + x + x**2
    p, q, r = x * (1 + x) / denom, -x / denom, (1 + x) / denom
    S = s.diag(p, q, r)
    Q = S.adjugate()
    amp = R(6, 5) * s.trace(Q**2)
    check(
        "Kasner trace, trace-free power and parameter range",
        Q.trace(),
        amp + R(12, 5) * p * q * r,
        amp.subs(x, 1) - R(16, 45),
        s.limit(amp, x, 0, dir="+"),
        D(amp, x) - R(12, 5) * x * (1 + x) * (1 - x) * (x + 2) * (2 * x + 1) / denom**4,
    )
    A = s.Symbol("A", positive=True)
    r = s.sqrt(k * k + A / t**4)
    E = t * (r - k) * pi**2 / G
    check(
        "Vacuum time derivative and biased rate at small noise",
        D(E, t) + pi**2 * (r - k) * (1 + 2 * k / r) / G,
        s.limit(E / A, A, 0, dir="+") / 2 - pi**2 / (4 * G * k * t**3),
    )
    a, b = s.symbols("a b", positive=True)
    h = b / a**2
    check(
        "Squashed three-sphere and the static product",
        2 * h * h
        + 4 / a**2
        - 3 * h * h
        - (2 / a**2 - h * h)
        - 2 * h * h
        - 2 * (1 / a**2 - h * h),
        s.integrate((1 - s.cos(ang) ** 2 / 8), (ang, 0, 2 * pi)) / (2 * pi) - R(15, 16),
    )


def reference_transfer():
    """Sample a contrast loss independently of all field parameters."""
    u, z, k, j = s.symbols("u z k j", positive=True)
    r = 1 + u
    i = r**2 * j
    gain = j / (1 + z**2)
    squared = i / gain - 1
    floor = r - 1 / r
    residual = squared - (z + floor) ** 2
    check(
        "Distortion, exact lower envelope and stationary point",
        squared - (r**2 * (1 + z**2) - 1),
        residual - (r**2 - 1) * (z - 1 / r) ** 2,
        residual.subs(z, 1 / r),
        D(residual, z).subs(z, 1 / r),
        D(residual, z, 2) - 2 * u * (u + 2),
        squared.subs({z: 0, u: 1}) - 3,
        floor.subs(u, 1) - R(3, 2),
    )
    # A three-cell sample with a common contrast but different volumes
    # and signals. Recover the input from two biased symmetry gains.
    fields = [(1, 2, 7), (-2, 5, 11), (0, 3, 2)]
    direct, recovered = 0, 0
    for trace, spread, volume in fields:
        readings = [j / (1 + spread + (trace + a) ** 2) for a in (k, -k)]
        a, b = (j / score - 1 for score in readings)
        signed = (a - b) / (4 * k)
        moment = (a + b) / 2 - k**2 - signed**2
        peak = a if trace >= 0 else b
        check(
            f"Cell with trace {trace}, exact signed reconstruction",
            signed - trace,
            moment - spread,
            peak - (k + abs(trace)) ** 2 - spread,
        )
        direct += volume * (s.sqrt((k + abs(trace)) ** 2 + spread) - k)
        recovered += volume * (s.sqrt(s.cancel(peak)) - k)
    check("Paired gain reconstruction on all three cells", direct - recovered)


def two_roots():
    # B = diag(1 + Z, X, 0), with a noncommuting volume projection.
    x, z = s.Matrix([[0, 1], [1, 0]]), s.diag(1, -1)
    y = s.Matrix([[0, -s.I], [s.I, 0]])
    w = (s.eye(2) + y) / 2
    t = s.eye(2) + z + x
    u = s.sqrt(2) * s.eye(2) + (x + z) / s.sqrt(2)
    load = R(3, 5) * t**2 + R(6, 5) * ((s.eye(2) + z) ** 2 + x**2)
    a, b = (s.eye(2) + z) / 2, (s.eye(2) + x) / 2
    check(
        "Noncommuting trace, quadratic load, volume, and finite update",
        u * u - t**2,
        u.det() - 1,
        (load * u - u * load)[0, 1] - 12 * s.sqrt(2) / 5,
        w * w - w,
        (w * t - t * w)[0, 0] + s.I,
        (a - b)
        - (a**2 - b**2) / 8
        - ((4 * s.eye(2) - a) * (a - b) + (a - b) * (4 * s.eye(2) - b)) / 8,
    )


def nested_example(compare):
    def series(value, scale, n):
        trial = value * 0
        for _ in range(n):
            trial += (value - trial * trial) / (2 * scale)
        return trial

    half = mp.mpf("0.5")
    one = mp.eye(2)
    x, z = mp.matrix([[0, 1], [1, 0]]), mp.diag([1, -1])
    w = (one + mp.matrix([[0, -1j], [1j, 0]])) / 2
    T = one + z + x
    Q = (3 * T * T + 6 * ((one + z) ** 2 + x * x)) / 5

    def weighted(value):
        return (w * (value - half * one) * w)[0, 0].real

    ref = weighted(mp.sqrtm(Q + mp.sqrtm(T * T) + one / 4))
    diag = mp.eigsy(Q + mp.sqrtm(T * T) + one / 4, eigvals_only=True)
    compare(
        "Nested instrument limit", ref, sum(mp.sqrt(v) for v in diag) / 4 - half / 2
    )
    for m in (1, 4, 12, 32, 64):
        n = (3 * m * (m + 2) + 3) // 4
        # Compare the matrix calculation with scalar iteration on the
        # eigenvalues of T squared, then on the two outer eigenvalues.
        inner = series(T * T, 3, n)
        trial = series(Q + inner + one / 4, 4, m)
        error = 2 / mp.mpf(m + 2)
        observed = weighted(trial) - error
        a, b = [series(3 + sign * 2 * mp.sqrt(2), 3, n) for sign in (-1, 1)]
        axis = (b - a) / (2 * mp.sqrt(2))
        center = mp.mpf("5.65") + (a + b) / 2
        rad = mp.hypot(mp.mpf("1.2") + axis, mp.mpf("3.6") + axis)
        val = sum(series(center + sgn * rad, 4, m) for sgn in (-1, 1)) / 4
        compare(f"Outer steps {m}, inner steps {n}", observed, val - half / 2 - error)
        if not 0 <= ref - observed <= 4 * error:
            raise ArithmeticError(f"certificate failed at {m}")


def vacuum_experiment():
    r, m, w, a, G, k = s.symbols("r m w a G k", positive=True)
    p = 2 * m / r**3
    # The rapidity and both signs of radial orientation are free.
    q = s.sqrt(1 - 2 * m / r)
    t, x = 0, q * D(p, r)
    test = []
    for sign in [1, -1]:
        u, v = t * s.cosh(a) + x * s.sinh(a), sign * (t * s.sinh(a) + x * s.cosh(a))
        test.append(s.trigsimp(p + (v**2 - u**2) / (9 * p**2)) - 1 / r**2)
    check(
        "Areal ruler from signed gradients in two orientations",
        *test,
        r**3 * p / (2 * G) - m / G,
    )
    # Free-fall normals. Here the frame derivative of the section has
    # a nonzero time component, including at the horizon.
    v = s.sqrt(2 * m / r)
    f = -v * D(p, r)
    b = D(p, r)
    inv = p + (b * b - f * f) / (9 * p**2)
    check(
        "Freely falling frame, through the horizon",
        inv - 1 / r**2,
        (b * b - f * f).subs(r, 2 * m),
        inv.subs(r, 2 * m) - 1 / (4 * m**2),
        (p + (b * b - f * f) / (9 * p**2)).subs({r: r / a, m: m / a}, simultaneous=True)
        - a * a * inv,
    )
    # Compare direct exterior substitution to two detector readings.
    res = []
    for R0, mass in [(s.Integer(1), R(1, 16)), (s.Integer(2), R(1, 2))]:
        pos = 2 * R0
        P, X = p.subs({r: pos, m: mass}), x.subs({r: pos, m: mass})
        d = P + X**2 / (9 * P**2)
        res.extend([P - R(1, 64), d - 1 / pos**2, P / (2 * d ** R(3, 2)) - mass])
    check("Two stars indistinguishable at zeroth order", *res)
    P, D0 = s.symbols("P D0", positive=True)
    pos = 1 / s.sqrt(D0)
    R0 = 2 * pos / 3
    c = 27 * P / 8
    target = c * R0**3 / 2
    X2 = D(p, r) ** 2 * (1 - 2 * m / r)
    sub = {m: target, r: pos}
    check(
        "Realization of every corner of the error box",
        p.subs(sub) - P,
        (p + X2 / (9 * p**2)).subs(sub) - D0,
        c * R0**2 - 3 * P / (2 * D0),
        target - P / (2 * D0 ** R(3, 2)),
    )
    j, lo = R(3, 25) / (2 * R(1, 4) ** R(3, 2)), R(2, 25) / 2
    check(
        "Sharp midpoint and half width in the stellar example",
        (j + lo) / 2 - R(13, 50),
        (j - lo) / 2 - R(11, 50),
    )
    scale = {m: w / 4, r: 2 * w}
    check(
        "Distant star with fixed compactness",
        p.subs(scale) - 1 / (16 * w**2),
        x.subs(scale) + 3 * s.sqrt(3) / (64 * w**3),
        (p + X2 / (9 * p**2)).subs(scale) - 1 / (4 * w**2),
    )
    v0 = R(36, 5) * (m / r**3) ** 2
    cost = r**2 * (s.sqrt((k / r**2) ** 2 + v0) - k / r**2) / (2 * G * q)
    check(
        "Adaptive shell under a similarity",
        cost.subs({m: a * m, r: a * r}, simultaneous=True) - cost,
        s.limit(cost * r**2, r, s.oo) - 9 * m**2 / (5 * G * k),
    )


def dust_experiment():
    # Formal differentiation in independent coordinates (t,x).
    # F, F1 and F2 are the radius profile and its derivatives.
    # W^3=t+x^2. The derivations act directly on F W^2.
    x, F, F1, F2, W, G = s.symbols("x F F1 F2 W G", positive=True)

    def dt(f):
        return s.cancel(D(f, W) / (3 * W**2))

    def dx(f):
        return s.cancel(
            D(f, x) + D(f, W) * 2 * x / (3 * W**2) + D(f, F) * F1 + D(f, F1) * F2
        )

    r = F * W**2
    a = dx(r)

    def X(f):
        return s.cancel(dx(f) / a)

    u, h, b = dt(r) / r, dt(a) / a, X(r) / r
    rho = 3 * u**2 * F1 * W**2 / a
    check(
        "Two scale factors and the two principal rates",
        X(r) - 1,
        u - 2 / (3 * W**3),
        a - (F1 * W**2 + 2 * x * r * u),
        h - u + 3 * x * r * u**2 / a,
        dt(u) + 3 * u**2 / 2,
        dt(h) - (u**2 / 2 - h * u - h**2),
        X(u) - (h - u) * b,
        X(b) + b**2,
        dt(b) + u * b,
    )
    P = 1 / r**2 + u**2 - b**2
    L = h * u - X(b) - b**2
    radial, time = dt(h) + h**2, dt(u) + u**2
    tt, xx, ang = P + 2 * L, -2 * time - P, -radial - time - L
    tx, xt = -2 * (dt(b) + u * b), -2 * (X(u) + u * b - h * b)
    check(
        "Pressureless Einstein equations and local dust balance",
        tt - rho,
        xx,
        ang,
        tx,
        xt,
        dt(rho) + (h + 2 * u) * rho,
        dt(rho * a * r * r),
        dt(dx(r)) - dx(dt(r)),
    )
    M = r**3 * P / (2 * G)
    check(
        "Independent comparison of local and integrated readings",
        M - 2 * F**3 / (9 * G),
        dx(M) - a * r**2 * tt / (2 * G),
        dt(M),
        dx(M) - 2 * F**2 * F1 / (3 * G),
        P - u**2,
        L - h * u,
        (h + u / 2).subs(F1, 0),
        tt.subs(F1, 0),
        X(M).subs(F1, 0),
    )
    poly = x - 2 * x**3 / 3 + x**5 / 5
    check(
        "Regular centre, matched material edge and full radial integral",
        poly.subs(x, 0),
        D(poly, x) - (1 - x**2) ** 2,
        poly.subs(x, 1) - R(8, 15),
        D(poly, x).subs(x, 1),
        D(poly, x, 2).subs(x, 1),
        s.integrate(2 * poly**2 * (1 - x**2) ** 2 / (3 * G), (x, 0, 1))
        - R(1024, 30375) / G,
    )


def dust_numerical(compare):
    # The two measurements use different inputs and integration paths.
    m = mp.mpf(1) / 4

    def exterior(r):
        q = mp.sqrt(1 - 2 * m / r)
        z = mp.mpf(36) / 5 * m**2 / r**6
        k = 1 / (r * r)
        return r * r * z / (2 * q * (mp.sqrt(k * k + z) + k))

    compare(
        "Adaptive exterior at d=1",
        mp.quad(exterior, [1, 2, mp.inf]),
        mp.quad(lambda u: exterior(1 / u) / (u * u), [0, 1]),
    )
    for t in [mp.mpf("0.1"), mp.mpf(1), mp.mpf(10)]:

        def shell(x):
            F = x - 2 * x**3 / 3 + x**5 / 5
            W = mp.root(t + x * x, 3)
            R0 = F * W * W
            A = (1 - x * x) ** 2 * W**2 + 4 * x * F / (3 * W)
            U = 2 / (3 * (t + x * x))
            H = U - 3 * x * R0 * U * U / A
            return A * R0**2 * (U * U + 2 * U * H) / 2

        ref = mp.mpf(1024) / 30375
        compare(f"Whole dust at time {t}", mp.quad(shell, [0, 1]), ref)
        compare(
            f"Cubic label scan at time {t}",
            mp.quad(lambda s: 3 * s * s * shell(s**3), [0, 1]),
            ref,
        )
        pos = mp.mpf(2)
        radius = mp.mpf(8) / 15 * mp.root(t + pos * pos, 3) ** 2
        speed = mp.diff(lambda y: mp.mpf(8) / 15 * mp.root(y + pos * pos, 3) ** 2, t)
        compare(f"Exterior sphere at time {t}", radius * speed * speed / 2, ref)


def numerical():
    with mp.workdps(70):
        four, pi = mp.mpf(4), mp.pi
        items = []

        def compare(name, left, right):
            if not mp.isfinite(left) or not mp.isfinite(right):
                raise ArithmeticError(name)
            if abs(left - right) > mp.mpf("1e-40") * max(1, abs(right)):
                raise ArithmeticError((name, left, right))
            items.append(name)
            print(f"  {name}  {mp.nstr(left, 15)}")

        nested_example(compare)
        dust_numerical(compare)
        # G = R = 1, compactness 1/2. Rationalize the positive-bias tail.
        c = 2 / four
        m = c / 2

        def q(r):
            return mp.sqrt(1 - c * r * r)

        core = mp.quad(lambda r: 3 * r * r / q(r), [0, 1])
        compare(
            "Core proper integral / M",
            core,
            3 * (mp.asin(mp.sqrt(c)) - mp.sqrt(c) * q(1)) / (2 * c ** mp.mpf("1.5")),
        )
        compare(
            "Weighted interior / M",
            mp.quad(lambda r: q(r) * (3 * r * r / q(r)), [0, 1]),
            1,
        )

        def tail(x):
            v = 36 * m * m * x**6 / 5
            return v / (mp.sqrt(1 + v) + 1)

        ext = mp.quad(
            lambda r: r * r * tail(1 / r) / (2 * m * mp.sqrt(1 - 2 * m / r)),
            [1, 2, mp.inf],
        )
        compare(
            "Vacuum integral / M at kappa=1",
            ext,
            mp.quad(
                lambda x: tail(x) / (2 * m * x**4 * mp.sqrt(1 - 2 * m * x)), [0, 1]
            ),
        )
        compare(
            "Tilted product at tau=pi/2",
            mp.quad(lambda z: mp.sqrt(1 - mp.cos(z) ** 2 / 4), [0, pi, 2 * pi])
            / (2 * pi),
            2 * mp.ellipe(1 / four) / pi,
        )
        for f in [9, 5, 2]:
            a = pi / f
            # Direct 4-ball sections, then angular integration.
            vol = (
                mp.quad(lambda x: (x * mp.tan(a)) ** 3, [0, mp.cos(a)]) if f > 2 else 0
            )
            vol += mp.quad(lambda x: (1 - x * x) ** mp.mpf("1.5"), [mp.cos(a), 1])
            compare(
                f"Cap probability at pi/{f}",
                vol * 8 / (3 * pi),
                (a - mp.sin(a) * mp.cos(a)) / pi,
            )
        for u in [2, 10, 1000]:
            d = 1 + u + u * u
            a, b, e = mp.mpf(1 + u) / d, -mp.mpf(u) / d, mp.mpf(u) * (1 + u) / d
            h = [a * b, b * e, e * a]
            g = 1 / mp.sqrt(5)
            load = (
                sum(
                    (3 * ((1 - g) * v + (1 + g) * w) / 2) ** 2
                    for v, w in zip(h, h[1:] + h[:1])
                )
                / 3
            )
            A = -12 * a * b * e / 5
            ratio = 1 / (1 + load)
            compare(f"u={u}  normalized gain", ratio, 1 / (1 + A))
            for k in [0, 1]:
                compare(
                    f"u={u}  E at t=1 kappa={k}",
                    pi**2 * (mp.sqrt(k * k + (1 / ratio - 1)) - k),
                    pi**2 * A / (mp.sqrt(k * k + A) + k),
                )
        for k in [0, 1]:
            e = mp.mpf("0.01")
            compare(
                f"Minimax radius at z=1 eps=0.01 kappa={k}",
                pi**2 / 2 * (mp.sqrt(k * k + e / (1 - e)) - k),
                pi**2
                / 2
                * mp.quad(
                    lambda u: 1 / (mp.sqrt(k * k + u * u) / u),
                    [0, mp.sqrt(e / (1 - e))],
                ),
            )
        print(
            f"  {len(items)} numerical comparisons at 70 digits, scaled tolerance 1e-40."
        )


if __name__ == "__main__":
    print(f"SymPy {s.__version__}, mpmath {mp.__version__}")
    spherical()
    star()
    tensors()
    quantum()
    release()
    calibration()
    reference_transfer()
    two_roots()
    vacuum_experiment()
    dust_experiment()
    numerical()
    print(
        f"PASS: {audit.group_count} groups, {audit.zero_count} exact scalar residuals."
    )
