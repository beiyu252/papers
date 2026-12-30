"""Independent checks and example endpoints for Sections 11-13.

Run with Python and NumPy. All arrays are in double precision. The exact
existence and conservation statements are proved separately in Lean.
"""
from math import fsum, log, pi
import numpy as np

LN2 = log(2)
ATOL = 2e-11


def check(ok, message):
    if not ok:
        raise AssertionError(message)


def near(a, b, tol=ATOL):
    np.testing.assert_allclose(a, b, atol=tol, rtol=0)


def G(p):
    a = 1.0 / len(p)
    return fsum((x - a)**2 / (2 * (x + a)) for x in p)


def E(p):
    return fsum(x * log(len(p) * x) for x in p if x > 0) / LN2


def mix(p, r):
    return r * p + (1 - r) / len(p)


def readings(p, labels):
    return np.array([fsum(p)] + [f(mix(p, r)) for f, r in labels])


def jacobian(p, labels):
    # Differentiate the physical readings directly, keeping mass as row zero.
    a = 1.0 / len(p)
    rows = [np.ones_like(p)]
    for f, r in labels:
        x = mix(p, r)
        if f is E:
            rows.append(r * (1 + np.log(x / a)) / LN2)
        else:
            rows.append(r * (0.5 - 2 * (a / (a + x))**2))
    return np.vstack(rows)


def endpoint(p, labels, k):
    # A small prescribed change from sin(s) = 0 to 1 in (70).
    base = readings(p, labels)
    J = jacobian(p, labels)
    singular = np.linalg.svd(J, compute_uv=False)
    eps = 0.05 * p.min() * singular[-1]
    check(eps > 100 * ATOL, "example too close to floating-point resolution")
    goal = base.copy()
    goal[k + 1] += eps
    q = p.copy()
    for _ in range(15):
        delta = goal - readings(q, labels)
        if np.max(np.abs(delta)) < 2e-15:
            break
        q += np.linalg.solve(jacobian(q, labels), delta)
        check(q.min() > 0, "left the open simplex")
    near(readings(q, labels), goal)
    check(np.max(np.abs(np.sort(p) - np.sort(q))) > ATOL, "isospectral")
    return q, eps


def chart():
    p = np.array([4., 2., 1.]) / 7
    labels = [(E, 1), (G, 1)]
    J = jacobian(p, labels)[1:]
    reduced = J[:, :2] - J[:, 2, None]
    b, c = [98 * (1/100 - 1/n) for n in (361, 169)]
    near(reduced, [[2, 1], [b, c]])
    check(np.linalg.det(reduced) > 0, "wrong Jacobian sign")
    for k, (f, _) in enumerate(labels):
        q, eps = endpoint(p, labels, k)
        near(f(q) - f(p), eps)
        other = labels[1-k][0]
        near(other(q), other(p))
        for d in (3, 4, 8, 17):
            for z in (p, q):
                zhat = np.r_[3*z/d, np.full(d-3, 1/d)]
                near(fsum(zhat), 1)
                for read in (G, E):
                    near(read(zhat), (3/d) * read(z))
        print(f"  {other.__name__} fixed, {f.__name__} changes by {eps:.9g}, q = {q}")
    print("PASS  (54)-(58)   local chart, both directions and uniform padding")


def exceptional():
    p = np.array([0.048, 0.163, 0.285, 0.504])
    R = (0.48, 0.93)
    for f, h in ((E, G), (G, E)):
        labels = [(f, r) for r in R] + [(h, 1)]
        q, eps = endpoint(p, labels, 2)
        near(h(q) - h(p), eps)
        for r in R:
            near(f(mix(p, r)), f(mix(q, r)))
        diffs = [abs(f(mix(p, r)) - f(mix(q, r))) for r in (0.31, 0.72, 1.)]
        check(min(diffs) > 5 * ATOL, "unresolved off-list reading")
        print(f"  {f.__name__} fixed at {R}, {h.__name__}(1) changes by {eps:.9g}, q = {q}")
    # The reciprocal and log terms at the first two labels share a shift.
    labels = [(G, 0.8), (E, 0.4), (E, 0.87)]
    for k in range(3):
        endpoint(p, labels, k)
    print("PASS  (63)-(73)   prescribed fractions and coinciding shifts")


def orbit():
    A = np.diag([7., 9., 2.]) / 18
    B, C = np.zeros((3, 3)), np.zeros((3, 3))
    B[0, 1] = B[1, 0] = np.sqrt(35) / 18
    C[0, 2] = C[2, 0] = np.sqrt(14) / 18
    x = np.array([1., 1., 7.]) / 9
    y = np.array([0., 0.5, 0.5])
    check(E(x) > E(y), "wrong endpoint order")
    for s in np.linspace(0, 2*pi, 97):
        c, h = np.cos(s), np.sin(s)
        X = A + c*B + h*C
        LX = 18 * (X[0, 1].real * C / np.sqrt(35) - X[0, 2].real * B / np.sqrt(14))
        near(LX, c*C - h*B)
        p = np.linalg.eigvalsh(X)
        check(p.min() >= -ATOL, "invalid orbit")
        near(fsum(p), 1)
        near(G(p), 0.2)
        near(np.poly(-p), c*c*np.poly(-x) + h*h*np.poly(-y))
        for z in (0.11, 1/3, 0.88):
            near(np.linalg.det(X + z*np.eye(3)), np.prod(z + p))
        for r in (0.13, 0.57, 0.98):
            u = mix(p, r)
            near(np.prod(u), c*c*np.prod(mix(x, r)) + h*h*np.prod(mix(y, r)))
            derivative = np.dot(p - 1/3, np.log(u)) / LN2
            near(LN2 * (E(u) - r*derivative), log(3) + log(np.prod(u))/3)
        if 0.01 < c*c < 0.99:
            for r in (0.5, 1.0):
                check(E(mix(p, r)) < c*c*E(mix(x, r)) + h*h*E(mix(y, r)),
                      "expected strict inequality on the polynomial segment")
    print("PASS  (59)-(61), (74)-(76)   generator, spectrum and product at 97 times")


def balance():
    # Include zeros and multiplicities on the joint grid.
    rng = np.random.default_rng(38271)
    for d in range(2, 10):
        for _ in range(20):
            a, b = rng.integers(0, 11, (2, d))
            a[-1] += 1
            b[-1] += 1
            p, q = a / a.sum(), b / b.sum()
            grid = np.unique(np.r_[0., p, q, 1.])
            def gaps(z):
                return np.maximum(z[:, None] - grid[1:-1], 0).sum(axis=0)
            D = gaps(p) - gaps(q)
            for f in (G, E):
                v = ((grid - 1/d)**2 / (2 * (grid + 1/d)) if f is G
                     else np.array([x * log(x) if x else 0 for x in grid]))
                w = np.diff(np.diff(v)/np.diff(grid))
                check(np.all(w > 0), "nonpositive weight")
                near(w @ D, (f(p) - f(q)) * (1 if f is G else LN2))
            r = rng.uniform(0.2, 1.)
            t = r * grid[1:-1] + (1-r) / d
            left = np.maximum(mix(p, r)[:, None] - t, 0).sum(axis=0)
            right = np.maximum(mix(q, r)[:, None] - t, 0).sum(axis=0)
            near(left - right, r*D)
    print("PASS  (40)-(44), (50)   160 grid tests including repeated and zero levels")


if __name__ == "__main__":
    np.set_printoptions(precision=13)
    balance()
    chart()
    exceptional()
    orbit()
