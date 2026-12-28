"""Independent computations for Appendix G.

Calculations use the metric connection, Pauli matrices, probability
laws on finite input words and direct integrations of the matter models.
The final numerical experiments test formulas, not uniqueness of solutions
or convergence at infinity. Run from verification with the pinned packages.
"""

from itertools import product

import mpmath as mp
import sympy as s

import review_checks as audit

check, R, D = audit.check, s.Rational, s.diff
I2, X, Y, Z = (
    s.eye(2),
    s.Matrix([[0, 1], [1, 0]]),
    s.Matrix([[0, -s.I], [s.I, 0]]),
    s.diag(1, -1),
)


def pauli(r):
    return r[0] * X + r[1] * Y + r[2] * Z


def state(r):
    return (I2 + pauli(r)) / 2


def vector(prefix):
    return s.Matrix(s.symbols(f"{prefix}_1:4", real=True))


def qubits():
    r, u, v, k = map(vector, "ruvk")
    a, b = s.symbols("a b", real=True)
    rho, op = state(r), a * I2 + pauli(v)
    mean = s.trace(rho * op)
    noise = s.trace(rho * (op - mean * I2) ** 2)
    check(
        "Qubit state, fluctuation and precession in matrix form",
        rho - rho.H * rho - (1 - r.dot(r)) * I2 / 4,
        mean - a - v.dot(r),
        noise - v.dot(v) + v.dot(r) ** 2,
        s.trace(rho * (op - b * I2) ** 2) - (mean - b) ** 2 - noise,
        -s.I * (pauli(k) * rho - rho * pauli(k)) - pauli(k.cross(r)),
    )
    # The scale convention is I = one half the optimized gain.
    A = -r.dot(u) / (1 - r.dot(r))
    j = u - A * r
    optimum = A * I2 + pauli(j)
    # Stationarity and the exact loss on the displacement aI+v.sigma
    check(
        "Binary preparation scores from the Jordan normal equation",
        (rho * optimum + optimum * rho) - pauli(u),
        s.trace(pauli(u) * op - rho * op**2)
        - 2 * u.dot(v)
        + a**2
        + v.dot(v)
        + 2 * a * r.dot(v),
        u.dot(j) - u.dot(u) - r.dot(u) ** 2 / (1 - r.dot(r)),
        s.trace(rho * op**2) - (a + r.dot(v)) ** 2 - noise,
    )
    check(
        "Different generators and a common generator",
        -(2 * k.cross(r).dot(u) + r.dot(2 * v.cross(u))) / 4
        + (k - v).dot(r.cross(u)) / 2,
        k.cross(r).dot(u) + r.dot(k.cross(u)),
    )


def settings():
    i, j, x, y, v, w, a, b = s.symbols("i j x y v w a b", real=True)

    def rx(t, m, z):
        return i / (1 + (x + t) ** 2 + v + m**2 * ((y - z) ** 2 + w))

    base, plus, minus, double, ref = [
        rx(*q) for q in ((0, 1, 0), (1, 1, 0), (-1, 1, 0), (0, 2, 0), (0, 1, 1))
    ]
    saved = s.cancel(2 / (1 / plus + 1 / minus - 2 / base))
    A, B, C, F, G = (s.cancel(saved / t - 1) for t in (base, plus, minus, double, ref))
    tr, raw, stress = (B - C) / 4, (F - A) / 3, (1 + A - G) / 2
    check(
        "Five nonzero couplings invert the joint record",
        saved - i,
        tr - x,
        raw - y**2 - w,
        stress - y,
        A - raw - tr**2 - v,
        raw - stress**2 - w,
        i * (4 / rx(a, 1, b) - 1 / rx(a, 2, b)) / 3 - 1 - (x + a) ** 2 - v,
    )
    M, N, J = s.symbols("M N J", real=True)

    def sym(t, m):
        return i / (1 + M + t * t + 2 * t * x + m * m * N + 2 * m * J + 2 * t * m * y)

    data = [sym(*q) for q in ((0, 1), (0, -1), (0, 2), (1, 1), (-1, 1), (1, -1))]
    saved = s.cancel(2 / (1 / data[3] + 1 / data[4] - 2 / data[0]))
    A, B, C, F, G, H = [s.cancel(saved / t - 1) for t in data]
    pos, neg = (F - G) / 4, (H - B - 1) / 2
    check(
        "Six settings with covariance and a four-setting reference transfer",
        saved - i,
        (A - B) / 4 - J,
        (2 * C - 3 * A + B) / 6 - N,
        (A + B) / 2 - N - M,
        (pos + neg) / 2 - x,
        (pos - neg) / 2 - y,
        j * (1 / sym(1, 1) - 1 / sym(-1, 1) + 1 / sym(1, -1) - 1 / sym(-1, -1)) / 8
        - j * x / i,
    )
    # The design columns are 1, t^2, 2t, coupling^2, 2l and 2tl.
    rows = [
        (1, t * t, 2 * t, coupling * coupling, 2 * coupling, 2 * t * coupling)
        for t, coupling in ((0, 1), (0, -1), (0, 2), (1, 1), (-1, 1), (1, -1))
    ]
    design = s.Matrix(rows)
    check("Rank of the six-setting design", design.det() - 192)


def coherent():
    # Complex, noncommuting observables, a nonzero Jordan covariance.
    A = 2 * Z + X
    T = Z + Y
    rho = state(s.Matrix([R(1, 2), R(1, 3), R(-1, 4)]))
    a, b = s.symbols("a b", real=True)

    def ev(w):
        return s.trace(rho * w)

    price = ev((A + a * I2 + b * T) ** 2)
    cross = ev((A * T + T * A) / 2)
    check(
        "A noncommuting pair needs the Jordan correlation",
        cross - 2,
        ev(A * T - T * A)
        - 2
        * s.I
        * s.Matrix([1, 0, 2])
        .cross(s.Matrix([0, 1, 1]))
        .dot(s.Matrix([R(1, 2), R(1, 3), R(-1, 4)])),
        price
        - ev(A**2)
        - a * a
        - 2 * a * ev(A)
        - b**2 * ev(T**2)
        - 2 * b * cross
        - 2 * a * b * ev(T),
    )
    # A path of time-dependent unitaries, not generally a group.
    V = s.Matrix([[1, 0, 0, 0], [0, 1, 0, 0], [0, 0, 0, 1], [0, 0, 1, 0]])
    h = (s.eye(4) - V) / 2
    axis_op = s.kronecker_product(I2, Z)
    F = s.kronecker_product(Z, I2)
    x = s.kronecker_product(X, I2)
    check(
        "The two directions of the controlled interaction",
        h * h - h,
        V.H * V - s.eye(4),
        V.H * axis_op * V - axis_op * F,
        V.H * x * V - s.kronecker_product(X, X),
    )
    t = s.symbols("t", real=True)
    U = s.eye(4) + (s.exp(-s.I * t**2) - 1) * h
    L = -2 * s.I * t * h
    observable = s.kronecker_product(A, T) + t * axis_op
    check(
        "Full propagator with variable drive and operator work",
        U.diff(t) - L * U,
        U.H * U - s.eye(4),
        U * U.H - s.eye(4),
        (U.H * observable * U).diff(t)
        - U.H * (axis_op + observable * L - L * observable) * U,
    )
    for z in (1, -1):
        w = V * s.Matrix([1, 0, z, 0]) / s.sqrt(2)
        matrix = w * w.H
        rows = s.Matrix(
            2, 2, lambda i, j: sum(matrix[2 * i + k, 2 * j + k] for k in range(2))
        )
        cols = s.Matrix(
            2, 2, lambda i, j: sum(matrix[2 * k + i, 2 * k + j] for k in range(2))
        )
        check(
            f"Both reduced states and all gain settings, relative phase {z}",
            rows - I2 / 2,
            cols - I2 / 2,
            (w.H * (axis_op + a * s.eye(4) + b * F) ** 2 * w)[0] - a * a - (1 + b) ** 2,
            (w.H * s.kronecker_product(X, X) * w)[0] - z,
        )


def finite():
    z = s.symbols("z", real=True)
    n = 4
    words = list(product([-1, 1], repeat=n))
    weights = [s.prod(1 + z * b for b in bits) / 2**n for bits in words]
    values = [(3 + R(sum(bits), n)) / 4 for bits in words]
    m = (3 + z) / 4
    check(
        "Four copies, full outcome law, calibrated density at a=2",
        sum(weights) - 1,
        sum(q * x for q, x in zip(weights, values)) - m,
        sum(q * (x - m) ** 2 for q, x in zip(weights, values)) - (1 - z * z) / 64,
        *(
            D(q, z) * (1 - z * z) - q * (sum(bits) - n * z)
            for q, bits in zip(weights, words)
        ),
    )
    # A collective basis with unequal conditional variances on the 2-copy words.
    H = s.Matrix([[5, 0, 0, 0], [0, 3, 0, 4], [0, 4, 0, -3], [0, 0, 5, 0]]) / 5
    reported = s.diag(0, 1, 3, -2)
    model = s.kronecker_product((I2 + z * Z) / 2, (I2 + z * Z) / 2)
    F, G = H.H * reported * H, H.H * reported**2 * H
    mean = s.trace(model * F)
    slope = D(mean, z)
    noise = s.trace(model * G) - mean**2
    remainder = sum(
        model[j, j]
        * (
            G[j, j]
            - F[j, j] ** 2
            + (F[j, j] - mean - slope * (1 - j.bit_count() - z)) ** 2
        )
        for j in range(4)
    )
    check(
        "Excess noise of a collective readout in a rotated basis",
        H.H * H - s.eye(4),
        noise - slope**2 * (1 - z * z) / 2 - remainder,
    )


def torus():
    t, x, w, z = s.symbols("t x w z", real=True)
    a = [s.Function(f"a{i}", positive=True)(t) for i in range(3)]
    h = s.Matrix([D(y, t) / y for y in a])
    q = h[0] * h[1] + h[0] * h[2] + h[1] * h[2]
    ricci = audit.mixed_ricci([t, x, w, z], [-1] + [j * j for j in a])
    field = audit.trace_reverse(ricci)
    check(
        "Torus Einstein tensor from the three scale factors",
        field[0, 0] + q,
        field[1:, 1:]
        - s.diag(*(D(y, t) + sum(h) * y for y in h))
        + s.eye(3) * ricci.trace() / 2,
    )
    # Now couple any four Pauli coefficients, including noncommuting ones.
    y, r, h = map(vector, "yrh")
    rest, axes = vector("k"), s.Matrix.hstack(*(vector(f"u{i}") for i in range(3)))
    n = s.prod(y)
    m0 = s.Symbol("m0", real=True)
    m = vector("m")
    k = rest + axes * y
    energy = m0 + m.dot(y) + k.dot(r)
    rho = n * energy
    p = s.Matrix([n * v * D(energy, v) for v in y])
    rates = -h.multiply_elementwise(y)
    spin = 2 * k.cross(r)
    dh = -sum(h) * h + p + (rho - sum(p)) * s.ones(3, 1) / 2

    def drift(f, variables, rates):
        return sum(D(f, x) * u for x, u in zip(variables, rates))

    rhodot = drift(rho, y, rates) + drift(rho, r, spin)
    q = h[0] * h[1] + h[0] * h[2] + h[1] * h[2]
    check(
        "Spin torque, matter balance and propagation of the normal constraint",
        r.dot(spin),
        drift(energy, r, spin),
        rhodot + sum(h) * rho + h.dot(p),
        drift(q, h, dh) - rhodot + 2 * sum(h) * (q - rho),
    )
    # The rank test uses coefficients fixed by the device, not the unknown spin.
    k, u = vector("k"), vector("u")
    M = s.Matrix.vstack(k.T, u.T, 2 * u.cross(k).T)
    delta = u.cross(k).dot(u.cross(k))
    w = M * r
    reconstruction = (u.dot(u) * w[0] - k.dot(u) * w[1]) * k
    reconstruction += (k.dot(k) * w[1] - k.dot(u) * w[0]) * u + w[2] / 2 * u.cross(k)
    check(
        "Geometric spin inversion and the response determinant",
        M.det() + 2 * delta,
        u.dot(2 * k.cross(r)) - w[2],
        reconstruction - delta * r,
        axes.adjugate() * (axes * r) - axes.det() * r,
    )


def ensembles():
    d, z, k = s.symbols("d z k", real=True)
    r = s.Matrix([d, -d, z])
    base = s.Matrix([0, 1, 3])
    H = 3 * I2 + X + Y
    energy = s.trace(state(r) * H)
    p = s.Matrix([s.trace(state(r) * B) for B in [I2 + X, I2 + Y, I2]])
    correction = s.ones(3, 1) * (energy - sum(p)) / 2
    accel = -sum(base) * base + p + correction
    rdot = -s.I * (H * state(r) - state(r) * H)
    check(
        "Antipodal spin ensembles and the second metric derivative",
        (state(r) + state(-r)) / 2 - I2 / 2,
        energy - 3,
        accel - s.Matrix([1 + d, -3 - d, -11]),
        s.trace(rdot * X) - 2 * z,
        s.trace(rdot * Y) + 2 * z,
        (accel[0] - 1) ** 2 - d * d,
        2 * d * d + z * z - r.dot(r),
    )
    # Direct differentiation of the response along the tangent vector.
    t = s.symbols("t", real=True)
    h = base + t * accel
    product_rates = s.Matrix([h[j] * h[(j + 1) % 3] for j in range(3)])
    trace = sum(product_rates)
    dev = product_rates - s.ones(3, 1) * trace / 3
    excess = R(6, 5) * dev.dot(dev)
    v = (k + trace) ** 2 + excess
    norm = s.sqrt(v)
    e = (1 + 4 * t) * (norm - k)
    slope = D(e, t).subs(t, 0)
    check(
        "Calibrated slopes, including the cancellation at kappa=9",
        D(trace, t).subs(t, 0) + 16 - d,
        D(excess, t).subs(t, 0) + R(528, 5) + 24 * d,
        D(slope, d) * norm.subs(t, 0) - k + 9,
        slope.subs(k, 0) + (4 + d) * s.sqrt(5),
        (slope.subs(k, 0) + 4 * s.sqrt(5)) ** 2 - 5 * d * d,
    )
    XX = s.kronecker_product(X, X)

    def corr(v):
        matrix = (
            sum((s.kronecker_product(state(f), state(f)) for f in [v, -v]), s.zeros(4))
            / 2
        )
        return s.trace(XX * matrix)

    check(
        "Conditional two-copy states can retain a preparation label",
        corr(r) - d * d,
        s.trace(XX * s.kronecker_product(I2 / 2, I2 / 2)),
    )


def rigid():
    t, u, b, c = s.symbols("t u b c", real=True)
    a = s.symbols("a", positive=True)
    amp = s.Function("e")(t)
    # u = cos(chi) avoids polar coordinate divisions by sin(chi).
    N = 1 + amp * u
    angular = a * a * (1 - u * u)
    metric = [-N * N, a * a / (1 - u * u), angular, angular * s.sin(b) ** 2]
    ricci = audit.mixed_ricci((t, u, b, c), metric)
    stress = audit.trace_reverse(ricci)
    rho = 3 / a**2
    p = -rho + 2 / (a * a * N)
    check(
        "Pressure pulse, all mixed Einstein entries from the metric",
        stress - s.diag(-rho, p, p, p),
        ricci.trace() - 12 / a**2 + 6 / (a * a * N),
        D(p, u) * N + (rho + p) * D(N, u),
        3 * (1 + p / rho) / 2 - 1 / N,
    )
    clock = t + (1 - s.cos(t)) * u / 2
    source = {amp: s.sin(t) / 2}
    box = {a: 1, u: R(1, 2)}
    curve = ricci.trace().subs(source)
    price = (rho**2 + (rho + p) ** 2 + R(9, 4)).subs(source).subs(box)
    gain = 1 / (2 * (1 + price))
    check(
        "Proper phase, invariant slope and two changing gains",
        D(clock, t) - N.subs(source),
        D(curve, t).subs(t, 0) - 3 * u / a**2,
        D(curve, u).subs(t, 0),
        gain.subs(t, 0) - R(2, 65),
        gain.subs(t, s.pi / 2) - R(50, 1481),
        s.integrate(4 * s.pi * a**3 * s.sin(b) ** 2 * rho, (b, 0, s.pi))
        - 6 * s.pi**2 * a,
    )
    cylinder = audit.mixed_ricci((t, u, b, c), [-1, 1, 1, s.sin(b) ** 2])
    L, area = s.symbols("L area", real=True)
    meter = I2 + Z / 2
    r = state(s.Matrix([1, 0, 0]))
    E = s.trace(4 * s.pi * L * area * meter * r)
    press = -D(E, L).subs(area, 1) / (4 * s.pi)
    flat = audit.mixed_ricci((t, u, b, c), [-1, 1, 1, 1])
    check(
        "Rigid line and compensated torus, with equal local meters",
        audit.trace_reverse(cylinder) - s.diag(-1, -1, 0, 0),
        audit.trace_reverse(flat)
        - s.eye(4)
        - s.diag(-s.trace(meter * r), press, press, press),
        s.trace(meter**2 * r) - R(5, 4),
        R(1, 2) / (1 + 1 + R(4, 5) + R(5, 4)) - R(10, 81),
    )


def closed():
    t, u, b, c, z = s.symbols("t u b c z", real=True)
    V = 2 * s.pi**2
    a = s.Function("a", positive=True)(t)
    angular = a * a * (1 - u * u)
    metric = [-1, a * a / (1 - u * u), angular, angular * s.sin(b) ** 2]
    F = audit.trace_reverse(audit.mixed_ricci((t, u, b, c), metric))
    normal = 3 * (1 + D(a, t) ** 2) / a**2
    p = -(1 + D(a, t) ** 2 + 2 * a * D(a, t, 2)) / a**2
    check("Closed spatial geometry from a general radius", F - s.diag(-normal, p, p, p))
    v, A, r, x = s.symbols("v A r x", real=True)
    H = V * x * (3 * I2 + Z)
    spin = state(s.Matrix([r, 0, z]))
    M = s.trace(H * spin)
    rho = H / (V * x**3)
    pressure = -D(M, x) / (3 * V * x**2)
    variance = s.trace(spin * rho**2) - s.trace(spin * rho) ** 2
    check(
        "Closed coherent medium, virtual work and source variance",
        pressure + (3 + z) / (3 * x * x),
        s.trace(spin * rho).subs(z, 3 * v**2) - 3 * (1 + v * v) / x**2,
        variance * x**4 - (1 - (r * r + z * z) + r * r),
        M.subs(z, 3 * v * v) - 3 * V * x * (1 + v * v),
    )
    theta = V * (2 * A * t + v * t * t)
    moving = state(s.Matrix([r * s.cos(theta), r * s.sin(theta), z]))
    hamiltonian = H.subs(x, A + v * t)
    check(
        "Schrodinger evolution on a coasting sphere",
        moving.diff(t) + s.I * (hamiltonian * moving - moving * hamiltonian),
        D(M.subs(x, A + v * t), t)
        + pressure.subs(x, A + v * t) * D(V * (A + v * t) ** 3, t),
    )


def delay():
    x, a, w, tau = s.symbols("x a w tau", positive=True)
    y = x * s.log(x) ** 2
    h = -6 - x**2 * (2 * s.log(x) ** 2 - 2 * s.log(x) + 1) / 8
    V = 3 * h * h - y * y / 2
    detector = V * (R(3, 4) * I2 + Z / 2)
    r = state(s.Matrix([s.sqrt(3) * s.cos(w) / 2, s.sqrt(3) * s.sin(w) / 2, R(1, 2)]))
    angular = a**3 * V
    check(
        "Release, active source, pressure and exchange with the scalar",
        s.trace(detector * r) - V,
        s.trace(detector**2 * r) - V**2 - R(3, 16) * V**2,
        D(r, w) * angular + s.I * a**3 * (detector * r - r * detector),
        D(h, x) * y + y**2 / 2,
        D(y, x) * y + 3 * h * y + D(V, x),
        D(s.exp(-1 / tau), tau) - y.subs(x, s.exp(-1 / tau)),
        2 * D(h, x) * y + 3 * h**2 + y**2 / 2 - s.trace(detector * r),
    )


def dust():
    # No power-law profile is substituted in the metric calculation.
    t, x, b, c = s.symbols("t x b c", positive=True)
    radius = s.Function("R", positive=True)(t, x)
    length = D(radius, x)
    ricci = audit.mixed_ricci(
        [t, x, b, c], [-1, length**2, radius**2, radius**2 * s.sin(b) ** 2]
    )
    h, u = D(length, t) / length, D(radius, t) / radius
    density = u * u + 2 * h * u
    p = -2 * D(radius, t, t) / radius - u**2
    q = -D(radius, t, t) / radius - D(length, t, t) / length - u * h
    M = radius * D(radius, t) ** 2 / 2
    check(
        "Arbitrary marginally bound radius from the coordinate connection",
        audit.trace_reverse(ricci) - s.diag(-density, p, q, q),
        D(M, x) - length * radius**2 * density / 2,
        D(M, t) + D(radius, t) * radius**2 * p / 2,
    )
    F = s.Function("F", positive=True)(x)
    G = s.Symbol("G", positive=True)
    time = 1 + c * t + x**2
    R0 = F * time ** R(2, 3)
    A = D(R0, x)
    d = D(F, x) * time ** R(2, 3) / A
    U, H = D(R0, t) / R0, D(A, t) / A
    B = U * U
    number = F**2 * D(F, x) / (4 * s.pi * A * R0**2)
    mass = R0 * D(R0, t) ** 2 / (2 * G)
    trace = B + 2 * H * U
    check(
        "Profile-independent dust equations and mass balance",
        H - U * (3 * d - 1) / 2,
        2 * D(R0, t, t) / R0 + B,
        D(R0, t, t) / R0 + D(A, t, t) / A + U * H,
        trace - 3 * B * d,
        trace - 8 * s.pi * G * number * 2 * c * c / (3 * G),
        mass - 2 * c * c * F**3 / (9 * G),
        D(mass, t),
        D(mass, x) - 4 * s.pi * A * R0**2 * number * 2 * c * c / (3 * G),
        R(4, 5) * (B - H * U) ** 2 - R(9, 5) * B**2 * (1 - d) ** 2,
    )
    r = x - R(2, 3) * x**3 + x**5 / 5
    compact_mass = s.integrate(r * r * D(r, x), (x, 0, 1)) * 2 * c**2 / (3 * G)
    check(
        "Compact cloud and two smooth tails",
        compact_mass - c * c * 1024 / (30375 * G),
        D(r, x) - (1 - x * x) ** 2,
        D(x / s.sqrt(1 + x**2), x) - (1 + x**2) ** R(-3, 2),
    )
    z, d = s.symbols("z d", real=True)
    ratio = 1 + (1 - z * z) / (2 + z) ** 2
    fee = 9 * d**2 * (1 + ratio) + R(9, 5) * (1 - d) ** 2
    check(
        "Both sixth-power bounds as sums of nonnegative terms",
        R(4, 3) - ratio - (1 + 2 * z) ** 2 / (3 * (2 + z) ** 2),
        fee - R(18, 11) - R(9, 55) * (11 * d - 1) ** 2 - 9 * d * d * (ratio - 1),
        21 - fee - (1 - d) * (96 + 114 * d) / 5 - 9 * d * d * (R(4, 3) - ratio),
    )
    for name, profile, limit in (
        ("thin", x / s.sqrt(1 + x * x), 0),
        ("wide", x, R(3, 7)),
    ):
        frac = s.factor(
            time * D(profile, x) / (time * D(profile, x) + 4 * x * profile / 3)
        )
        # The scaled price has different finite nonzero limits.
        measured = fee.subs(d, frac) * (2 * c / (3 * time)) ** 4
        check(
            f"Decay in comoving labels, {name} profile",
            s.limit(frac, x, s.oo) - limit,
            s.limit(measured * x**8, x, s.oo) - fee.subs(d, limit) * (2 * c / 3) ** 4,
        )


def star():
    x, R0, c, G = s.symbols("x R c G", positive=True)
    s0, b = s.sqrt(1 - c * R0**2), s.sqrt(1 - c * x * x)
    N = (3 * s0 - b) / 2
    pressure = 3 * c * (b - s0) / (2 * N)
    rho = 3 * c / (8 * s.pi * G)
    m = c * x**3 / (2 * G)
    check(
        "Hydrostatic equilibrium, enclosed mass and the binding bound",
        D(pressure, x) * N + (3 * c + pressure) * D(N, x),
        D(m, x) - 4 * s.pi * x**2 * rho,
        m.subs(x, R0) - 4 * s.pi * R0**3 * rho / 3,
        s.integrate(4 * s.pi * x**2 * rho * c * x**2 / 2, (x, 0, R0))
        - 3 * c * c * R0**5 / (20 * G),
    )


def evolve(T, x):
    """Nine real variables with the trace source retained."""
    y = x[:3]
    h = x[3:6]
    rx, ry, rz = x[6:9]
    p = tuple(mp.fprod(y) * b * (1 + r) for b, r in zip(y, (rx, ry, 0)))
    rho = mp.fprod(y) * (sum(y) + y[0] * rx + y[1] * ry)
    return (
        *(-s0 * w for s0, w in zip(h, y)),
        *(-sum(h) * s0 + f + (rho - sum(p)) / 2 for s0, f in zip(h, p)),
        2 * y[1] * rz,
        -2 * y[0] * rz,
        2 * (y[0] * ry - y[1] * rx),
    )


def ket(T, x):
    """Proper periods and momenta, plus a complex two-component spinor."""
    a = x[:3]
    u = x[3:6]
    z, w = x[6:8]
    V = mp.fprod(a)
    pair = z.conjugate() * w
    K = 1 / a[0] + 1j / a[1]
    # The scalar part of K is dropped as a common phase.
    return (
        *(s0 * j / V for s0, j in zip(a, u)),
        (1 + 2 * pair.real) / a[0],
        (1 + 2 * pair.imag) / a[1],
        1 / a[2],
        -1j * K.conjugate() * w,
        -1j * K * z,
    )


def trace_shear(h):
    B = [h[i] * h[(i + 1) % 3] for i in range(3)]
    q = sum(B)
    return q, mp.mpf(6) / 5 * sum((b - q / 3) ** 2 for b in B)


def meter_read(i, m, v, force, noise, k, b):
    def S(x, coupling):
        return i / (
            1 + (m + x) ** 2 + v + coupling * coupling * ((force - b) ** 2 + noise)
        )

    def W(x):
        return (4 / S(x, 1) - 1 / S(x, 2)) / 3

    return mp.sqrt(i * max(W(k), W(-k)) - 1) - k


def realize_case(d, z, t):
    N, one = mp.mpf(0), mp.mpf(1)
    y = (one, one, one)
    h = (N, one, 3 * one)
    args = dict(degree=36, tol=mp.mpf("1e-52"))
    real = mp.odefun(evolve, N, (*y, *h, d, -d, z), **args)(t)
    first = mp.sqrt((1 + z) / 2)
    last = d * (1 - 1j) / (2 * first) if first else mp.mpc(1)
    other = mp.odefun(ket, N, (*y, *h, first, last), **args)(t)
    a, u = [v.real for v in other[:3]], [v.real for v in other[3:6]]
    V = mp.fprod(a)
    pair = other[6].conjugate() * other[7]
    r = (2 * pair.real, 2 * pair.imag, abs(other[6]) ** 2 - abs(other[7]) ** 2)
    recovered = (*(1 / b for b in a), *(j / V for j in u), *r)
    check_state = max(abs(x - w) for x, w in zip(real, recovered))
    m, v = trace_shear(real[3:6])
    y = real[:3]
    rho = mp.fprod(y) * (sum(y) + y[0] * real[6] + y[1] * real[7])
    E = mp.sqrt(m * m + v) / mp.fprod(y)
    B = y[0] * mp.fprod(y)
    recovered_E = V * meter_read(
        one / 2, m, v, B * (1 + r[0]), B * B * (1 - r[0] ** 2), N, 5
    )
    statistic = ((E - 9 / mp.sqrt(5)) / t + 4 * mp.sqrt(5)) ** 2
    return (
        check_state,
        m - rho,
        sum(q * q for q in r) - 1,
        E - recovered_E,
        E,
        statistic,
    )


def spectrum():
    # Independent Pauli and matrix-block calculations for G.53--63.
    a, u, v = s.symbols("a u v", positive=True)
    th = s.symbols("theta", real=True)
    g = s.Function("g", positive=True)(a)
    B, V = 3 * I2 + Z, 2 * s.pi**2
    spin = state(
        s.Matrix([s.sqrt(7) * s.cos(th) / 4, s.sqrt(7) * s.sin(th) / 4, R(3, 4)])
    )
    h = V * g * B
    T = h / (V * a**3)
    W = -D(h, a) / (3 * V * a**2)
    p = s.trace(spin * W)
    rho = s.trace(spin * T)
    check(
        "Arbitrary level curves, rotating pure spin and power",
        spin**2 - spin,
        -s.I * (h * spin - spin * h) - 2 * V * g * D(spin, th),
        s.trace(spin * T**2) - rho**2 - 7 * g**2 / (16 * a**6),
        s.trace(spin * h) - 15 * V * g / 4,
        v * D(s.trace(spin * h), a) + p * 3 * V * a * a * v,
    )
    # Use speed squared, so one half its radius derivative is acceleration.
    b = s.exp(-1 / (a - 1))
    speed2 = (1 - b) / 4
    acc = D(speed2, a) / 2
    active = a * (1 - b / 5)
    check(
        "Sector one, Einstein components from the stress and slope",
        rho.subs(g, active) - 3 * (1 + speed2) / a**2,
        p.subs(g, active).doit() + (1 + speed2 + 2 * a * acc) / a**2,
        s.trace(h * spin).subs(g, active) - 3 * V * a * (1 + speed2),
        (b + a * D(b, a)).subs(a, 1 + 1 / u) - s.exp(-u) * (1 + u + u * u),
        4 * (1 + u / 2) ** 2 - (1 + u + u * u) - (3 + 3 * u),
    )
    # An arbitrary target in M2(C) + M2(C), with independent entries.
    M, N = [s.Matrix(2, 2, s.symbols(name + "0:4")) for name in ("m", "n")]
    H = s.diag(V * a * B, V * active * B)
    U = s.diag(V * a * B, V * a * B)
    K = (3 * I2 - Z) / (8 * V * (active - a))
    Y = K * (N - M)
    L = s.diag(I2, -I2)
    check(
        "All block targets from level and uniform spin matrices",
        s.diag(M, M) + (H - U) * s.diag(Y, Y) - s.diag(M, N),
        H * L - L * H,
        L**2 - s.eye(4),
    )
    cancel = s.diag(B.inv(), B.inv())
    x0, x1 = V * a, V * active
    mid, gap = (x0 + x1) / 2, x0 - x1
    check(
        "Spin cancellation, midpoint ambiguity and the half-gap",
        H * cancel - s.diag(x0 * I2, x1 * I2),
        mid + gap / 2 - x0,
        mid - gap / 2 - x1,
        gap / 2 - s.pi**2 * a * b / 5,
    )


def numeric():
    with mp.workdps(75):
        checks = []

        def compare(label, x, y, show=False):
            error = abs(x - y) / max(1, abs(x), abs(y))
            if not mp.isfinite(error) or error > mp.mpf("1e-40"):
                raise ArithmeticError(f"{label}: residual {error}")
            checks.append(error)
            if show:
                print("  ", label, mp.nstr(x, 18))

        print("Feedback on a unit torus, proper time 0.001")
        t = mp.mpf("0.001")
        zero, one = mp.mpf(0), mp.mpf(1)
        for j, v in enumerate(((zero, one), (one / mp.sqrt(2), zero))):
            for sign in (1, -1):
                d, z = [sign * x for x in v]
                name = ("axial", "tilted")[j] + ("+" if sign == 1 else "-")
                *residuals, energy, event = realize_case(d, z, t)
                for w, e in zip(("spinor", "normal", "norm", "receiver"), residuals):
                    compare(name + " " + w, e, zero)
                if not ((0 <= event < 1) if j == 0 else (1 < event < 4)):
                    raise ArithmeticError(f"{name}: threshold not separated")
                print(
                    "  ",
                    name,
                    "  E",
                    mp.nstr(energy, 18),
                    "  event statistic",
                    mp.nstr(event, 15),
                )

        print("Static pressure, two settings, and volume integration")
        for t in [zero, mp.pi / 2, mp.mpf("2.25")]:
            N = 1 + mp.sin(t) / 4
            value = meter_read(one / 2, 3 * one, zero, 2 / N, 9 * one / 4, 2 * one, one)
            compare(
                f"t={mp.nstr(t, 6)} closed total",
                4 * mp.pi * mp.quad(lambda w: value * mp.sin(w) ** 2, [0, mp.pi]),
                6 * mp.pi**2,
                True,
            )
        print("Binding for c=1 and 8*pi*G=1")
        for a in [one / 2, mp.sqrt(3) / 2]:
            core = 12 * mp.pi * mp.quad(lambda x: x * x / mp.sqrt(1 - x * x), [0, a])
            mass = 4 * mp.pi * a**3
            gap = core - mass
            compare(
                "binding at R=" + mp.nstr(a, 6),
                gap,
                6 * mp.pi * (mp.asin(a) - a * mp.sqrt(1 - a * a)) - mass,
                True,
            )
            if gap < 6 * mp.pi * a**5 / 5:
                raise ArithmeticError("Binding lower bound violated")
        print("Cloud receivers at two exterior sites, G=1")
        for z in [-one / 2, zero, one / 2]:
            i = (1 - z * z) / 2
            c = mp.sqrt(2 + z)
            expected = c * c * 1024 / 30375
            integral = mp.quad(
                lambda x: (x - 2 * x**3 / 3 + x**5 / 5) ** 2
                * (1 - x * x) ** 2
                * 2
                * c
                * c
                / 3,
                [0, 1],
            )
            compare("polarization " + mp.nstr(z, 4) + " mass", integral, expected, True)
            for t, x in [(one, 2 * one), (2 * one, 5 * one)]:
                w = 1 + c * t + x * x
                r = (8 * one / 15) * w ** (2 * one / 3)
                B = (2 * c / (3 * w)) ** 2
                excess = 9 * B**2 / 5
                a0 = 2 * one / 3
                freq = a0 * (2 + z)
                noise = a0 * a0 * (1 - z * z)
                # The exterior receiver uses an internal reference arm.
                q = meter_read(i, zero, excess, freq, noise, zero, one)
                compare("exterior", mp.sqrt(5) * r**3 * q / 6, integral)
        print("Noncompact receiver and direct shell integrations")
        for thin in [True, False]:
            for x in [one, 10 * one, 100 * one]:
                F = (lambda w: w / mp.sqrt(1 + w * w)) if thin else (lambda w: w)

                def radius(w):
                    return F(w) * (1 + w * w) ** (2 * one / 3)

                c = mp.sqrt(2)
                fd = mp.diff(F, x)
                length = mp.diff(radius, x)
                r = radius(x)
                U = 2 * c / (3 * (1 + x * x))
                H = (
                    mp.diff(lambda u: 2 * c * F(u) / (3 * (1 + u * u) ** (one / 3)), x)
                    / length
                )
                m, v = trace_shear((H, U, U))
                f = fd * (1 + x * x) ** (2 * one / 3) / length
                moment = (3 * U * U * f / 2) ** 2 * 5
                price = m * m + v + moment
                M = mp.quad(lambda w: 2 * c * c * F(w) ** 2 * mp.diff(F, w) / 3, [0, x])
                compare("shell", r**3 * (m / 3 + mp.sqrt(5 * v / 9)) / 2, M)
                compare("profile", M, 2 * c * c * F(x) ** 3 / 9)
                if not 72 * M * M / 11 <= r**6 * price <= 84 * M * M:
                    raise ArithmeticError("Weighted bounds failed")
                print(
                    "  ",
                    "thin" if thin else "wide",
                    "x",
                    mp.nstr(x, 5),
                    "M",
                    mp.nstr(M, 13),
                    "R^6 D",
                    mp.nstr(r**6 * price, 13),
                )
        print(
            "Two sectors at fixed radii, compare with a simultaneous coasting solution"
        )
        for u in ("0.04", "0.10", "0.12", "0.24", "0.5"):
            a = one + mp.mpf(u)

            def cut(x):
                return mp.exp(-1 / (x - 1)) if x > 1 else zero

            def levels(x):
                return 2 * mp.pi**2 * x * (1 - cut(x) / 5)

            def speed(x):
                return mp.sqrt(1 - cut(x)) / 2

            time = mp.quad(lambda x: 1 / speed(x), [one, a])
            a0 = one + time / 2
            total = 6 * mp.pi**2 * a * (1 + speed(a) ** 2)
            half = (2 * mp.pi**2 * a - levels(a)) / 2
            compare("sector total", total, 15 * levels(a) / 4)
            compare("gap", half, mp.pi**2 * a * mp.exp(-1 / (a - 1)) / 5)
            pressure = (
                -(1 + speed(a) ** 2 + 2 * a * mp.diff(speed, a) * speed(a)) / a**2
            )
            compare(
                "stress", pressure, -15 * mp.diff(levels, a) / (24 * mp.pi**2 * a**2)
            )
            if not (
                a0 > a
                and total < 15 * (2 * mp.pi**2) * a0 / 4
                and (half > mp.mpf("0.001")) == (a >= mp.mpf("1.24"))
            ):
                raise ArithmeticError("Sector ordering or resolution mismatch")
            print(
                "   a",
                mp.nstr(a, 4),
                "a0-a",
                mp.nstr(a0 - a, 10),
                "E1/E0 at equal radius",
                mp.nstr(levels(a) / (2 * mp.pi**2 * a), 16),
                "half-gap",
                mp.nstr(half, 10),
            )
        print(
            f"  {len(checks)} numerical comparisons at 75 digits, scaled tolerance 1e-40."
        )


if __name__ == "__main__":
    print(f"SymPy {s.__version__}, mpmath {mp.__version__}")
    qubits()
    settings()
    coherent()
    finite()
    torus()
    ensembles()
    delay()
    closed()
    rigid()
    star()
    dust()
    spectrum()
    numeric()
    print(
        f"PASS: {audit.group_count} groups, {audit.zero_count} exact scalar residuals."
    )
