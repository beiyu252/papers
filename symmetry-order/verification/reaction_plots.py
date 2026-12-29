"""Rebuild Figures 38–46 of Appendix G from the model equations.

The curves in Figures 39 and 40 use fixed-step RK4 on the nine-component
torus system. The reference table in REACTION.txt uses arbitrary precision
Taylor integration in two representations, independent of this renderer.
"""

from math import cos, exp, log10, pi, prod, sin, sqrt

from prediction_plots import Graph, ROOT, NAVY, TEAL, RUST
from rate_plots import curve, panel
from intrinsic_plots import ticks, powers


def chart(g, side, title, low, high, xs, ys, label):
    return panel(
        g,
        56 + 348 * side,
        245,
        low,
        high,
        xs,
        ys,
        title,
        label,
        top=48,
        bottom=207,
        label_x=325 + 348 * side,
    )


def level(g, X, Y, low, high, h, ink=NAVY):
    g.path([(X(low), Y(h)), (X(high), Y(h))], ink, 2, "2 4")


def balances():
    g = Graph(
        243,
        "Separation of the stress term",
        "The gain changes with the stress mean. The two-coupling intercept "
        "keeps the calibrated reading constant.",
    )
    xs = ticks(-3, -2, -1, 0, 1, 2, 3)
    A, B = chart(
        g, 0, "S / I      a = −1", 0, 0.82, xs, ticks(0, 0.2, 0.4, 0.6, 0.8), "p"
    )
    curve(g, A, B, lambda x: 1 / (1.2 + x * x + 0.25), -3, 3, TEAL)
    curve(g, A, B, lambda x: 1 / (1.2 + 4 * (x * x + 0.25)), -3, 3, RUST, "6 4")
    g.label(A(-1.6), B(0.47), "ℓ = 1", TEAL, 16, heavy=True)
    g.label(A(0), B(0.18), "ℓ = 2", RUST, 16, heavy=True)
    A, B = chart(g, 1, "8πG × density", 0, 3, xs, ticks(0, 1, 2, 3), "p")
    curve(g, A, B, lambda x: sqrt(4.45 + x * x) - 1, -3, 3, RUST, "6 4")
    curve(g, A, B, lambda _: sqrt(4.2) - 1, -3, 3, TEAL)
    g.label(A(0), B(2.24), "Single coupling", RUST, 15, heavy=True)
    g.label(A(0), B(0.48), "Two couplings", TEAL, 15, heavy=True)
    return g.finish()


def rhs(state):
    y, h = state[:3], state[3:6]
    x, w, z = state[6:]
    return (
        *(-v * r for v, r in zip(h, y)),
        *(prod(y) * r * (1 + q) - sum(h) * v for v, r, q in zip(h, y, (x, w, 0))),
        2 * y[1] * z,
        -2 * y[0] * z,
        2 * (y[0] * w - y[1] * x),
    )


def trajectory(d, z, step, samples):
    state = (1.0, 1.0, 1.0, 0.0, 1.0, 3.0, d, -d, z)
    for j in range(samples + 1):
        yield step * j, state
        if j == samples:
            break

        def shift(v, a):
            return tuple(x + a * y for x, y in zip(state, v))

        a = rhs(state)
        b = rhs(shift(a, step / 2))
        c = rhs(shift(b, step / 2))
        e = rhs(shift(c, step))
        state = tuple(
            x + step * (q + 2 * r + 2 * s + t) / 6
            for x, q, r, s, t in zip(state, a, b, c, e)
        )


def energy(state):
    h = state[3:6]
    B = [h[j] * h[(j + 1) % 3] for j in range(3)]
    q = sum(B)
    v = 1.2 * sum((x - q / 3) ** 2 for x in B)
    return sqrt(q * q + v) / prod(state[:3])


def twins():
    g = Graph(
        243,
        "Two responses hidden from the initial acceleration",
        "Solid and dashed curves start with opposite vertical spins. "
        "Their normalized first pressures have different slopes.",
    )
    xs = ticks(0, 0.04, 0.08, 0.12, 0.16)
    A, B = chart(g, 0, "q₁", 0.64, 1.36, xs, ticks(0.7, 0.85, 1, 1.15, 1.3), "t")
    C, D = chart(g, 1, "h₁", 0, 0.13, xs, ticks(0, 0.04, 0.08, 0.12), "t")
    for z, ink, dash in [(1, TEAL, ""), (-1, RUST, "6 4")]:
        path = list(trajectory(0.0, z, 0.00025, 640))[::4]
        g.path([(A(t), B(1 + s[6])) for t, s in path], ink, 3, dash)
        g.path([(C(t), D(s[3])) for t, s in path], ink, 3, dash)
    g.label(A(0.052), B(1.23), "+Z", TEAL, 17, heavy=True)
    g.label(A(0.052), B(0.72), "−Z", RUST, 17, heavy=True)
    return g.finish()


def events():
    g = Graph(
        243,
        "Two ensembles and one density operator",
        "The event statistic has disjoint values. On the right, changing "
        "the bias can suppress the linear effect on the energy slope.",
    )
    A, B = chart(
        g,
        0,
        "Statistic     κ = 0",
        -0.15,
        3.2,
        ticks(0, 1, 2, 3, 4),
        ticks(0, 1, 2, 3),
        "10³t",
    )
    level(g, A, B, 0, 4, 1)
    for d, z, ink in [(0, 1, TEAL), (1 / sqrt(2), 0, RUST)]:
        for sign, dash in [(1, ""), (-1, "5 4")]:
            points = [(A(0), B(5 * d * d))]
            for t, st in list(trajectory(sign * d, sign * z, 0.000005, 800))[5::5]:
                q = ((energy(st) - 9 / sqrt(5)) / t + 4 * sqrt(5)) ** 2
                points.append((A(t * 1000), B(q)))
                if abs(t - 0.001) < 1e-10:
                    g.dot(A(1), B(q), ink, 4.6)
            g.path(points, ink, 2.6, dash)
    g.label(A(2.48), B(0.36), "± Z", TEAL, 15, heavy=True)
    g.label(A(1.44), B(1.70), "± (X−Y) / √2", RUST, 15, heavy=True)
    A, B = chart(
        g,
        1,
        "Slope coefficient",
        -2.5,
        0.62,
        ticks(0, 4, 9, 14, 20),
        ticks(-2, -1, 0, 0.5),
        "κ",
    )
    curve(g, A, B, lambda k: (k - 9) / sqrt((k + 3) ** 2 + 36 / 5), 0, 20, NAVY)
    g.dot(A(9), B(0), RUST)
    g.label(A(12.5), B(-0.68), "κ = 9", RUST, 16, heavy=True)
    return g.finish()


def delayed():
    g = Graph(
        243,
        "A common past with an active source",
        "The two solutions start to move at times zero and one. "
        "All left derivatives coincide at time zero.",
    )
    xs = ticks(-1, 0, 1, 2, 3)
    A, B = chart(
        g, 0, "Scalar field   φ", -0.04, 0.8, xs, ticks(0, 0.2, 0.4, 0.6, 0.8), "t"
    )
    C, D = chart(g, 1, "3h² − 108", -0.22, 4.6, xs, ticks(0, 1, 2, 3, 4), "t")
    for b, ink, dash in [(0, TEAL, ""), (1, RUST, "6 4")]:

        def phi(t):
            return 0 if t <= b else exp(-1 / (t - b))

        def gap(t):
            if t <= b:
                return 0
            v = 1 / (t - b)
            h = -6 - phi(t) ** 2 * (2 * v * v + 2 * v + 1) / 8
            return 3 * h * h - 108

        for F, G, fn in [(A, B, phi), (C, D, gap)]:
            curve(g, F, G, fn, -1, 3, ink, dash, n=320)
            g.dot(F(b), G(0), ink, 4.6)
    g.label(A(0.3), B(0.48), "b = 0", TEAL, 16, heavy=True)
    g.label(A(2.32), B(0.23), "b = 1", RUST, 16, heavy=True)
    g.dot(C(1), D(3 * (-6 - 5 * exp(-2) / 8) ** 2 - 108), TEAL)
    g.label(C(0.28), D(3.9), "b = 0", TEAL, 16, heavy=True)
    g.label(C(2.31), D(2.2), "b = 1", RUST, 16, heavy=True)
    return g.finish()


def sphere():
    g = Graph(
        243,
        "Internal and cross-geometry comparisons",
        "The static and expanding spherical models have different energy slopes. "
        "Pairing the two different geometries gives a varying qubit-only score.",
    )
    xs = ticks(0, 0.25, 0.5, 0.75, 1)
    A, B = chart(g, 0, "E / (2π²)     A = 1", 2.8, 5.85, xs, ticks(3, 4, 5), "t")
    curve(g, A, B, lambda t: 3.75 * (1 + t / 2), 0, 1, RUST, "6 4")
    curve(g, A, B, lambda _: 3, 0, 1, TEAL)
    g.label(A(0.32), B(5.14), "v = ½", RUST, 16, heavy=True)
    g.label(A(0.65), B(3.32), "v = 0", TEAL, 16, heavy=True)
    A, B = chart(g, 1, "Information", 0, 0.55, xs, ticks(0, 0.25, 0.5), "t / t*")
    curve(g, A, B, lambda _: 0.5, 0, 1, TEAL)
    curve(g, A, B, lambda _: 7 / 32, 0, 1, RUST, "6 4")
    curve(g, A, B, lambda x: (1 - sqrt(7) / 4 * cos(pi * x * x)) / 4, 0, 1, NAVY)
    g.label(A(0.34), B(0.385), "Across metrics", NAVY, 15, heavy=True)
    g.label(A(0.83), B(0.115), "7/32", RUST, 15, heavy=True)
    return g.finish()


def pulse():
    g = Graph(
        243,
        "Rigid geometry with a locally changing curvature scalar",
        "At chi = pi/3 the two gains move in opposite directions. "
        "The measured extended total here is finite and constant.",
    )
    xs = [(0, "0"), (0.5, "π/2"), (1, "π"), (1.5, "3π/2"), (2, "2π")]

    def h(q):
        return 2 / (1 + sin(pi * q) / 4)

    def S(q):
        return 0.5 / (1 + 9 + 9 / 4 + h(q) ** 2)

    A, B = chart(g, 0, "Scalar curvature", 3.7, 7.5, xs, ticks(4, 5, 6, 7), "t")
    curve(g, A, B, lambda q: 12 - 3 * h(q), 0, 2, NAVY)
    for x in [0, 0.5, 1, 1.5, 2]:
        g.dot(A(x), B(12 - 3 * h(x)), NAVY, 4.5)
    A, B = chart(g, 1, "Change × 1000", -5.8, 5.8, xs, ticks(-5, 0, 5), "t")
    level(g, A, B, 0, 2, 0)
    curve(g, A, B, lambda q: 1000 * (S(q) - S(0)), 0, 2, TEAL)
    curve(g, A, B, lambda q: 1000 * (S(0) - S(q)), 0, 2, RUST, "6 4")
    g.label(A(0.49), B(4), "ΔS", TEAL, 16, heavy=True)
    g.label(A(0.49), B(-4.25), "ΔO", RUST, 16, heavy=True)
    return g.finish()


def quantum():
    g = Graph(
        243,
        "Correlation and a finite sampling limit",
        "The sign of the coupling probes a correlation missed by the marginals. "
        "The noise floor on the right is for a separate, diagonal qubit experiment.",
    )
    A, B = chart(
        g,
        0,
        "Symmetry gain   S",
        0,
        0.55,
        ticks(-2, -1, 0, 1, 2),
        ticks(0, 0.25, 0.5),
        "ℓ",
    )
    curve(g, A, B, lambda x: 0.5 / (1 + (1 + x) ** 2), -2, 2, TEAL)
    curve(g, A, B, lambda x: 0.5 / (2 + x * x), -2, 2, RUST, "6 4")
    for q in [-1, 1]:
        g.dot(A(q), B(0.5 / (1 + (1 + q) ** 2)), TEAL)
    g.label(A(0.82), B(0.39), "Joint", TEAL, 16, heavy=True)
    g.label(A(-1.3), B(0.045), "Product", RUST, 15, heavy=True)
    A, B = chart(
        g,
        1,
        "Minimum variance",
        -0.025,
        1.05,
        ticks(-1, -0.5, 0, 0.5, 1),
        ticks(0, 0.25, 0.5, 0.75, 1),
        "z",
    )
    for n, ink, dash in [(1, NAVY, ""), (2, TEAL, "6 4"), (8, RUST, "2 4")]:
        curve(g, A, B, lambda x: (1 - x * x) / n, -1, 1, ink, dash)
    g.label(A(0.62), B(0.87), "N = 1", NAVY, 15, heavy=True)
    g.label(A(0), B(0.63), "2", TEAL, 16, heavy=True)
    g.label(A(0), B(0.23), "8", RUST, 16, heavy=True)
    return g.finish()


def tails():
    g = Graph(
        243,
        "Two noncompact cosmologies at t = 0",
        "Both source loads fall like x to the power minus eight. Only one "
        "becomes unbounded after multiplying by the sixth power of the radius.",
    )
    xs = powers(0, 1, 2, 3)
    A, B = chart(g, 0, "D", -25, 1, xs, powers(-24, -18, -12, -6, 0), "x")
    C, E = chart(g, 1, "R⁶ D", -1.5, 20, xs, powers(0, 5, 10, 15, 20), "x")
    for thin, ink, dash in [(False, RUST, "6 4"), (True, TEAL, "")]:
        raw, weighted = [], []
        for y in [j / 120 for j in range(361)]:
            x = 10**y
            w = 1 + x * x
            rad = (x / sqrt(w) if thin else x) * w ** (2 / 3)
            d = 1 / (1 + 4 * x * x / (3 if thin else 3 * w))
            b = 8 / (9 * w * w)
            fee = b * b * ((81 / 4) * d * d + (9 / 5) * (1 - d) ** 2)
            raw.append((A(y), B(log10(fee))))
            weighted.append((C(y), E(log10(rad**6 * fee))))
        g.path(raw, ink, 2.7, dash)
        g.path(weighted, ink, 2.7, dash)
    g.label(A(1.97), B(-5.5), "D ∝ x⁻⁸", NAVY, 16, heavy=True)
    g.label(C(0.77), E(12), "F = x", RUST, 16, heavy=True)
    g.label(C(1.96), E(3), "F = x / √(1+x²)", TEAL, 15, heavy=True)
    return g.finish()


def sector():
    g = Graph(
        243,
        "Activation of a second level curve",
        "Left, the ratio of energy per radius in sector one to sector zero. "
        "Right, a single scalar reading tolerates error strictly below half the "
        "level separation. The vertical scale in the second panel is logarithmic.",
    )
    A, B = chart(
        g,
        0,
        "(E₁/a) / (E₀/a)",
        0.92,
        1.009,
        ticks(0.8, 1, 1.2, 1.4, 1.6, 1.8, 2),
        ticks(0.92, 0.94, 0.96, 0.98, 1),
        "a",
    )
    level(g, A, B, 0.8, 2, 1, NAVY)
    curve(g, A, B, lambda a: 1 if a <= 1 else 1 - exp(-1 / (a - 1)) / 5, 0.8, 2, TEAL)
    g.label(A(1.17), B(0.966), "1 − b / 5", TEAL, 16, heavy=True)
    A, B = chart(
        g,
        1,
        "Δ / 2",
        -11,
        0,
        ticks(1.04, 1.08, 1.12, 1.16, 1.20, 1.24),
        powers(-10, -8, -6, -4, -2, 0),
        "a",
    )
    curve(g, A, B, lambda a: log10(pi**2 * a * exp(-1 / (a - 1)) / 5), 1.04, 1.24, RUST)
    level(g, A, B, 1.04, 1.24, -3)
    g.label(A(1.179), B(-4.6), "ε = 0.001", NAVY, 16, heavy=True)
    return g.finish()


def figures():
    return {
        ROOT / ("reaction-" + fn.__name__ + ".svg"): fn()
        for fn in (
            balances,
            twins,
            events,
            delayed,
            sphere,
            pulse,
            quantum,
            tails,
            sector,
        )
    }


if __name__ == "__main__":
    for path, content in figures().items():
        path.write_text(content, encoding="utf-8", newline="\n")
        print(path.name)
