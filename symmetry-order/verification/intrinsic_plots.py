"""Recreate Figures 32–37 from the formulas of Appendix F.

No network, imported data or plotting library. Figure 33 uses the five
matrix iterations archived in INTRINSIC.txt. Intrinsic checks evaluate
the solutions and mass integrals independently of the plotting formulas.
"""

from math import asin, cos, log10, pi, sin, sqrt
from pathlib import Path
import re

from prediction_plots import Graph, ROOT, NAVY, TEAL, RUST, GRAY, PALE
from rate_plots import curve, panel


def axis(g, side, title, low, high, xs, ys, label):
    return panel(
        g, 52 + 353 * side, 250, low, high, xs, ys, title, label, top=46, bottom=211
    )


def ticks(*xs):
    return [(x, f"{x:g}".replace("-", "−")) for x in xs]


def powers(*xs):
    superscript = str.maketrans("0123456789-", "⁰¹²³⁴⁵⁶⁷⁸⁹⁻")
    return [(x, "1" if x == 0 else "10" + str(x).translate(superscript)) for x in xs]


def errors():
    g = Graph(
        246,
        "Two errors in a curvature reading",
        "Left, loss of contrast with its strict minimum. Right, "
        "minimax radii at two biases, in log coordinates.",
    )
    X, Y = axis(
        g,
        0,
        "8πG × excess",
        1,
        3.5,
        ticks(0, 0.5, 1, 2, 3),
        ticks(1, 1.5, 2, 2.5, 3),
        "z",
    )
    curve(g, X, Y, lambda z: sqrt(4 * (1 + z * z) - 1) - z, 0, 3, TEAL)
    g.dot(X(0.5), Y(1.5), RUST, 5.4)
    g.label(X(0.59), Y(2.2), "½,  3/2", RUST, 16, heavy=True)
    g.path([(X(0.5), Y(1.64)), (X(0.5), Y(2.04))], RUST, 1.4)
    X, Y = axis(
        g,
        1,
        "Minimax radius",
        -5,
        0.5,
        powers(-5, -4, -3, -2, -1),
        powers(-5, -4, -3, -2, -1, 0),
        "ε",
    )
    for k, c in [(0, TEAL), (1, RUST)]:

        def log_error(x, b=k):
            a = 10**x
            return log10(pi**2 / 2 * (sqrt(b * b + a / (1 - a)) - b))

        curve(g, X, Y, log_error, -5, -1, c, "" if k == 0 else "7 4")
    g.label(X(-3.8), Y(-0.54), "κ = 0", TEAL, 16, heavy=True)
    g.label(X(-2.2), Y(-3.13), "κ = 1", RUST, 16, heavy=True)
    return g.finish()


def nested():
    g = Graph(
        246,
        "Iteration with two operator square roots",
        "Raw finite readings at five outer depths. Right, observed "
        "shortfall versus the proven error bound, logarithmic axes.",
    )
    archive = Path(__file__).with_name("INTRINSIC.txt").read_text(encoding="utf-8")
    reports = [
        (int(m), float(q))
        for m, q in re.findall(
            r"Outer steps (\d+), inner steps \d+\s+(-?[\d.]+)", archive
        )
    ]
    if [m for m, _ in reports] != [1, 4, 12, 32, 64]:
        raise ValueError("matrix iteration archive missing or malformed")
    target = 0.991405791589221
    X, Y = axis(
        g,
        0,
        "Finite reading",
        -0.67,
        1.22,
        ticks(0, 12, 32, 64),
        ticks(-0.5, 0, 0.5, 1),
        "m",
    )
    g.path([(X(0), Y(target)), (X(64), Y(target))], RUST, 2, "6 3")
    for m, q in reports:
        g.path([(X(m), Y(0)), (X(m), Y(q))], TEAL, 4)
        g.dot(X(m), Y(q), TEAL)
    g.label(X(49), Y(0.67), "limit", RUST, 15, heavy=True)
    g.path([(X(49), Y(0.74)), (X(49), Y(0.97))], RUST, 1.4)
    g.label(X(25), Y(-0.43), "−0.4913", TEAL, 15, heavy=True)
    g.path([(X(3), Y(-0.47)), (X(13), Y(-0.47))], TEAL, 1.4)
    X, Y = axis(
        g,
        1,
        "Distance to limit",
        -1.7,
        0.55,
        [(log10(m), m) for m, q in reports],
        powers(-1, 0),
        "m",
    )
    curve(g, X, Y, lambda z: log10(8 / (10**z + 2)), 0, log10(64), RUST, "6 3")
    for m, q in reports:
        g.dot(X(log10(m)), Y(log10(target - q)), TEAL, 5.4)
    g.label(X(1.29), Y(0.13), "8 / (m + 2)", RUST, 15, heavy=True)
    g.label(X(0.52), Y(-1.24), "error", TEAL, 16, heavy=True)
    return g.finish()


def star():
    g = Graph(
        246,
        "A static star and its vacuum exterior",
        "Proper mass exceeds the calibrated mass already inside. "
        "The two outer shell costs have different power laws.",
    )
    X, Y = axis(
        g,
        0,
        "Enclosed mass / M",
        0,
        1.3,
        ticks(0, 0.25, 0.5, 0.75, 1),
        ticks(0, 0.4, 0.8, 1.2),
        "r",
    )

    def proper(r):
        s = r / sqrt(2)
        return 3 * sqrt(2) * (asin(s) - s * sqrt(1 - s * s))

    curve(g, X, Y, proper, 0, 1, TEAL)
    curve(g, X, Y, lambda r: r**3, 0, 1, RUST, "7 4")
    g.label(X(0.38), Y(0.87), "proper", TEAL, 16, heavy=True)
    g.path([(X(0.51), Y(0.85)), (X(0.80), Y(proper(0.80)))], TEAL, 1.5)
    g.label(X(0.52), Y(0.22), "r³", RUST, 17, heavy=True)
    X, Y = axis(
        g,
        1,
        "Exterior cost per radius",
        -9,
        0,
        powers(0, 1, 2),
        powers(-9, -6, -3, 0),
        "r",
    )

    def log_cost(z, k):
        r = 10**z
        v = 36 / 5 * (0.25 / r**3) ** 2
        return log10(r * r * v / (2 * sqrt(1 - 0.5 / r) * (sqrt(k * k + v) + k)))

    curve(g, X, Y, lambda z: log_cost(z, 0), 0, 2, TEAL)
    curve(g, X, Y, lambda z: log_cost(z, 1), 0, 2, RUST, "7 4")
    g.label(X(1.55), Y(-0.79), "κ = 0", TEAL, 16, heavy=True)
    g.label(X(0.72), Y(-6.37), "κ = 1", RUST, 16, heavy=True)
    return g.finish()


def caps():
    g = Graph(
        246,
        "Competing calibrations on a round three-sphere",
        "Signed relative errors for the small-ball, minimax and hemisphere "
        "calibrations. The minimax error has opposite signs at the endpoints.",
    )
    angles = [
        (0, 0),
        (pi / 8, "π/8"),
        (pi / 4, "π/4"),
        (3 * pi / 8, "3π/8"),
        (pi / 2, "π/2"),
    ]
    X, Y = panel(
        g,
        69,
        415,
        -0.7,
        1.54,
        angles,
        ticks(-0.5, 0, 0.5, 1, 1.5),
        "Relative error",
        "α",
        top=41,
        bottom=209,
    )
    g.path([(X(0), Y(0)), (X(pi / 2), Y(0))], GRAY, 1.3)
    delta = (3 * pi - 4) / (3 * pi + 4)
    for s in (delta, -delta):
        g.path([(X(0), Y(s)), (X(pi / 2), Y(s))], TEAL, 1.3, "3 5")

    def basis(t):
        return (t - sin(t) * cos(t)) / (pi * sin(t) ** 3) if t else 2 / (3 * pi)

    for W, col, dash, title in [
        (3 * pi / 2, RUST, "7 3", "Small ball"),
        (2, NAVY, "3 4", "Hemisphere"),
        (12 * pi / (3 * pi + 4), TEAL, "", "Minimax"),
    ]:

        def error(t, w=W):
            return w * basis(t) - 1

        curve(g, X, Y, error, 0, pi / 2, col, dash)
        for t in [0, pi / 2]:
            g.dot(X(t), Y(error(t)), col)
        y = Y(error(pi / 2))
        g.label(502, y + 5, title, col, 16, "start", True)
    g.label(575, 193, "δ = 0.4041", TEAL, 17, heavy=True)
    return g.finish()


def probes():
    g = Graph(
        246,
        "What a vacuum probe can resolve",
        "Left, growing mass and fading tidal data. Right, constant-mass "
        "curves through a rectangle of independent reports for G = 1.",
    )
    X, Y = axis(
        g, 0, "M,  P,  |X P|", -7.5, 2, powers(0, 1, 2), powers(-6, -4, -2, 0, 2), "R"
    )
    curve(g, X, Y, lambda z: z - log10(4), 0, 2, TEAL)
    curve(g, X, Y, lambda z: -2 * z - log10(16), 0, 2, NAVY, "7 4")
    curve(g, X, Y, lambda z: log10(3 * sqrt(3) / 64) - 3 * z, 0, 2, RUST, "3 4")
    g.label(X(0.53), Y(0.9), "M", TEAL, 16, heavy=True)
    g.label(X(1.52), Y(-3.42), "P", NAVY, 16, heavy=True)
    g.label(X(0.98), Y(-5.8), "|X P|", RUST, 16, heavy=True)
    X, Y = axis(
        g,
        1,
        "Contours of M",
        0.08,
        0.12,
        ticks(0.25, 0.5, 0.75, 1),
        ticks(0.08, 0.09, 0.1, 0.11, 0.12),
        "D",
    )
    pts = [
        (X(x), Y(y))
        for x, y in [(0.25, 0.08), (0.25, 0.12), (1, 0.12), (1, 0.08), (0.25, 0.08)]
    ]
    g.path(pts, NAVY, 1.2, fill=PALE)
    for m in [0.06, 0.10, 0.16, 0.26, 0.36]:
        lo = max(0.25, (0.04 / m) ** (2 / 3))
        hi = min(1, (0.06 / m) ** (2 / 3))
        curve(g, X, Y, lambda d, mass=m: 2 * mass * d**1.5, lo, hi, TEAL, width=2.2)
    for x, y in [(0.25, 0.12), (1, 0.08)]:
        g.dot(X(x), Y(y), RUST, 5.4)
    g.label(X(0.285), Y(0.117), "0.48", RUST, 15, "start", True)
    g.label(X(0.976), Y(0.083), "0.04", RUST, 15, "end", True)
    return g.finish()


def dust():
    g = Graph(
        246,
        "Exchange of gains in an expanding dust solution",
        "At fixed vacuum label 1.1 the angular ruler grows and the radial "
        "spacing shrinks. Symmetry gains the fraction lost by order.",
    )
    xs = [(-1, "0.1"), (0, 1), (1, 10)]
    c = 1.1**2
    X, Y = axis(
        g, 0, "Rulers relative to t = 0.1", 0, 4.4, xs, ticks(0, 1, 2, 3, 4), "t"
    )

    def f(z):
        return (10**z + c) / (0.1 + c)

    curve(g, X, Y, lambda z: f(z) ** (2 / 3), -1, 1, TEAL)
    curve(g, X, Y, lambda z: f(z) ** (-1 / 3), -1, 1, RUST, "6 4")
    g.label(X(0.43), Y(2.93), "R / R₀", TEAL, 16, heavy=True)
    g.label(X(0.15), Y(0.23), "A / A₀", RUST, 16, heavy=True)
    X, Y = axis(
        g, 1, "Fraction of gain", -0.02, 1.02, xs, ticks(0, 0.25, 0.5, 0.75, 1), "t"
    )

    def sym(z):
        return 1 / (1 + 9 / 5 * (2 / (3 * (10**z + c))) ** 4)

    curve(g, X, Y, sym, -1, 1, TEAL)
    curve(g, X, Y, lambda z: 1 - sym(z), -1, 1, RUST, "6 4")
    g.label(X(0), Y(0.79), "S / i", TEAL, 17, heavy=True)
    g.label(X(0), Y(0.17), "O / i", RUST, 17, heavy=True)
    return g.finish()


def figures():
    return {
        ROOT / ("intrinsic-" + fn.__name__ + ".svg"): fn()
        for fn in (errors, nested, star, caps, probes, dust)
    }


if __name__ == "__main__":
    for path, content in figures().items():
        path.write_text(content, encoding="utf-8", newline="\n")
        print(path.name)
