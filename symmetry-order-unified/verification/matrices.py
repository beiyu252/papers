"""Optional matrix checks for §§2–4 and 9, using Python and NumPy.

The two optimizations solve different real linear systems on Hermitian
matrices. Neither system uses eigenvalues of the input or the twirl.
The right sides of the comparisons use the formulas in the paper.
All values here are floating point. The exact checks are in formal/.
"""

from collections import Counter
import numpy as np


def spectrum(a):
    p, v = np.linalg.eigh(a)
    if p.min() < -1e-13:
        raise AssertionError("unexpected negative eigenvalue")
    # Remove only numerical roundoff from exact null spaces in these examples.
    p[np.abs(p) < 1e-13] = 0
    return p, v


def spectral_function(a, f):
    p, v = spectrum(a)
    return (v * f(p)) @ v.conj().T


def log_on_support(x):
    y = np.zeros_like(x)
    y[x > 0] = np.log2(x[x > 0])
    return y


def relative_bits(a, b):
    null = spectral_function(b, lambda x: (x == 0).astype(float))
    if np.linalg.norm(a @ null) > 1e-9:
        return np.inf
    la = spectral_function(a, log_on_support)
    lb = spectral_function(b, log_on_support)
    return np.trace(a @ (la - lb)).real


def trial(a, u, y, t):
    """Definition 1 evaluated directly from the two conditional losses."""
    eye = np.eye(len(a))
    loss = 0.0
    for w, x, z in [(t, a, np.sqrt((1-t)/t)), (1-t, u, -np.sqrt(t/(1-t)))]:
        delta = z * eye - y
        loss += w * np.trace(x @ delta @ delta).real
    return 1 - loss


def gain(p, t):
    a = 1 / len(p)
    return np.sum(t * (1-t) * (p-a)**2 / (t*p + (1-t)*a), axis=-1)


def score(p, t):
    a = 1 / len(p)
    return np.sqrt(t * (1-t)) * (p-a) / (t*p + (1-t)*a)


def hermitian_basis(q, parity):
    """Matrix units in the reflection basis, with a mask for its commutant."""
    whole, fixed = [], []
    for i, v in enumerate(q.T):
        whole.append(np.outer(v, v.conj()))
        fixed.append(True)
        for j, w in enumerate(q.T[:i]):
            e = np.outer(v, w.conj()) / np.sqrt(2)
            whole.extend([e + e.conj().T, 1j * (e - e.conj().T)])
            fixed.extend([parity[i] == parity[j]] * 2)
    return np.array(whole), np.array(fixed)


def optimize(a, u, t, basis):
    """Solve Re Tr(M H_i H_j) y_j = sqrt(t(1-t)) Tr((a-u) H_i)."""
    m = t*a + (1-t)*u
    rhs = np.sqrt(t * (1-t)) * np.einsum("ij,kji->k", a-u, basis).real
    gram = np.einsum("kij,lji->kl", m @ basis, basis).real
    coeff = np.linalg.solve(gram, rhs)
    return np.einsum("k,kij->ij", coeff, basis)


def main():
    rng = np.random.default_rng(2718281828)
    grid, weights = np.polynomial.legendre.leggauss(192)
    grid = ((grid + 1) / 2)[:, None]
    weights = weights / (2 * np.log(2))
    errors, stats = {}, Counter()

    def area(p):
        return weights @ (gain(p, grid) / grid[:, 0])

    def check(name, lhs, rhs, tol=1e-10):
        difference = float(np.max(np.abs(lhs - rhs)))
        if not difference < tol:
            raise AssertionError(f"{name} error {difference:.3g} exceeds {tol:.3g}")
        errors[name] = max(difference, errors.get(name, 0.0))

    def random_matrix(d):
        return rng.normal(size=(d, d)) + 1j * rng.normal(size=(d, d))

    def unitary(d):
        return np.linalg.qr(random_matrix(d))[0]

    for d in range(1, 9):
        a = 1 / d
        u = a * np.eye(d)
        for k in range(12):
            stats["inputs"] += 1
            rank = d if k == 10 else 1 + k % d
            p = np.zeros(d)
            p[:rank] = rng.uniform(0.45, 1.2, rank) if k % 4 else 1
            p /= p.sum()
            stats["singular inputs"] += int(rank < d)
            v = unitary(d)
            rho = (v * p) @ v.conj().T

            # The order-two action averages identity and a Hermitian reflection.
            h = unitary(d)
            signs = (-1.0) ** np.arange(d)
            z = (h * signs) @ h.conj().T
            sigma = (rho + z @ rho @ z) / 2
            q, _ = spectrum(sigma)
            stats["noncommuting pairs"] += int(np.linalg.norm(rho@sigma - sigma@rho) > 1e-8)
            stats["singular averages"] += int(q.min() == 0)
            null = spectral_function(sigma, lambda x: (x == 0).astype(float))
            check("kernel inclusion", rho @ null, 0)
            check("chain rule", relative_bits(rho, u),
                  relative_bits(sigma, u) + relative_bits(rho, sigma))
            check("total integral", area(p), relative_bits(rho, u), 1e-8)
            check("symmetry integral", area(q), relative_bits(sigma, u), 1e-8)
            check("order integral", area(p) - area(q), relative_bits(rho, sigma), 1e-8)
            basis, mask = hermitian_basis(h, signs)
            for t in (0.025, 0.5, 0.92):
                raw = random_matrix(d)
                y = (raw + raw.conj().T) / 2
                best = optimize(rho, u, t, basis)
                template = optimize(rho, u, t, basis[mask])
                check("optimal score", best, spectral_function(rho, lambda x: score(x, t)))
                check("invariant score", template, spectral_function(sigma, lambda x: score(x, t)))
                check("commutant", template @ z, z @ template)
                m = t*rho + (1-t)*u
                direct = trial(rho, u, y, t)
                expanded = np.trace(2*np.sqrt(t*(1-t))*(rho-u)@y - m@y@y).real
                check("loss expansion", direct, expanded)
                check("full optimum", trial(rho, u, best, t), gain(p, t))
                gap = np.trace(m @ (y-best) @ (y-best)).real
                check("score gap", gain(p, t) - direct, gap)
                restricted = trial(rho, u, template, t)
                check("restricted optimum", restricted, gain(q, t))
                residual = trial(rho, u, template + (best-template), t) - restricted
                check("extra gain", residual, gain(p, t) - gain(q, t))

                # A random mixed-unitary channel and its doubly stochastic matrix.
                r = unitary(d)
                out = 0.37*rho + 0.63*r@rho@r.conj().T
                s, w = spectrum(out)
                transition = (0.37 * abs(w.conj().T @ v)**2
                              + 0.63 * abs(w.conj().T @ r @ v)**2)
                check("image spectrum", transition @ p, s)
                mx, my = t*p + (1-t)*a, t*s[:, None] + (1-t)*a
                rem = t*(1-t)*a*a*(p-s[:, None])**2 / (mx * my**2)
                check("weighted tangent gap", gain(p, t) - gain(s, t), np.sum(transition * rem))
                if relative_bits(out, u) > relative_bits(rho, u) + 1e-10:
                    raise AssertionError("entropy deficit increased")

    if relative_bits(np.diag([0., 1.]), np.diag([1., 0.])) != np.inf:
        raise AssertionError("orthogonal supports require infinite relative entropy")
    if not all(stats.values()):
        raise AssertionError("a test category was empty")
    print("PASS", dict(stats))
    for label, worst in errors.items():
        print(f"  {label:24s}  max absolute error {worst:.3g}")


if __name__ == "__main__":
    main()
