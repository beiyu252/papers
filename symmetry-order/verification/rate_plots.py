"""Recreate Figures 9–15. No fonts, data or services are downloaded.

Figure 12 uses a deterministic midpoint quadrature of (114) for display.
The frequency bound (115) is analytic and independent of this sampling.
"""

from math import cos, pi, sin, sqrt

from prediction_plots import Graph, ROOT, NAVY, TEAL, RUST, GRAY, GRID


def scale(a, b, c, d):
    return lambda z: c + (z - a) * (d - c) / (b - a)


def panel(
    g, x, w, low, high, xticks, yticks, ylabel, xlabel, top=44, bottom=197, label_x=None
):
    x0, x1 = xticks[0][0], xticks[-1][0]
    X, Y = scale(x0, x1, x, x + w), scale(low, high, bottom, top)
    g.label(x, 22, ylabel, NAVY, 17, "start", True)
    for v, name in yticks:
        g.path([(x, Y(v)), (x + w, Y(v))])
        g.label(x - 10, Y(v) + 5, name, GRAY, 14, "end")
    g.path([(x, top), (x, bottom), (x + w, bottom)], GRAY, 1.3)
    for v, name in xticks:
        g.path([(X(v), bottom), (X(v), bottom + 4)], GRAY)
        g.label(X(v), bottom + 20, name, GRAY, 14)
    g.label(
        label_x if label_x is not None else x + w + 18,
        bottom + 20,
        xlabel,
        NAVY,
        16,
        "start",
        True,
    )
    return X, Y


def curve(g, X, Y, f, low, high, color, dash="", n=180, width=3):
    xs = [low + (high - low) * i / n for i in range(n + 1)]
    g.path([(X(x), Y(f(x))) for x in xs], color, width, dash)


def key(g, x, text, color, dash="", y=16):
    g.path([(x, y), (x + 22, y)], color, 2.8, dash)
    g.label(x + 29, y + 5, text, color, 15, "start", True)


fractions = [(0, 0), (0.5, "½"), (1, 1)]


def rates():
    g = Graph(
        233,
        "Turning the detector",
        "Signed-rate test of equations (56)–(58). "
        "The second gain distinguishes the two signs. The open point is a limit.",
    )
    X, Y = panel(
        g, 40, 300, 0, 1, [(i, i) for i in range(-2, 3)], fractions, "S / I, D / I", "x"
    )
    key(g, 178, "S", NAVY)
    key(g, 249, "D", TEAL, "7 5")
    for fn, c, d in [
        (lambda x: 1 / (1 + x * x), NAVY, ""),
        (lambda x: 0.5 + x / (1 + x * x), TEAL, "7 5"),
    ]:
        curve(g, X, Y, fn, -2, 2, c, d)
        for a in (-1, 0, 1):
            g.dot(X(a), Y(fn(a)), c, 4.3)
    cx, cy, r = 547, 121, 78
    g.path([(cx - r - 16, cy), (cx + r + 16, cy)], GRID, 1.3)
    g.path([(cx, cy - r - 8), (cx, cy + r + 12)], GRID, 1.3)
    for sg, c, d in [(1, TEAL, ""), (-1, RUST, "6 4")]:
        g.path(
            [
                (cx + r * cos(i * pi / 120), cy - sg * r * sin(i * pi / 120))
                for i in range(121)
            ],
            c,
            3,
            d,
        )
        g.dot(cx, cy - sg * r, c)
    g.dot(cx + r, cy, NAVY)
    g.dot(cx - r, cy, NAVY, 7)
    g.dot(cx - r, cy, "white", 3.5)
    g.label(cx, 19, "(2S / I − 1, 2D / I − 1)", NAVY, 16, heavy=True)
    g.label(cx + 15, cy - r + 4, "x = 1", TEAL, 15, "start", True)
    g.label(cx + 15, cy + r + 5, "x = −1", RUST, 15, "start", True)
    g.label(cx + r + 13, cy + 5, "x = 0", NAVY, 15, "start")
    g.label(cx - r - 12, cy + 6, "±∞", GRAY, 16, "end")
    return g.finish()


def gates():
    g = Graph(
        228,
        "A turning scale for three spectra",
        "The allowed part of each curve ends at S divided by I equal to one. "
        "Each curve uses c equal to four. The middle one has initial momentum m.",
    )
    X, Y = panel(
        g,
        53,
        471,
        0,
        1,
        [(i, i) for i in range(1, 5)],
        [(0, 0), (0.25, "¼"), (0.5, "½"), (0.75, "¾"), (1, 1)],
        "S / I",
        "a / a₀",
    )
    rows = [
        ("m = 0", lambda r: r * r / 4, 2, RUST, "5 4"),
        (
            "k = m a₀",
            lambda r: r / (4 * sqrt((1 + r**-2) / 2)),
            sqrt(4 + sqrt(24)),
            TEAL,
            "",
        ),
        ("k = 0", lambda r: r / 4, 4, NAVY, "11 5"),
    ]
    for i, (name, f, x, c, d) in enumerate(rows):
        g.path([(X(x), Y(0)), (X(x), Y(1))], GRID, 1.3, "4 4")
        curve(g, X, Y, f, 1, x, c, d)
        g.dot(X(x), Y(1), c, 5)
        g.label(X(x), 27, f"{x:.3f}".rstrip("0").rstrip("."), c, 15, heavy=True)
        key(g, 561, name, c, d, 71 + 39 * i)
    g.dot(X(1), Y(0.25), NAVY)
    return g.finish()


def shear():
    g = Graph(
        235,
        "Scalar expansion misses shear",
        "The normalized local scale perturbations at t and t+pi coincide. "
        "The two mass profiles after subtracting the static term separate.",
    )
    ang = [(0, 0), (0.5, "π/2"), (1, "π")]
    X, Y = panel(
        g, 44, 248, -1, 1, ang, [(-1, "−1"), (0, 0), (1, 1)], "(a − 1) / ε", "t"
    )
    curve(g, X, Y, lambda t: sin(2 * pi * t), 0, 1, TEAL, width=5)
    curve(g, X, Y, lambda t: sin(2 * pi * t + 2 * pi), 0, 1, NAVY, "7 6", width=2.3)
    key(g, 160, "t", TEAL)
    key(g, 214, "t + π", NAVY, "7 6")
    X, Y = panel(
        g,
        407,
        271,
        0,
        9,
        ang,
        [(0, 0), (1, 1), (5, 5), (9, 9)],
        "(2Gm − sin³χ) / ε²",
        "χ",
    )
    for n, sg, c, d in [("0", 1, RUST, ""), ("π", -1, NAVY, "6 4")]:
        curve(
            g,
            X,
            Y,
            lambda x: sin(pi * x) ** 3 * (2 + sg * sin(pi * x) ** 2) ** 2,
            0,
            1,
            c,
            d,
        )
        g.dot(X(0.5), Y((2 + sg) ** 2), c)
        key(g, 565 if sg == 1 else 624, "t = " + n, c, d)
    return g.finish()


def ratio(r, inputs):
    total = 0.0
    for u2, h, k in inputs:
        s = sin(r + sin(r) * h)
        total += s * sqrt(s * s + u2 * (sin(r) * k) ** 2)
    return total / len(inputs)


def nodes(w, n=4096):
    us = [-1 + (2 * i + 1) / n for i in range(n)]
    return [(1 - u * u, sin(w * u) / 2, w * cos(w * u) / 2) for u in us]


def sweeps():
    g = Graph(
        234,
        "Two foliations of the same round three-sphere",
        "A central window of the middle leaf and the normalized areas, evaluated "
        "with 4096 nodes for each of 161 leaves at frequency 64.",
    )
    X, Y = panel(
        g,
        53,
        253,
        -0.5,
        0.5,
        [(-pi / 16, "−π/16"), (0, 0), (pi / 16, "π/16")],
        [(-0.5, "−½"), (0, 0), (0.5, "½")],
        "χ(π/2, u) − π/2",
        "u",
        label_x=338,
    )
    curve(g, X, Y, lambda u: 0, -pi / 16, pi / 16, NAVY, "7 5")
    curve(g, X, Y, lambda u: sin(64 * u) / 2, -pi / 16, pi / 16, TEAL, n=320)
    X, Y = panel(
        g,
        408,
        263,
        0,
        16,
        [(0, 0), (pi / 2, "π/2"), (pi, "π")],
        [(0, 0), (4, 4), (8, 8), (12, 12), (16, 16)],
        "Bω(r)",
        "r",
    )
    terms = nodes(64)
    curve(g, X, Y, lambda r: ratio(r, terms), 0, pi, TEAL, n=160)
    curve(g, X, Y, lambda r: sin(r) ** 2, 0, pi, NAVY, "7 5")
    for x, omega, c, d in [(480, 64, TEAL, ""), (595, 0, NAVY, "7 5")]:
        key(g, x, "ω = " + str(omega), c, d)
    return g.finish()


def spin():
    g = Graph(
        231,
        "Noncommuting rate on a qubit",
        "Left shows the even reading and right the residual. The graph uses the "
        "same score while the external control uses an independent sample.",
    )
    for i, x in enumerate([42, 408]):
        X, Y = panel(
            g,
            x,
            257,
            0,
            0.5,
            [(j, j) for j in range(4)],
            [(0, 0), (0.25, "¼"), (0.5, "½")],
            ("S", "O")[i],
            "λ",
        )
        for graph in [True, False]:
            c, d = (NAVY, "7 5") if graph else (RUST, "")
            f = (
                (lambda scale: 0.5)
                if graph
                else (lambda scale: 0.5 / (1 + scale * scale))
            )

            def val(scale):
                return 0.5 - f(scale) if i else f(scale)

            curve(g, X, Y, val, 0, 3, c, d)
            g.dot(X(1), Y(val(1)), c, 5)
        key(g, x + 42, "XZ + ZX", NAVY, "7 5")
        key(g, x + 170, "X²", RUST)
    return g.finish()


def profiles():
    """Plot normalized mass and variation for the example following (147)."""
    g = Graph(
        213,
        "Interpolate the profiles before taking variation",
        "Three ordered observations. At squared speed one half, variation is 2.5. "
        "Interpolating endpoint variations would give 3.5.",
    )
    A = (0, -1, 2)
    B = (0, 2, 1)

    def sample(q):
        return [a + q * b for a, b in zip(A, B)]

    def variation(q):
        y = sample(q)
        return sum(abs(j - i) for i, j in zip(y, y[1:]))

    X, Y = panel(
        g,
        48,
        230,
        -1.25,
        3.25,
        [(0, 0), (1, 1), (2, 2)],
        [(-1, "−1"), (0, 0), (1, 1), (2, 2), (3, 3)],
        "m / a",
        "j",
        top=46,
        bottom=175,
    )
    for q, col, dash, label, xx in [
        (0, NAVY, "", "0", 104),
        (0.5, RUST, "", "½", 165),
        (1, TEAL, "6 5", "1", 221),
    ]:
        key(g, xx, label, col, dash)
        y = sample(q)
        g.path([(X(i), Y(a)) for i, a in enumerate(y)], col, 2.7, dash)
        for j, a in enumerate(y):
            g.dot(X(j), Y(a), col, 4.8)
    X, Y = panel(
        g,
        390,
        264,
        2.25,
        4.25,
        fractions,
        [(2.5, "2.5"), (3, "3"), (3.5, "3.5"), (4, "4")],
        "E / a",
        "q",
        top=46,
        bottom=175,
    )
    key(g, 469, "Var", RUST)
    key(g, 555, "4 − q", NAVY, "6 5")
    curve(g, X, Y, variation, 0, 1, RUST)
    curve(g, X, Y, lambda q: 4 - q, 0, 1, NAVY, "6 5")
    g.path([(X(0.5), Y(2.5)), (X(0.5), Y(3.5))], GRAY, 1.3, "2 4")
    for y, col in [(2.5, RUST), (3.5, NAVY)]:
        g.dot(X(0.5), Y(y), col, 5.5)
        g.label(X(0.5) + 10, Y(y) - 6, str(y), col, 15, "start", True)
    return g.finish()


def minimized():
    """The first minimum has a proved interval, not a known exact value."""
    g = Graph(
        217,
        "Shear after optimization",
        "Normalized excess above one, divided by epsilon squared. "
        "The first infimum lies between 1.25 and 9. The second equals 1. "
        "The right panel enlarges the lower end.",
    )
    for left, width, lo, hi, marks in [
        (68, 278, 0, 10, [(0, "0"), (1, "1"), (3, "3"), (5, "5"), (7, "7"), (9, "9")]),
        (
            449,
            232,
            0.75,
            1.75,
            [(0.75, "0.75"), (1, "1"), (1.25, "1.25"), (1.5, "1.5"), (1.75, "1.75")],
        ),
    ]:
        X = scale(lo, hi, left, left + width)
        g.label(left, 21, "(G E* − 1) / ε²", NAVY, 16, "start", True)
        g.path([(X(lo), 165), (X(hi), 165)], GRAY, 1.4)
        for x, val in marks:
            g.path([(X(x), 46), (X(x), 166)], GRID, 1.1)
            g.label(X(x), 188, val, GRAY, 14)
        for y, lab in [(69, "t = 0"), (126, "t = π")]:
            g.label(left - 12, y + 5, lab, NAVY, 15, "end", True)
        g.path([(X(1.25), 69), (X(min(hi, 9)), 69)], TEAL, 7)
        g.dot(X(1.25), 69, TEAL, 6)
        g.dot(X(1), 126, RUST, 6)
        if hi > 9:
            g.dot(X(9), 69, TEAL, 6)
            g.label(X(1.25), 54, "5/4", TEAL, 15, "middle", True)
            g.label(X(9), 54, "9", TEAL, 15, "middle", True)
        else:
            g.path([(X(1.70), 61), (X(hi), 69), (X(1.70), 77)], TEAL, 3.1)
            g.path([(X(1), 94), (X(1), 102), (X(1.25), 102), (X(1.25), 94)], NAVY, 1.9)
            g.label(X(1.125), 93, "¼", NAVY, 17, "middle", True)
    return g.finish()


def figures():
    return {
        ROOT / (name + ".svg"): plot()
        for name, plot in [
            ("rate", rates),
            ("gate", gates),
            ("shear", shear),
            ("sweep", sweeps),
            ("spinrate", spin),
            ("profiles", profiles),
            ("minimized", minimized),
        ]
    }


if __name__ == "__main__":
    for path, content in figures().items():
        path.write_text(content, encoding="utf-8", newline="\n")
        print(path.name)
