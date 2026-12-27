"""Rebuild Figures 29–31 in Appendix E.

Angles are integrated by a midpoint sum for visualization only.
The limits and bounds in the text are analytic. kasner_checks.py uses
a separate high-precision angular rule and elliptic integrals.
"""

from math import cos, log10, pi, sin, sqrt

from prediction_plots import Graph, ROOT, NAVY, TEAL, RUST, GRAY
from rate_plots import curve, panel

ANGLE = tuple(cos((i + 0.5) * pi / (2 * 1024)) ** 2 for i in range(1024))


def powers(u):
    den = u * u + u + 1
    return (u + 1) / den, -u / den, u * (u + 1) / den


def factors(y):
    weights = [sqrt(1 + y * h) for h in ANGLE]
    F = sum(weights) / len(weights)
    J = sum(c / w for c, w in zip(ANGLE, weights)) / len(weights)
    return F * sqrt(F) - 1, sqrt(F) * y * J


def energy(u, t):
    p, q, r = powers(u)
    A, B = factors(t ** (2 * (r - p)))
    return pi**1.5 * (-q) * t ** (-(1 + 3 * r) / 2) * (p * A + (r - p) * B)


def mass(u, v):
    p, q, r = powers(u)
    A, B = factors(((1 - cos(v)) / 2) ** 2)
    return pi**1.5 * q * (p * (1 + A) + (r - p) * B) / 2


def axis(g, side, title, y0, y1, xs, ys, label=""):
    return panel(
        g,
        55 + 350 * side,
        234 if side and len(label) > 2 else 260,
        y0,
        y1,
        xs,
        ys,
        title,
        label,
        top=46,
        bottom=211,
    )


def graphs():
    g = Graph(
        246,
        "A periodic sweep of the spatial three-torus",
        "Left, sections of nine graph tori on the universal cover. Right, "
        "calibrated profiles at the unit geometry. Neither endpoint is a cap.",
    )
    angles = [
        (0, "0"),
        (pi / 2, "π/2"),
        (pi, "π"),
        (3 * pi / 2, "3π/2"),
        (2 * pi, "2π"),
    ]
    X, Y = axis(g, 0, "ζ = v + h(v) sin ξ", 0, 2 * pi, angles, angles[::2], "ξ")
    for j in range(9):
        v = j * pi / 4
        color = TEAL if j == 4 else NAVY if j in (0, 8) else GRAY
        curve(
            g,
            X,
            Y,
            lambda x, v=v: v + (1 - cos(v)) / 2 * sin(x),
            0,
            2 * pi,
            color,
            width=3.6 if j == 4 else 1.55,
        )
    X, Y = axis(
        g,
        1,
        "m(v)     t = G = 1",
        -0.66,
        0,
        angles,
        [(-0.6, "−0.6"), (-0.4, "−0.4"), (-0.2, "−0.2"), (0, "0")],
        "v",
    )
    for u, col, dash in [(2, TEAL, ""), (10, RUST, "7 4")]:
        curve(g, X, Y, lambda v, u=u: mass(u, v), 0, 2 * pi, col, dash, width=3.7)
        for v in [0, pi, 2 * pi]:
            g.dot(X(v), Y(mass(u, v)), col, 5.3)
    g.label(X(pi), Y(-0.345), "u = 2", TEAL, 16, heavy=True)
    g.label(X(pi), Y(-0.068), "u = 10", RUST, 16, heavy=True)
    return g.finish()


def time():
    g = Graph(
        246,
        "Kasner scales and changing total on a compact slice",
        "Base-ten axes. The contracting direction is η. The three totals "
        "strictly decrease. Their ordering across histories need not persist.",
    )
    xs = [(j, str(j).replace("-", "−")) for j in (-2, -1, 0, 1, 2)]
    X, Y = axis(
        g,
        0,
        "log₁₀ (a, b, c)     u = 2",
        -1.85,
        1.85,
        xs,
        [(-1.5, "−1.5"), (0, "0"), (1.5, "1.5")],
        "log₁₀ t",
    )
    for e, txt, col, dash in zip(
        powers(2), "abc", (NAVY, RUST, TEAL), ("6 4", "2 4", "")
    ):
        g.path([(X(-2), Y(-2 * e)), (X(2), Y(2 * e))], col, 3.5, dash)
        g.label(X(2) + 12, Y(2 * e) + 5, txt, col, 17, heavy=True)
    X, Y = axis(
        g,
        1,
        "log₁₀ E     G = 1",
        -3.9,
        2,
        xs,
        [(j, str(j).replace("-", "−")) for j in (-3, -2, -1, 0, 1, 2)],
        "log₁₀ t",
    )
    for u, col, dash in ((2, TEAL, ""), (10, NAVY, "6 4"), (1000, RUST, "2 4")):
        curve(
            g, X, Y, lambda x, u=u: log10(energy(u, 10**x)), -2, 2, col, dash, width=3.4
        )
        g.dot(X(0), Y(log10(energy(u, 1))), col, 5.4)
    g.label(X(-0.6), Y(1.1), "u = 2", TEAL, 15, heavy=True)
    g.label(X(-1.5), Y(-1.13), "10", NAVY, 15, heavy=True)
    g.label(X(-1.4), Y(-3.35), "1000", RUST, 15, heavy=True)
    return g.finish()


def precision():
    g = Graph(
        246,
        "Uniform indistinguishability at finite precision",
        "The mass ratio grows while the reference-normalized nonlinear gain "
        "approaches a common value. The dashed bounds hold analytically.",
    )
    xs = [(j, str(j)) for j in range(4)]
    # Only u > 1 is in the open sector. The initial point is drawn by continuity.
    X, Y = axis(
        g,
        0,
        "log₁₀ [E(2) / E(u)]    t = 1",
        -1.12,
        2.6,
        xs,
        [(-1, "−1"), (0, "0"), (1, "1"), (2, "2")],
        "log₁₀ u",
    )
    E2 = energy(2, 1)
    curve(g, X, Y, lambda x: log10(E2 / energy(10**x, 1)), 0, 3, TEAL, width=3.5)
    curve(g, X, Y, lambda x: log10(6 * 10**x / 49), 0, 3, NAVY, "6 4", width=2.5)
    g.label(X(0.83), Y(0.89), "E(2) / E(u)", TEAL, 15, heavy=True)
    g.label(X(1.8), Y(0.2), "6u / 49", NAVY, 15, heavy=True)
    g.dot(X(3), Y(log10(E2 / energy(1000, 1))), TEAL, 5.8)
    X, Y = axis(
        g,
        1,
        "log₁₀ (ΔS/i)   λ = L = t = 1",
        -7,
        1,
        xs,
        [(-6, "−6"), (-4, "−4"), (-2, "−2"), (0, "0")],
        "log₁₀ u",
    )

    def delta(x):
        p, q, r = powers(10**x)
        loss = -4 * p * q * r / 3
        return log10(loss / ((9 / 5) * (9 / 5 - loss)))

    curve(g, X, Y, delta, 0, 3, RUST, width=3.5)
    curve(g, X, Y, lambda x: log10(8 / 3) - 2 * x, 0, 3, NAVY, "6 4", width=2.5)
    g.label(X(2.15), Y(-2.25), "8 / (3u²)", NAVY, 15, heavy=True)
    g.label(X(0.55), Y(-3.65), "ΔS/i", RUST, 17, heavy=True)
    return g.finish()


def figures():
    return {
        ROOT / ("kasner-" + fn.__name__ + ".svg"): fn()
        for fn in (graphs, time, precision)
    }


if __name__ == "__main__":
    for path, content in figures().items():
        path.write_text(content, encoding="utf-8", newline="\n")
        print(path.name)
