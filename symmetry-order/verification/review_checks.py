"""Exact consistency checks for the review of the original questions.

This independent supplement recomputes the mixed Einstein tensors from
diagonal metrics and checks structural readings on homogeneous slices.
It does not assume or assign a global gravitational energy to cosmology.
Run with Python 3.10+ and SymPy as pinned in requirements.txt.
"""

from functools import lru_cache
from itertools import product

import sympy as sp

zero_count = 0
group_count = 0


def check(name, *residuals):
    """Fail on a nonzero or undetermined residual, even under python -O."""
    global group_count, zero_count
    count = 0
    for value in residuals:
        entries = list(value) if isinstance(value, sp.MatrixBase) else [value]
        for expr in entries:
            remainder = sp.factor(sp.trigsimp(sp.cancel(expr)))
            if remainder != 0:
                remainder = sp.simplify(sp.expand_trig(remainder))
            if remainder != 0:
                raise ArithmeticError(f"{name}, residual {count + 1}: {remainder}")
            count += 1
    if count == 0:
        raise ValueError("An empty set of residuals is not a test")
    zero_count += count
    group_count += 1
    print(f"  {group_count:02d}  {name}  [{count}]", flush=True)


def mixed_ricci(coordinates, diagonal):
    """Levi-Civita connection and mixed Ricci tensor in a diagonal chart."""
    n = len(coordinates)
    if len(diagonal) != n:
        raise ValueError("One diagonal entry per coordinate is required")
    indices = range(n)
    g = sp.diag(*diagonal)

    def partial(x, i):
        return sp.diff(x, coordinates[i])

    @lru_cache(None)
    def gamma(i, j, k):
        return sp.simplify(
            (partial(g[i, k], j) + partial(g[i, j], k) - partial(g[j, k], i))
            / (2 * g[i, i])
        )

    def component(i, j):
        value = sum(
            partial(gamma(k, i, j), k) - partial(gamma(k, i, k), j) for k in indices
        )
        value += sum(
            gamma(k, i, j) * gamma(j2, k, j2) - gamma(j2, i, k) * gamma(k, j, j2)
            for k, j2 in product(indices, repeat=2)
        )
        return sp.trigsimp(sp.expand_trig(value / g[i, i]))

    return sp.Matrix([[component(i, j) for j in indices] for i in indices])


def trace_reverse(ricci):
    return ricci - sp.trace(ricci) / 2 * sp.eye(ricci.rows)


def response(y):
    return y**2 / (1 + y**2)


def quantum():
    # Swap a pair of qubits and average the second factor over I and Z.
    p, u, v, e0, e1 = sp.symbols("p u v E0 E1", real=True)
    rho = sp.Matrix([[p, u + sp.I * v], [u - sp.I * v, 1 - p]])
    z = sp.diag(1, -1)
    twirl = (rho + z * rho * z) / 2
    swap = sp.Matrix([[1, 0, 0, 0], [0, 0, 1, 0], [0, 1, 0, 0], [0, 0, 0, 1]])
    purity = sp.trace(rho**2)
    keep = sp.trace(twirl**2)
    rest = sp.trace((rho - twirl) ** 2)
    check(
        "qubit purity, retained part and orthogonal remainder",
        sp.trace(swap * sp.kronecker_product(rho, rho)) - purity,
        sp.trace(swap * sp.kronecker_product(rho, twirl)) - keep,
        rest - 2 * (u * u + v * v),
        keep + rest - purity,
    )
    c = sp.symbols("c", positive=True)
    h = sp.diag(e0, e1)
    a, b = sp.diag(1, 0), sp.diag(0, 1)

    def total(projector):
        return sp.trace(projector**2 * (sp.eye(2) + c * projector**2).inv())

    check(
        "isospectral pure states with different energy readings",
        total(a) - total(b),
        total(a) - 1 / (1 + c),
        sp.trace(h * (a - b)) - (e0 - e1),
    )


def scale_change():
    a, s, y, v, g, m, r = sp.symbols("a s y v G M r", positive=True)
    check(
        "common dilation of lengths in three dimensions",
        (a * s) ** (-3) * response((a * s) ** 2 * y / a**2) * a**3 * v
        - s ** (-3) * response(s**2 * y) * v,
        a**3 * v * (y / a**2) ** sp.Rational(3, 2) - v * y ** sp.Rational(3, 2),
        a * r * (1 - (1 - 2 * g * m / r)) / (2 * g) - a * m,
    )


def product_universe():
    t, b, s = sp.symbols("t b s", positive=True)
    z, theta, phi = sp.symbols("z theta phi", real=True)
    space = (t**2, b**2, b**2 * sp.sin(theta) ** 2)
    r4 = mixed_ricci((t, z, theta, phi), (-1, *space))
    r3 = mixed_ricci((z, theta, phi), space)
    k = -trace_reverse(r3)
    check(
        "expanding circle times sphere, mixed Einstein and spatial curvature",
        trace_reverse(r4) - sp.diag(-1, -1, 0, 0) / b**2,
        k - sp.diag(1, 0, 0) / b**2,
    )
    a = sp.trace(k) / 3
    bb = sp.trace((k - a * sp.eye(3)) ** 2) / 3
    volume = 8 * sp.pi**2 * t * b**2
    p = sp.pi / (2 * sp.sqrt(2))
    j = p * volume * (a ** sp.Rational(3, 2) + bb ** sp.Rational(3, 4))
    d = volume / s**3 * (response(s**2 * a) + response(s**2 * sp.sqrt(bb)))
    check(
        "linear growth at every detector scale and after logarithmic integration",
        a - 1 / (3 * b**2),
        bb - 2 / (9 * b**4),
        d.subs(t, 2 * t) - 2 * d,
        j - 8 * sp.pi**2 * p * (1 + 2 ** sp.Rational(3, 4)) * t / (3 * sp.sqrt(3) * b),
        j.subs(t, 2 * t) - 2 * j,
    )


def round_universe():
    eta, chi, theta, phi = sp.symbols("eta chi theta phi", real=True)
    L, s, a, G = sp.symbols("L s a G", positive=True)
    radius = sp.Function("a")(eta)
    sphere = (1, sp.sin(chi) ** 2, sp.sin(chi) ** 2 * sp.sin(theta) ** 2)
    r3 = mixed_ricci((chi, theta, phi), tuple(a**2 * x for x in sphere))
    check(
        "round slice, all spatial curvature components",
        -trace_reverse(r3) - sp.eye(3) / a**2,
    )
    r4 = mixed_ricci(
        (eta, chi, theta, phi), tuple(radius**2 * x for x in (-1, *sphere))
    )
    einstein = trace_reverse(r4)
    matter = (
        (L * sp.sin(eta), 3 * L**2 / a**4, sp.Rational(1, 3), "radiation"),
        (L * (1 - sp.cos(eta)) / 2, 3 * L / a**3, sp.S.Zero, "dust"),
    )
    for solution, source, w, name in matter:
        tensor = einstein.subs(radius, solution).doit()
        expected = sp.diag(-1, w, w, w) * source.subs(a, solution)
        check(f"closed {name} model, mixed Einstein tensor", tensor - expected)
        volume = 2 * sp.pi**2 * a**3
        rho = source / (8 * sp.pi * G)
        energy = rho * volume
        areal = solution * sp.sin(chi)
        norm = (sp.diff(areal, chi) ** 2 - sp.diff(areal, eta) ** 2) / solution**2
        ms = areal * (1 - norm) / (2 * G)
        check(
            f"{name} matter work and enclosed Misner-Sharp mass",
            sp.diff(energy, a) + w * rho * sp.diff(volume, a),
            sp.diff(energy * a ** (3 * w), a),
            (ms - 4 * sp.pi * rho * (a * sp.sin(chi)) ** 3 / 3).subs(a, solution),
        )
    d = 2 * sp.pi**2 * a**3 / s**3 * response(s**2 / a**2)
    j = (
        sp.pi
        / (2 * sp.sqrt(2))
        * 2
        * sp.pi**2
        * a**3
        * (a ** (-2)) ** sp.Rational(3, 2)
    )
    check(
        "fixed detector and invariant logarithmic integral on a round slice",
        d.subs(a, s) - sp.pi**2,
        d.subs(a, 2 * s) - 16 * sp.pi**2 / 17,
        j - sp.pi**3 / sp.sqrt(2),
    )


def main():
    print(f"SymPy {sp.__version__}")
    quantum()
    scale_change()
    product_universe()
    round_universe()
    print(f"PASS: {group_count} groups, {zero_count} exact scalar residuals.")
    print("No global energy of a closed universe is assigned by these tests.")


if __name__ == "__main__":
    main()
