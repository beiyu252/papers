"""Finite-dimensional checks for The Symmetry–Order Conservation Law.

Python >=3.10, NumPy >=1.24. No external data, network or writes.
Run without -O. Numerical examples are distinct from the Lean kernel replay.
"""

from __future__ import annotations

from fractions import Fraction
from functools import reduce
from itertools import product
from math import cos, exp, log, log2, pi, sin, sqrt

import numpy as np

if not __debug__:
    raise RuntimeError("Assertions are needed. Run Python without -O.")

rng = np.random.default_rng(271228)
TOL = 2e-8
tests = []


def test(f):
    tests.append(f)
    return f


def close(a, b, tol=TOL):
    np.testing.assert_allclose(a, b, rtol=tol, atol=tol)


def eye(n):
    return np.eye(n, dtype=complex)


I = eye(2)
X = I[::-1].copy()
Z = np.diag([1.0, -1.0]).astype(complex)
Y = 1j * X @ Z


def tr(a):
    return np.trace(a)


def hs(a, b):
    return np.vdot(a, b).real


def adj(a):
    return a.conj().T


def conj(u, a):
    return u @ a @ adj(u)


def kron(*xs):
    return reduce(np.kron, xs)


def tp(x, n):
    return kron(*[x] * n)


def dyad(v):
    return np.outer(v, v.conj())


def herm(x):
    return (x + adj(x)) / 2


def unitary(d):
    return np.linalg.qr(rng.normal(size=(d, d)) + 1j * rng.normal(size=(d, d)))[0]


def eig(a):
    return np.linalg.eigvalsh(a)


def tnorm(a):
    return np.linalg.svd(a, compute_uv=False).sum()


def entropy(a):
    e = eig(a)
    close(sum(e), 1)
    assert e.min() > -TOL
    return -sum(x * log2(x) for x in e if x > 1e-12)


def h2(p):
    return -sum(x * log2(x) for x in (p, 1 - p) if x > 0)


def layers(a, tol=1e-8):
    """List separated eigenvalues and orthonormal frames, increasing order."""
    l, v = np.linalg.eigh(a)
    ids = np.split(np.arange(len(l)), np.flatnonzero(np.diff(l) > tol) + 1)
    return [(l[i].mean(), v[:, i]) for i in ids]


def support(a):
    l, v = np.linalg.eigh(a)
    return v[:, l > 1e-8]


def proj(v):
    return v @ adj(v)


def check_state(a):
    close(a, adj(a))
    close(tr(a), 1)
    assert eig(a)[0] >= -TOL


def min_block(rho, oracle):
    """Recover the normalized smallest block with a supplied preparation routine.

    rho must be full rank. Each call oracle(B) must return a density matrix
    supported on the minimum eigenspace of the full-rank nonuniform B.
    The numerical checks assume well-separated nonidentical eigenvalues.
    """
    check_state(rho)
    data = layers(rho)
    if data[0][0] <= 0:
        raise ValueError("full-rank trial required")
    if len(data) == 1:
        return rho.copy(), []
    low, v = data[0]
    delta = data[1][0] - low
    P = proj(v)
    r = v.shape[1]
    eps = delta / (2 + 2 * delta)
    logbook = []

    def ask(mu=None):
        trial = rho if mu is None else (1 - eps) * rho + eps * mu
        q = layers(trial)
        assert len(q) >= 2 and q[0][0] > 1e-9
        b = oracle(trial)
        check_state(b)
        if np.linalg.norm(b - proj(q[0][1]) @ b) > 1e-7:
            raise ValueError("reply is not supported on the minimum block")
        close(hs(trial, b), q[0][0])
        close(P @ b, b)
        return b

    pieces = [ask()]
    while True:
        dims = [support(b).shape[1] for b in pieces]
        n = sum(dims)
        assert 1 <= n <= r
        for j, b in enumerate(pieces):
            for c in pieces[:j]:
                close(b @ c, 0.0)
        budget = 2 * (r - len(pieces)) - int(n < r)
        if logbook:
            assert budget < logbook[-1][1]
        logbook.append((dims, budget))
        if n < r:
            pieces.append(ask(sum(pieces) / len(pieces)))
            continue
        idx = next(
            (
                i
                for i, b in enumerate(pieces)
                if np.linalg.norm(dims[i] * b - proj(support(b))) > 1e-7
            ),
            None,
        )
        if idx is None:
            break
        others = pieces[:idx] + pieces[idx + 1 :]
        mu = pieces[idx]
        if others:
            C = sum(others) / len(others)
            gamma = eig(C)[-(r - dims[idx])]
            assert gamma > 0
            a = gamma / (2 + 2 * gamma)
            mu = a * mu + (1 - a) * C
        b = ask(mu)
        assert support(b).shape[1] < dims[idx]
        close(proj(support(pieces[idx])) @ b, b)
        pieces[idx] = b
    ret = sum(k * b for k, b in zip(dims, pieces)) / r
    close(ret, P / r)
    assert len(logbook) <= 2 * r - 1
    return ret, logbook


def spectral_blocks(rho, oracle):
    """Use positive mixtures to expose the layers in succession."""
    base = layers(rho)
    if base[0][0] <= 0:
        raise ValueError("full-rank trial required")
    previous = np.zeros_like(rho)
    out = []
    R = 0
    for _, v in base:
        a = 1 - 1 / (2 * (1 + R))
        trial = rho if R == 0 else (1 - a) * rho + (a / R) * previous
        target, record = min_block(trial, oracle)
        rank = v.shape[1]
        close(rank * target, proj(v))
        previous += rank * target
        R += rank
        out.append((target, record))
    close(previous, eye(len(rho)))
    assert sum(len(x[1]) for x in out) <= 2 * len(rho) - len(base)
    return out


def response(trial, kind):
    # One example of an available response mechanism in the full state space.
    # This function is a test oracle, not a derivation of physical availability.
    v = layers(trial)[0][1]
    r = v.shape[1]
    if kind == "adversarial":
        w = np.ones(r)
        w[-1] = 2
    elif kind == "rank-one":
        w = np.zeros(r)
        w[0] = 1
    elif kind == "flat":
        w = np.ones(r)
    else:
        w = rng.integers(0, 5, size=r).astype(float)
        w[0] = 2
    return conj(v @ unitary(r), np.diag(w / w.sum()))


@test
def exact_budget_instance():
    """Exact rational run, rank three and five requests."""
    F = Fraction
    rows = [
        (F(1, 5), F(1, 5), F(3, 5)),
        (F(1, 3), F(2, 3), F(0)),
        (0, 0, 1),
        (1, 0, 0),
        (0, 1, 0),
    ]

    def mean(p, q, r):
        return tuple(r * x + (1 - r) * y for x, y in zip(p, q))

    inquiries = [
        (0, 0, 0),
        rows[0],
        rows[1],
        mean(rows[1], rows[2], F(1, 4)),
        mean(rows[3], rows[2], F(1, 2)),
    ]
    for probe, out in zip(inquiries, rows):
        assert sum(out) == 1 and sum(x * y for x, y in zip(probe, out)) == min(probe)
    assert tuple(F(sum(a), 3) for a in zip(*rows[-3:])) == (F(1, 3),) * 3


@test
def finite_reconstruction():
    """All ranks through 10, noncommuting replies and the longest allowed run."""
    for r in range(1, 11):
        d = r + 2
        a = np.diag([1.0] * r + [2.0, 3.0]) / (r + 5)
        rho = conj(unitary(d), a)
        for k in ("adversarial", "rank-one", "flat", "random"):
            _, book = min_block(rho, lambda b, k=k: response(b, k))
            if k == "adversarial":
                assert len(book) == 2 * r - 1
            if k == "rank-one":
                assert len(book) == r
            if k == "flat":
                assert len(book) == 1
    try:
        min_block(rho, lambda b: eye(len(b)) / len(b))
    except ValueError as ex:
        assert "minimum" in str(ex)
    else:
        raise AssertionError("an invalid response was accepted")


@test
def all_layers_and_kernel():
    """Expose an original kernel by mixing with the maximally mixed state."""
    for ranks in ((2, 1, 2), (3, 3, 4, 1), (5, 2, 1, 2, 3), (1, 2), (1, 1, 1)):
        d = sum(ranks)
        u = unitary(d)
        ell = np.repeat(range(len(ranks)), ranks)
        rho = conj(u, np.diag(ell / ell.sum()))
        trial = (rho + eye(d) / d) / 2
        pieces = spectral_blocks(trial, lambda b: response(b, "adversarial"))
        assert sum(len(b) for _, b in pieces) == 2 * d - len(ranks)
        weights = [r * a for r, (a, _) in zip(ranks, layers(rho))]
        close(sum(q * x[0] for q, x in zip(weights, pieces)), rho)
        for flags in product((0, 1), repeat=len(ranks)):
            P = sum(flag * proj(v) for flag, (_, v) in zip(flags, layers(rho)))
            close(
                sum(
                    flag * w * piece[0]
                    for flag, w, piece in zip(flags, weights, pieces)
                ),
                P @ rho @ P,
            )


s = 1 / 3
b = 3 / 4


def T(t, A):
    """Complex-linear signal translation on a 2 x 2 matrix."""
    theta = pi * t / 2
    c, u = cos(theta), sin(theta)
    return (
        tr(A) * I
        + tr(X @ A) * (c * X - s * u * Z)
        + tr(Y @ A) * Y
        + tr(Z @ A) * (c * Z + u * X / s)
    ) / 2


def signal(t, amplitude=b):
    return T(t, (I + s * amplitude * Z) / 2)


def fixed(t):
    c, u = cos(pi * t / 2), sin(pi * t / 2)
    r = sqrt(s * s * c * c + u * u)
    return (I + (u * X + s * c * Z) / r) / 2


def step_derivative(t):
    c, u = cos(pi * t / 2), sin(pi * t / 2)
    return pi * b / 4 * (c * X - s * u * Z)


def ellipsoid(t):
    c, u = cos(pi * t / 2), sin(pi * t / 2)
    return sqrt((s**4 * c * c + u * u) / (s * s * c * c + u * u))


@test
def analytic_signal():
    A = unitary(2)
    for t in np.linspace(-3.87, 4.41, 73):
        close(T(t, T(0.73, A)), T(t + 0.73, A))
        close(tr(T(t, A)), tr(A))
        close(T(t, I), I)
        P = fixed(t)
        close(P @ P, P)
        close(P @ signal(t), eig(signal(t))[-1] * P)
        assert eig(signal(t)).min() >= 1 / 8 - 1e-11
        n = 2 * P - I
        nx, nz = hs(X, n) / 2, hs(Z, n) / 2
        h = ellipsoid(t)
        close(nx**2 + (s * nz) ** 2, h**2)
        for sign in (-1, 1):
            optimal = (I + sign * (nx * X + s * s * nz * Z) / h) / 2
            close(hs(P, optimal), (1 + sign * h) / 2)
            for dt in (-2.3, 0.31, 1.0, 0.13):
                check_state(T(dt, optimal))
    close(eig(T(1, (I + Z) / 2)), [-1, 2])
    close(ellipsoid(0.5), sqrt(41 / 45))
    close(hs(fixed(0.5), step_derivative(0.5)), pi / (4 * sqrt(5)))
    close(entropy(signal(0)) - entropy(signal(1)), log2(7**7 / (3**3 * 5**5)) / 8)
    assert 7**7 > 3**3 * 5**5


def clock(t):
    f = np.arange(4)
    U = np.exp(2j * pi * np.outer(f, f) / 4) / 2
    return conj(U, np.diag(np.exp(-2j * pi * t * f / 4)))


def bit(i):
    return dyad(I[:, i])


def read_controller():
    # Order: signal, clock, C, J0, J1. Program fixed to read.
    W = np.zeros((64, 64), complex)
    for k, c, j0, j1 in product(range(4), range(2), range(2), range(2)):
        if k in (0, 2):
            n0 = j0 ^ c if k == 0 else j0
            W += kron(
                I, dyad(eye(4)[:, k]), bit(c), np.outer(I[:, n0], I[:, j0]), bit(j1)
            )
        else:
            for sign in (0, 1):
                P = (I + (-1) ** (sign + int(k == 3)) * X) / 2
                W += kron(
                    P,
                    dyad(eye(4)[:, k]),
                    np.outer(I[:, c ^ sign], I[:, c]),
                    bit(j0),
                    np.outer(I[:, j1 ^ sign], I[:, j1]),
                )
    return W


def work(t, x, r, W):
    return conj(
        W, kron(signal(t, (-1) ** x), dyad(clock(t)[:, 0]), bit(x ^ r), bit(0), bit(0))
    )


@test
def clock_records_and_labels():
    W = read_controller()
    close(adj(W) @ W, eye(64))
    close(clock(1), np.roll(eye(4), 1, axis=0))
    close(clock(0.74) @ clock(-0.25), clock(0.49))
    C = kron(I, eye(4), Z, I, I)
    J0 = kron(eye(16), Z, I)
    J1 = kron(eye(32), Z)
    for x, r in product((0, 1), repeat=2):
        for t in (-1, 0, 1, 2, 3, 4):
            a = work(t, x, r, W)
            check_state(a)
            close(hs(C, a), (-1) ** (r if t % 2 else x ^ r))
            close(hs(J0, a), (-1) ** (x ^ r) if t % 4 == 0 else 1)
            close(hs(J1, a), (-1) ** x if t % 2 else 1)

    def q(t, x):
        return (2 * work(t, x, 0, W) + work(t, x, 1, W)) / 3

    for t, d in ((0, 1 / 3), (1, 1)):
        A, B = q(t, 0), q(t, 1)
        close(tnorm(A - B) / 2, d)
        close(hs(J0 if not t else J1, A - B) / 2, d)
    close(entropy(q(0, 0)) - entropy(q(1, 0)), h2(1 / 3))
    P = dyad(np.linalg.eigh(q(0.5, 0))[1][:, -1])
    dt = 1e-5
    close(hs(P, q(0.5 + dt, 0) - q(0.5 - dt, 0)) / (2 * dt), 2 * pi / (9 * sqrt(5)))


@test
def complete_spectrum():
    W = read_controller()
    P = conj(W, kron(fixed(0.5), eye(32)))
    v = conj(W, kron(step_derivative(0.5), eye(32) / 32))
    close(hs(P, v), pi / (4 * sqrt(5)))
    for t in np.linspace(-1.0, 3.0, 25):
        a = conj(W, kron(signal(t), eye(32) / 32))
        close(entropy(a), 5 + entropy(signal(t)))
        close(eig(a), np.repeat(eig(signal(t)) / 32, 32))
    # Exact separation for every positive geometric auxiliary weight.
    for j in range(32):
        assert Fraction(1, 8**j) * Fraction(1, 8) > Fraction(
            1, 8 ** (j + 1)
        ) * Fraction(7, 8)


@test
def static_sector_and_nonselective_error():
    A = signal(0.5)
    P = fixed(0.5)
    r = hs(A, P)
    for m in (1, 2, 5, 11):
        blank = np.diag([0.0] + [1 / m] * m)
        yes, no = kron(blank, P), kron(blank, I - P)
        actual = kron(eye(m + 1) / (m + 1), A)
        measure = kron(eye(m + 1), P)
        close(hs(measure, yes), 1)
        close(hs(measure, no), 0)
        close(tnorm(actual - r * yes - (1 - r) * no) / 2, 1 / (m + 1))
        vel = kron(np.diag([1.0] + [0.0] * m) / (m + 1), step_derivative(0.5))
        close(hs(measure, vel), pi / (4 * (m + 1) * sqrt(5)))


@test
def proper_reductions():
    for k in (2, 3, 5, 6):
        U = tp(Z, k)
        V = kron(X, tp(Z, k - 1))
        D = 2**k
        close(U @ V + V @ U, 0.0)
        states = []
        for t in (0.0, 0.5, 1.0):
            a = (eye(D) + b * (s * cos(pi * t / 2) * U + sin(pi * t / 2) * V)) / D
            states.append(a)
            for i in range(k):
                out = np.trace(a.reshape([2] * (2 * k)), axis1=i, axis2=i + k)
                close(out.reshape(D // 2, D // 2), 2 * eye(D // 2) / D)
        close(entropy(states[0]) - entropy(states[-1]), h2(3 / 8) - h2(1 / 8))
        assert (1 + 1 / s) * 0.25**k < 0.75**k


@test
def diagonal_rotation():
    for t in np.linspace(-4.0, 4.0, 65):
        p = (1 + b * np.cos(t + 2 * pi * np.arange(3) / 3)) / 3
        assert p.min() > 0
        close(p.sum(), 1)
        close(np.sum(p**2), 1 / 3 + b * b / 6)
        close(np.sum(p**3), 1 / 9 + b * b / 6 + b**3 * cos(3 * t) / 36)


def func(A, f):
    vals, U = np.linalg.eigh(A)
    return conj(U, np.diag(f(vals)))


def comm(A, B):
    return A @ B - B @ A


def gen(theta, H):
    return func(H, lambda v: np.exp(-1j * theta * v))


def mixed(d):
    x = rng.standard_normal((d, d)) + 1j * rng.standard_normal((d, d))
    A = x @ adj(x)
    return A / tr(A).real


@test
def twirl_and_corner_zeros():
    # Dephase two blocks, including empty support, with a two-element group.
    for weights in ([1.0, 0.0, 0.0, 0.0], [0.5, 0.5, 0.0, 0.0], [0.2, 0.2, 0.2, 0.4]):
        a = conj(unitary(4), np.diag(weights))
        u = np.diag([1, 1, -1, -1])
        sig = (a + conj(u, a)) / 2
        for k in range(5):
            power = np.linalg.matrix_power(sig, k)
            close(hs(power, a), hs(power, sig))
        kernel = func(sig, lambda v: (v < 1e-11).astype(float))
        close(hs(a, kernel), 0.0)
        H = -func(sig, lambda v: np.log2(np.where(v > 1e-11, v, 1.0)))
        sym = 2 - entropy(sig)
        ordered = hs(a, H) - entropy(a)
        assert min(sym, ordered) > -1e-9
        close(sym + ordered, 2 - entropy(a))


def hermitian_basis(d):
    for j in range(d):
        yield dyad(eye(d)[:, j])
        for k in range(j):
            A = np.outer(eye(d)[:, j], eye(d)[:, k])
            yield (A + adj(A)) / sqrt(2)
            yield 1j * (A - adj(A)) / sqrt(2)


def observed_columns(A):
    return np.concatenate((A.real.ravel(), A.imag.ravel()))


def fit_hamiltonian(pairs):
    # Return one least-squares solution, with its worst Frobenius error.
    bs = list(hermitian_basis(len(pairs[0][0])))
    rhs = np.concatenate([observed_columns(V) for A, V in pairs])
    cols = np.column_stack(
        [
            np.concatenate([observed_columns(-1j * comm(H, A)) for A, V in pairs])
            for H in bs
        ]
    )
    x = np.linalg.lstsq(cols, rhs, rcond=1e-11)[0]
    H = sum(c * u for c, u in zip(x, bs))
    return H, max(np.linalg.norm(-1j * comm(H, A) - V) for A, V in pairs)


@test
def jordan_and_common_hamiltonian():
    for d in (2, 3, 4):
        states = [mixed(d) for _ in range(d * d)]
        a, b0, c = states[:3]

        def mult(x, y):
            return (x @ y + y @ x) / 2

        H = (1j / 4) * comm(a, b0)
        close(mult(a, mult(b0, c)) - mult(b0, mult(a, c)), -1j * comm(H, c))
        recovered, err = fit_hamiltonian([(y, -1j * comm(H, y)) for y in states])
        close(recovered, H)
        assert err < 1e-10
        for y in states:
            for val, V in layers(y):
                close(hs(proj(V), -1j * comm(H, y)), 0.0)
            close(eig(conj(gen(0.7, H), y)), eig(y))
    # An overdetermined fit fails for the true ellipse generator.
    D = (X + Z) / sqrt(2)
    basis = [(I + a / 3) / 2 for a in (D, -D, Y, Z)]

    def true_L(A):
        return pi / 4 * (3 * hs(A, Z) * X - hs(A, X) * Z / 3)

    assert fit_hamiltonian([(a, true_L(a)) for a in basis])[1] > 0.1
    skew = 5 * pi * Y / 12
    slope = max(tnorm(true_L(a) + 1j * comm(skew, a)) / 2 for a in basis)
    close(slope, pi / 9)
    h = 1e-6
    lower = (tnorm(T(h, basis[0] - basis[1])) - tnorm(basis[0] - basis[1])) / (4 * h)
    upper = max(tnorm(T(h, a) - conj(gen(h, skew), a)) / (2 * h) for a in basis)
    assert lower <= upper + 1e-8
    close([lower, upper], [pi / 9, pi / 9], 2e-6)


@test
def biased_comparisons_and_parity():
    p = np.array([4, 2, 2, 1], float) / 9
    q = np.array([1, 2, 2, 4], float) / 9
    for g in range(1, 7):
        rows = [np.zeros(4**g), np.zeros(4**g)]
        for label in product((0, 1), repeat=g):
            rows[sum(label) % 2] += kron(*[(p, q)[j] for j in label]) / (2 ** (g - 1))
        close(rows[0] - rows[1], tp(p - q, g) * 2 ** (1 - g))
        close(np.sum(abs(rows[0] - rows[1])) / 2, 3.0 ** (-g))
    weights = (p + q) / 2
    z = (p - q) / (p + q)
    w = weights @ (z * z)
    close(w, 1 / 5)
    for k in range(1, 6):
        zk = tp(z, k)
        pk = tp(weights, k)
        overlap = pk @ np.sqrt(1 - zk**2)
        assert 0 < overlap <= 1 - w**k / 2
    for g in range(1, 11):
        close(np.abs(tp(np.array([3.0, -3.0]), g)).sum() / 2**g, 3.0**g)
        assert log(2 / (1 + 3.0**g)) <= log(2) - g * log(3) + 1e-12


@test
def two_slope_scales():
    f = lambda t: hs(fixed(t), step_derivative(t))
    close(f(1 / 3), pi / 8)
    close([f(t) for t in range(-4, 5)], 0.0)
    for t in np.linspace(0, 1, 301):
        v = sqrt((1 + 8 * sin(pi * t / 2) ** 2) / 9)
        close(f(t), pi * sin(pi * t) / (12 * v))
        assert f(t) < pi / 8 + 1e-10
    close((1 - ellipsoid(0.5)) / 2, (1 - sqrt(41 / 45)) / 2)


@test
def common_delay_tensor_bound():
    # The local witnesses are T_t^*(E)/M at two genuinely different times.
    # Rank-two P keeps the +Z signal and both levels of a reference qubit.
    # The signal mixtures sit strictly inside the invariant ellipsoid.
    P = kron(bit(0), I)
    sigma = [(I + v * Z / 4 + u * X / 5) / 2 for v, u in ((1, 1), (-1, -1))]
    g = 3
    reference = mixed(2**g)

    def state(t):
        base = sum(kron(tp(T(t, q), g), reference) / 2 for q in sigma)
        order = [v for i in range(g) for v in (i, i + g)]
        order = order + [v + 2 * g for v in order]
        return base.reshape([2] * (4 * g)).transpose(order).reshape(base.shape)

    gamma = state(0)
    witnesses = []
    obs = [(I - X) / 2, (I - (X + Y) / sqrt(2)) / 2]
    times = (1.0, 0.8)
    pairs = []
    for t, E in zip(times, obs):
        check_state(state(t))
        W = sum(hs(E, T(t, A)) * A / 2 for A in (I, X, Y, Z))
        M = max(1, np.linalg.norm(W, ord=2))
        witnesses.append(kron(W / M, I))
        pairs.append((t, kron(E / M, I)))
    assert np.linalg.norm(comm(*witnesses)) > 0.1
    A = sum(witnesses) / 2
    a = -eig(A[:2, :2])[-1]
    assert 0 < a <= 1
    r = a / 8
    s0 = a * a / 256
    for st in (0.0, s0 / 3, s0):
        U = func(A, lambda x, st=st: np.exp(-st * x / 2))
        y = conj(tp(U, g), gamma)
        part = tr(y).real
        tilted = y / part
        check_state(tilted)
        for W, (t, E) in zip(witnesses, pairs):
            B = eye(4) - r * W
            moment = hs(tp(B, g), gamma)
            close(moment, hs(tp(eye(4) - r * E, g), state(t)))
            assert moment <= 1 + 1e-11
            assert hs(tp(B, g), tilted) <= exp(3 * g * st) + 1e-10
        H = sum(kron(*[A if k == j else eye(4) for k in range(g)]) for j in range(g))
        assert -hs(tilted, H) / g <= a / 4 + 1e-10
        assert part <= exp(g * a * st / 4) + 1e-10
    matrix = exp(-3 * a * s0 / 4) * func(A, lambda x: np.exp(-s0 * x)) - P
    assert eig(matrix).min() > -1e-11
    assert 0 < hs(tp(P, g), gamma) < exp(-g * a**3 / 512) < 1


@test
def dissipative_calibration():
    for r in (0.0, 0.125, 0.31, 0.5, 0.7, 0.98, 1.0):
        p = np.array([r, 1 - r])
        # Column j to row i has transition weight p[i].
        J = [sqrt(p[i]) * np.outer(I[:, i], I[:, 1 - i]) for i in (0, 1)]
        rho = np.diag(p)
        root = np.diag(np.sqrt(p))
        C = sum(comm(j, adj(j)) for j in J)
        close(
            sum(conj(j, rho) - (adj(j) @ j @ rho + rho @ adj(j) @ j) / 2 for j in J), 0
        )
        cost = sum(np.linalg.norm(comm(j, root)) ** 2 for j in J)
        q = hs(C, rho)
        close(q, (2 * r - 1) ** 2)
        assert -1e-12 <= cost <= q + 1e-12
        for j in J:
            assert tnorm(comm(j, rho)) <= 2 * np.linalg.norm(comm(j, root)) + 1e-11


@test
def unbiased_bound_and_commutator_gap():
    for n in range(2, 9):
        z = eye(n)
        x = np.exp(2j * pi * np.outer(np.arange(n), np.arange(n)) / n) / sqrt(n)
        close(adj(x) @ x, z)
        ps = [dyad(v) for v in np.vstack([z, x])]
        u = z[0] if n >= 4 else (z[0] + x[0]) / np.linalg.norm(z[0] + x[0])
        P = dyad(u)
        err = 0.0
        for p in ps:
            B = P if hs(p, P) > 0.5 else z - P
            projected = B @ p @ B
            projected /= tr(projected)
            close(comm(P, projected), 0)
            err += 1 - hs(p, projected)
        close(err, min(1.0, 2 - 2 / sqrt(n)))
        close(sum(ps) / (2 * n), z / n)
        # Row-vectorization of [p,B] is (p tensor I - I tensor p.T) vec(B).
        maps = [kron(p, z) - kron(z, p.T) for p in ps]
        G = sum(adj(A) @ A for A in maps) / (2 * n)
        vals = eig(G)
        close(vals[0], 0.0)
        close(vals[1 : 2 * n - 1], 1 / n)
        close(vals[2 * n - 1 :], 2 / n)
    assert 1 / (2 * 2**15) > 1e-5 > 1 / (2 * 2**16)


def axes():
    for p in (X, Y, Z):
        w, v = np.linalg.eigh(p)
        close(w, [-1.0, 1.0])
        yield v[:, 0], v[:, 1]
        yield v[:, 1], v[:, 0]


@test
def six_axis_linear_readouts():
    # For c_ab P_a R P_b^*, one-sided compression annihilates exactly a=0.
    rows = []
    pauli = [I, X, Y, Z]
    for v, z in axes():
        for w in I:
            left = [np.vdot(z, u @ v) for u in pauli]
            right = [np.vdot(w, u @ v) for u in pauli]
            rows.append(np.outer(left, np.conjugate(right)).ravel())
    mtx = np.array(rows)
    close(mtx[:, :4], 0)
    assert np.linalg.matrix_rank(mtx[:, 4:], tol=1e-9) == 12
    # Verify the mixed second derivative entry with the actual complex sign.
    H = herm(rng.normal(size=(4, 4)) + 1j * rng.normal(size=(4, 4)))
    A = np.array([[0, 2, 1], [2, 0, -3], [1, -3, 0.0]])

    def S(m):
        return sum(
            tr(m @ p) * A[j, k] * q / 2
            for j, q in enumerate(pauli[1:])
            for k, p in enumerate(pauli[1:])
        )

    def local(m):
        R = m.reshape(2, 2, 2, 2)
        out = np.empty_like(R)
        for i, j in product(range(2), repeat=2):
            out[:, i, :, j] = S(R[:, i, :, j])
        return out.reshape(4, 4)

    def h(m):
        return -1j * comm(H, m)

    for (v, u), (w, z) in product(axes(), repeat=2):
        a = kron(v, w)
        b0 = kron(u, w)
        c = kron(u, z)
        R = dyad(a)
        Q = local(local(R)) + local(h(R)) - h(local(R))
        d = np.vdot(u, S(dyad(v)) @ v)
        expected = 2j * np.conj(d) * np.vdot(c, H @ a)
        close(np.vdot(c, Q @ c), 0)
        close(np.vdot(c, Q @ b0), expected)


@test
def real_pair_kernel_compression():
    for n in (2, 3, 4):
        I0 = np.eye(n)
        A = I0.copy()
        t = 2 * pi / 5
        A[:2, :2] = [[cos(t), -sin(t)], [sin(t), cos(t)]]
        C = np.roll(I0, 1, axis=0)
        C[0, -1] = -1
        # Orthonormal columns covering traceless real matrices.
        B = np.linalg.qr(I0.reshape(-1, 1), mode="complete")[0][:, 1:]
        J = (
            np.eye(n * n)
            .reshape(n, n, n, n)
            .transpose(1, 0, 2, 3)
            .reshape(n * n, n * n)
        )
        j = B.T @ J @ B
        constraints = []
        for R in (A, C):
            D = B.T @ kron(R, R) @ B
            close(D @ j, j @ D)
            constraints.append(kron(D.T, D.T) + kron(j, j))
        M = np.vstack(constraints)
        assert np.linalg.svd(M, compute_uv=False).min() > 1e-6
        # Right and left station contributions for a non-Hamiltonian test map.
        T = mixed(n) + 1j * mixed(n)
        W = dyad(T.ravel())
        for R in (A, C):
            D = kron(R, R)
            phi = R.ravel() / sqrt(n)
            chi = dyad(phi)
            actual = n * conj(
                kron(R.T, I0), conj(kron(T, I0), chi) + conj(kron(I0, T), chi)
            )
            close(actual, D.T @ W @ D + J @ W @ J)


@test
def four_level_isospectral_plane():
    A = np.array([[0, 1, 2, 0], [0, 0, 1, -1], [0, 0, 0, 2], [0, 0, 0, 0]], dtype=int)
    B = A.T
    assert tr(A @ A @ B) == 0 and tr(A @ A @ A @ B) == 0
    assert tr(A @ A @ B @ B) == 14 and tr(A @ B @ A @ B) == 61
    assert tr(A @ A @ A @ B @ B) == 6 and tr(A @ A @ B @ A @ B) == -6
    assert not (A @ A @ A @ A).any()

    def harmonic(t, A=A):
        V = np.exp(1j * t) * A
        return V + adj(V)

    def rr(t):
        return eye(4) / 4 + harmonic(t) / 16

    def joint(t):
        return sum(kron(rr(t + k * pi / 2), rr(t - k * pi / 2)) for k in range(4)) / 4

    bound = 1 / (4 * sqrt((11 + sqrt(57)) / 2))
    assert bound > 1 / 16
    # The first nonzero obstruction for the shared mixture is its fifth power.
    trace5 = []
    for t in np.linspace(0, 2 * pi, 23):
        R = harmonic(t)
        close([tr(np.linalg.matrix_power(R, j)) for j in range(1, 5)], [0, 22, 0, 178])
        close(eig(R), eig(harmonic(0)))
        close(eig(eye(4) / 4 + bound * R)[0], 0.0)
        check_state(rr(t))
        E = joint(t)
        F = harmonic(2 * t, kron(A, A))
        close(E, eye(16) / 16 + F / 256)
        check_state(E)
        close(E.reshape(4, 4, 4, 4).trace(axis1=0, axis2=2), eye(4) / 4)
        close(E.reshape(4, 4, 4, 4).trace(axis1=1, axis2=3), eye(4) / 4)
        close(tr(np.linalg.matrix_power(F, 5)), 720 * cos(2 * t), tol=1e-9)
        trace5.append(tr(np.linalg.matrix_power(E, 5)).real)
    assert max(trace5) - min(trace5) > 1e-9
    close(
        [4 - entropy(joint(t)) for t in [0, pi / 2]],
        [0.04361965116, 0.04362764651],
        tol=1e-10,
    )
    inputs = [(harmonic(t), harmonic(t + pi / 2)) for t in (0, pi / 2)]
    _, residual = fit_hamiltonian(inputs)
    assert residual > 1e-2


@test
def finite_jet_and_words():
    # Compare projected derivatives and cyclic power sums on a genuine orbit.
    H = herm(rng.normal(size=(3, 3)) + 1j * rng.normal(size=(3, 3)))
    states = [mixed(3) for _ in range(3)]
    power = []
    for t in [0.0, 0.12, 1.4]:
        a, b0, c = [conj(gen(t, H), s) for s in states]
        vals = [tr(a @ b0 @ c), tr(a @ c @ b0)]
        close(vals[1], np.conjugate(vals[0]))
        power.append([sum(v**j for v in vals) for j in (1, 2)])
        for g in (1, 2):
            xs = [tp(q, g) for q in (a, b0, c)]
            # Extract the x1*x2*x3 coefficient by exact inclusion and exclusion.
            coeff = 0j
            for mask in product((0, 1), repeat=3):
                L = sum(x * m for x, m in zip(xs, mask))
                coeff += (-1) ** (3 - sum(mask)) * tr(L @ L @ L)
            close(coeff, 3 * power[-1][g - 1])
    close(power, [power[0]] * 3)


@test
def correlated_single_delay():
    """Compare the joint block law and tensor action, including entangled inputs."""
    h = 2 * np.arctan(1 / 9) / pi
    k = sqrt(41 / 45)
    delta = Fraction(1, 50)
    assert Fraction(41, 45) * (1 + 2 * delta) ** 2 == Fraction(27716, 28125)
    assert Fraction(27716, 28125) < Fraction(149, 150) ** 2

    def run_case(n):
        E = eye(n)
        W = unitary(2 * n)
        V = unitary(n)
        upper = conj(W, kron(fixed(0.5), E))
        xmeter = conj(W, kron(X, E))

        def advance(R):
            K = conj(adj(W), R).reshape(2, n, 2, n).transpose(0, 2, 1, 3)
            a, b0, c, d = K[0, 0], K[0, 1], K[1, 0], K[1, 1]
            B, C = b0 + c, a - d
            co, si = cos(pi * h / 2), sin(pi * h / 2)
            b1 = co * B + 3 * si * C
            c1 = co * C - si * B / 3
            turned = (
                np.block([[a + d + c1, b1 + (b0 - c)], [b1 - (b0 - c), a + d - c1]]) / 2
            )
            direct = sum(
                kron(T(h, np.outer(I[:, i], I[j, :])), K[i, j])
                for i in range(2)
                for j in range(2)
            )
            close(direct, turned)
            return conj(W @ kron(I, V), turned)

        def check_pair(R):
            R1 = advance(R)
            check_state(R)
            check_state(R1)
            value = 2 * hs(upper, R) - 1
            close(value, k * hs(xmeter, R1))
            assert value**2 <= 41 / 45 + TOL
            return value

        for sign in (-1, 1):
            R = conj(W, kron(T(-h, (I + sign * X) / 2), E / n))
            close(check_pair(R), sign * k)
        for _ in range(5):
            R = 0.8 * eye(2 * n) / (2 * n) + 0.2 * mixed(2 * n)
            check_pair(R)
        if n == 2:
            bell = dyad(np.array([1, 0, 0, 1], dtype=complex) / sqrt(2))
            K = 0.52 * bell + 0.48 * eye(4) / 4
            # Negative partial transpose, before the fixed physical wiring.
            pt = K.reshape(2, 2, 2, 2).transpose(0, 3, 2, 1).reshape(4, 4)
            assert eig(pt)[0] < -0.1
            check_pair(conj(W, K))
            # A real auxiliary Y correlation is retained by the full block law.
            check_pair(conj(W, (eye(4) + 0.6 * kron(Y, Y)) / 4))
            # Both endpoints in time are positive here. No claim is made
            # that the entangled test state stays positive at every delay.

    for n in (2, 3, 5):
        run_case(n)


if __name__ == "__main__":
    for j, check in enumerate(tests, 1):
        check()
        print(f"{j:02d}  PASS  {check.__name__}")
    print(f"PASS  {len(tests)} checks")
