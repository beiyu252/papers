"""Finite-dimensional checks for The Symmetry–Order Conservation Law.

Python >=3.10, NumPy >=1.24. No external data, network or writes.
Run without -O. Numerical examples are distinct from the Lean kernel replay.
"""

from __future__ import annotations

from fractions import Fraction
from functools import reduce
from itertools import product
from math import cos, log2, pi, sin, sqrt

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


if __name__ == "__main__":
    for j, check in enumerate(tests, 1):
        check()
        print(f"{j:02d}  PASS  {check.__name__}")
    print(f"PASS  {len(tests)} checks")
