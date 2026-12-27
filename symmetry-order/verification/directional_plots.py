"""Regenerate Figures 19–27. All curves use the formulas in Part IV.

Only the projected geometry in Fig. 21 uses a viewing rotation.
All comparisons use the same normalization on both branches.
"""

from math import cos, pi, sin, sqrt
from itertools import combinations

from prediction_plots import Graph, ROOT, NAVY, TEAL, RUST, GRAY, GRID, PALE
from rate_plots import curve, panel


def split(g, side, title, low, high, xs, ys, xlab="", width=264):
    return panel(
        g, 50 + 355 * side, width, low, high, xs, ys, title, xlab, top=44, bottom=212
    )


def branch():
    g = Graph(
        247,
        "Release on a compact spatial torus",
        "Two solutions have the same past up to zero. The full-record "
        "contrast jumps when the scalar separates the two solutions.",
    )
    xs = [(-0.4, "−0.4"), (0, "0"), (0.4, "0.4"), (0.8, "0.8"), (1.2, "1.2")]
    X, Y = split(g, 0, "φ(t)", 0, 2.2, xs, [(0, "0"), (1, "1"), (2, "2")], "t")
    curve(g, X, Y, lambda u: max(u, 0) ** 4, -0.4, 1.2, RUST, width=3.7)
    curve(g, X, Y, lambda u: max(u - 0.4, 0) ** 4, -0.4, 1.2, TEAL, "7 4", width=3.5)
    for t0, color in [(0, RUST), (0.4, TEAL)]:
        g.path([(X(t0), Y(0)), (X(t0), Y(0.95))], color, 1.3, "3 4")
        g.label(X(t0), Y(1.1), f"b = {t0}", color, 15, heavy=True)
        g.dot(X(t0), Y(0), color, 4.8)
    X, Y = split(g, 1, "S + O", 0, 0.6, xs, [(0, "0"), (0.5, "1/2")], "t")
    g.path([(X(-0.4), Y(0)), (X(0), Y(0))], NAVY, 4)
    g.path([(X(0), Y(0.5)), (X(1.2), Y(0.5))], NAVY, 4)
    g.dot(X(0), Y(0), NAVY, 6)
    g.dot(X(0), Y(0.5), NAVY, 7)
    g.dot(X(0), Y(0.5), "white", 2.8)
    g.label(X(0.58), Y(0.31), "t > 0", NAVY, 17, heavy=True)
    return g.finish()


def cascade():
    g = Graph(
        247,
        "Finite arrival from arbitrarily high order",
        "The latest transitions run from time 1/2 to 1. The right panel "
        "shows cumulative transit time through n levels.",
    )
    X, Y = split(
        g,
        0,
        "dₙ(t)    wₙ = 4 · 2ⁿ",
        0,
        1.1,
        [(0, "0"), (0.25, "1/4"), (0.5, "1/2"), (1, "1")],
        [(0, "0"), (0.5, "1/2"), (1, "1")],
        "t",
    )
    for n, color, style in [
        (3, GRAY, "3 3"),
        (2, RUST, ""),
        (1, TEAL, "7 3"),
        (0, NAVY, ""),
    ]:
        w = 2 ** (-n - 1)
        curve(
            g,
            X,
            Y,
            lambda t: (t / w - 1) ** 2 * (5 - 2 * t / w),
            w,
            2 * w,
            color,
            style,
            n=70,
            width=3.4,
        )
        g.dot(X(w), Y(0), color, 4)
        g.dot(X(2 * w), Y(1), color, 4)
        g.label(
            X(1.48 * w) - (10 if n == 3 else 4),
            Y(1) + 22,
            str(n),
            color,
            14,
            heavy=True,
        )
    X, Y = split(
        g,
        1,
        "Σ 2 / wₖ      (k < n)",
        0,
        2.2,
        [(0, "0"), (4, "4"), (8, "8"), (16, "16"), (32, "32")],
        [(0, "0"), (1, "1"), (2, "2")],
        "n",
    )
    for f, color, label, height in [
        (lambda n: sum(1 / (2 * k) for k in range(1, n + 1)), TEAL, "4(k + 1)", 1.57),
        (lambda n: 1 - 2 ** (-n), RUST, "4 · 2ᵏ", 0.65),
    ]:
        g.path([(X(n), Y(f(n))) for n in range(33)], color, 3.2)
        for n in [1, 2, 4, 8, 16, 32]:
            g.dot(X(n), Y(f(n)), color, 4.6)
        g.label(X(24), Y(height), label, color, 16, heavy=True)
    return g.finish()


def frame():
    g = Graph(
        270,
        "Six icosahedral lines",
        "Opposite vertices define one reading. On the right each row "
        "is the coefficient vector in the six tensor entries.",
    )
    g.label(150, 17, "n  ∼  −n", NAVY, 17, heavy=True)
    p = (1 - 1 / sqrt(5)) / 2
    q = 1 - p
    a, b = sqrt(p), sqrt(q)
    vertices = [(a, b, 0), (a, -b, 0), (0, a, b), (0, a, -b), (b, 0, a), (b, 0, -a)]
    vertices += [(-x, -y, -z) for x, y, z in vertices]
    colors = [TEAL, TEAL, RUST, RUST, NAVY, NAVY] * 2

    def project(v):
        x, y, z = v
        h = 0.31
        u, d = x * cos(h) - y * sin(h), x * sin(h) + y * cos(h)
        tilt = 0.23
        return (
            150 + 111 * u,
            146 - 111 * (z * cos(tilt) - d * sin(tilt)),
            z * sin(tilt) + d * cos(tilt),
        )

    loc = list(map(project, vertices))
    for i, j in combinations(range(12), 2):
        if (
            sum((a - b) ** 2 for a, b in zip(vertices[i], vertices[j], strict=True))
            < 1.11
        ):
            dotted = loc[i][2] + loc[j][2] < 0
            g.path([loc[i][:2], loc[j][:2]], GRID, 1.25, "4 3" if dotted else "")
    for i in range(6):
        g.path([loc[i][:2], loc[i + 6][:2]], colors[i], 2.2, "6 3" if i % 2 else "")
    for i, (x, y, _) in enumerate(loc):
        g.dot(x, y, colors[i], 6)
        if i < 6:
            dx, dy = x - 150, y - 146
            norm = sqrt(dx**2 + dy**2)
            g.label(
                x + 17 * dx / norm - (11 if i == 0 else 0),
                y + 17 * dy / norm + 5 + (11 if i == 0 else 0),
                i + 1,
                colors[i],
                16,
                heavy=True,
            )
    g.label(332, 21, "j", GRAY, 16, heavy=True)
    for j, name in enumerate(["xx", "yy", "zz", "xy", "yz", "zx"]):
        g.label(379 + 57 * j, 21, name, GRAY, 16, heavy=True)
    for i in range(6):
        y = 43 + 36 * i
        start = 314
        if i % 2 == 0:
            g.path([(start, y - 10), (695, y - 10)])
        g.label(332, y + 12, i + 1, colors[i], 16, heavy=True)
        vals = ["0"] * 6
        vals[i // 2], vals[(i // 2 + 1) % 3] = "p", "q"
        vals[3 + i // 2] = "−2g" if i % 2 else "2g"
        for j, lab in enumerate(vals):
            g.label(
                379 + 57 * j,
                y + 12,
                lab,
                colors[i] if lab != "0" else "#738994",
                16,
                heavy=lab != "0",
            )
    return g.finish()


def quantum():
    g = Graph(
        250,
        "Sharp interval and indistinguishable offset curves",
        "The aggregate Q bounds the polarized component d. A mixed spin "
        "has two distinct marked readings on the same scalar curve.",
    )
    X, Y = split(
        g,
        0,
        "d",
        -4.5,
        2.7,
        [(0, "0"), (0.5, "1/2"), (1, "1"), (1.2, "")],
        [(-4, "−4"), (-2, "−2"), (0, "0"), (2, "2")],
        "Q",
    )
    g.path(
        [(X(0), Y(0)), (X(1.2), Y(2.7)), (X(1.2), Y(-4.5)), (X(0), Y(0))],
        GRID,
        1,
        fill=PALE,
    )
    for c, color, style in [
        (9 / 4, TEAL, ""),
        (-15 / 4, RUST, ""),
        (-3 / 4, GRAY, "6 4"),
    ]:
        g.path([(X(0), Y(0)), (X(1.2), Y(1.2 * c))], color, 3, style)
    q = 11 / 15
    g.path([(X(q), Y(0)), (X(q), Y(1))], NAVY, 2)
    for j in [0, 1]:
        g.dot(X(q), Y(j), NAVY, 5)
        g.label(X(q) + 12, Y(j) + 5, j, NAVY, 15, "start", True)
    g.label(X(0.38), Y(1.76), "9Q/4", TEAL, 15, heavy=True)
    g.label(X(0.4), Y(-3.42), "−15Q/4", RUST, 15, heavy=True)
    X, Y = split(
        g,
        1,
        "S / I    ·    c = (u, 0, …, 0)",
        0,
        0.64,
        [(-4, "−4"), (-2, "−2"), (0, "0"), (2, "2"), (4, "4")],
        [(0, "0"), (0.25, "1/4"), (0.5, "1/2")],
        "u",
    )
    for color, style, lw in [(TEAL, "", 5.6), ("white", "6 5", 2)]:
        curve(g, X, Y, lambda t: 1 / (1 + q + t * t / 6), -4, 4, color, style, width=lw)
    g.label(X(0), Y(0.28), "K, H", TEAL, 18, heavy=True)
    g.label(X(0), Y(0.12), "Q = 11/15", NAVY, 16)
    return g.finish()


def scans():
    g = Graph(
        263,
        "Hopf tori and round spheres",
        "Meridional section in stereographic coordinates. The right "
        "panel compares signed positive mass profiles on a round slice.",
    )
    g.label(44, 21, "(ρ, z)     χ = π/6, π/4, π/3", NAVY, 16, "start", True)

    def X(u):
        return 46 + 62 * u

    def Y(z):
        return 145 - 62 * z

    g.path([(X(0), Y(1.78)), (X(0), Y(-1.78))], GRAY, 1.2)
    g.path([(X(0), Y(0)), (X(3.96), Y(0))], GRAY, 1.2, "3 4")
    for theta, color, style in [
        (pi / 6, GRAY, "5 3"),
        (pi / 4, TEAL, ""),
        (pi / 3, RUST, ""),
    ]:
        c, r = 1 / cos(theta), sin(theta) / cos(theta)
        g.path(
            [
                (X(c + r * cos(j * pi / 100)), Y(r * sin(j * pi / 100)))
                for j in range(201)
            ],
            color,
            2.8,
            style,
        )
    g.dot(X(1), Y(0), NAVY, 4)
    g.label(X(1), Y(0) + 18, "1", NAVY, 14)
    g.label(X(0) - 12, Y(1.56), "z", GRAY, 16)
    g.label(X(4.12), Y(0) + 4, "ρ", GRAY, 16)
    X, Y = split(
        g,
        1,
        "2Gm / [a(1 + a²U²)]",
        0,
        2.05,
        [(0, "0"), (pi / 2, "π/2"), (pi, "π")],
        [(0, "0"), (1, "1"), (2, "2")],
        "u",
    )
    for a, b, color, label in [
        (1, 3, GRAY, "S²"),
        ((pi / 2) ** 1.5, 1.5, TEAL, "T²"),
    ]:
        curve(g, X, Y, lambda u: a * max(0, sin(u)) ** b, 0, pi, color, width=3.7)
        g.dot(X(pi / 2), Y(a), color, 5.2)
        g.label(X(pi / 2), Y(a) + 25, label, color, 17, heavy=True)
    return g.finish()


def pair():
    g = Graph(
        252,
        "Paired vacuum events r and −1/r",
        "Both sections have the unit round metric. Unbiased readings "
        "coincide while total variation differs by the factor r squared.",
    )
    ticks = [(1, "1"), (2, "2"), (3, "3"), (4, "4")]
    X, Y = split(
        g,
        0,
        "S₀ / I    ·    R = 1",
        0,
        0.6,
        ticks,
        [(0, "0"), (0.25, "1/4"), (0.5, "1/2")],
        "r",
    )

    def s0(r):
        return 1 / (1 + ((r - 1 / r) / 2) ** 2 + 0.8 * ((r + 1 / r) / 2) ** 2)

    curve(g, X, Y, s0, 1, 4, TEAL, width=3.7)
    g.dot(X(2), Y(s0(2)), NAVY, 5.5)
    g.label(X(2) + 14, Y(s0(2)) - 5, "16/45", NAVY, 15, "start", True)
    g.label(X(3.3), Y(0.49), "r, −1/r", TEAL, 17, heavy=True)
    X, Y = split(
        g,
        1,
        "GE / [π/2 · √(π/2)]",
        0,
        9,
        ticks,
        [(0, "0"), (3, "3"), (6, "6"), (9, "9")],
        "r",
    )
    for k, color, style in [(2, RUST, ""), (-2, NAVY, "6 4")]:
        curve(g, X, Y, lambda x: (1 + x**k) / 2, 1, 4, color, style, width=3.4)
        g.dot(X(2), Y((1 + 2**k) / 2), color, 5.5)
    g.path([(X(2), Y(0.7)), (X(2), Y(2.4))], GRAY, 1.2, "2 3")
    g.label(X(1.73), Y(2.03), "×4", GRAY, 16, heavy=True)
    g.label(X(3.44), Y(7.92), "r", RUST, 17, heavy=True)
    g.label(X(3.45), Y(1.25), "−1/r", NAVY, 16, heavy=True)
    return g.finish()


def zero():
    g = Graph(
        248,
        "A regular zero in the Taub region",
        "L and mu are one. The signed sectional curvature passes through "
        "zero at one. The total has a corner and the mixed component is nonzero.",
    )
    xticks = [(0, "0"), (0.5, "1/2"), (1, "1"), (1.5, "3/2"), (2, "2")]
    X, Y = split(
        g,
        0,
        "Ψ,   R(T, X, Y, Z)",
        -5,
        6,
        xticks,
        [(-4, "−4"), (-2, "−2"), (0, "0"), (3, "3"), (6, "6")],
        "s",
    )

    def signed(x):
        return 4 * (1 - x) * (1 + 4 * x + x * x) / (1 + x * x) ** 3

    def cross(x):
        return 4 * (1 - 3 * x - 3 * x * x + x**3) / (1 + x * x) ** 3

    g.path([(X(1), Y(-5)), (X(1), Y(6))], GRID, 1.4, "4 4")
    curve(g, X, Y, signed, 0, 2, TEAL, width=3.6)
    curve(g, X, Y, cross, 0, 2, RUST, "6 3")
    g.dot(X(1), Y(0), TEAL)
    g.dot(X(1), Y(-2), RUST)
    g.label(X(1.42), Y(1.04), "Ψ", TEAL, 17, heavy=True)
    g.label(X(1.32), Y(-3.23), "−2", RUST, 16, heavy=True)
    X, Y = split(
        g,
        1,
        "GE / (4π√π)",
        0,
        1.75,
        xticks,
        [(0, "0"), (0.5, "1/2"), (1, "1"), (1.5, "3/2")],
        "s",
    )

    def level(x):
        return (1 + 2 * x - x * x) ** 0.75 * abs(signed(x)) / 4

    curve(g, X, Y, level, 0, 2, NAVY, n=240, width=3.6)
    g.dot(X(1), Y(0), NAVY)
    g.label(X(1.4), Y(1.32), "s = 1", NAVY, 16, heavy=True)
    g.path([(X(1.37), Y(1.21)), (X(1), Y(0.11))], GRAY, 1, "3 4")
    return g.finish()


def static():
    g = Graph(
        247,
        "Changing fields at fixed lengths",
        "For a=2 and b=1 the phase advances by t/2. A half-period "
        "reverses both fields but preserves density and geometric readings.",
    )
    ticks = [(0, "0"), (pi, "π"), (2 * pi, "2π"), (3 * pi, "3π"), (4 * pi, "4π")]
    X, Y = split(
        g,
        0,
        "E / A,   B / A",
        -1.08,
        1.08,
        ticks,
        [(-1, "−1"), (0, "0"), (1, "1")],
        "t",
    )
    curve(g, X, Y, lambda t: sin(t / 2), 0, 4 * pi, TEAL, width=3.6)
    curve(g, X, Y, lambda t: cos(t / 2), 0, 4 * pi, RUST, "6 4", width=3.2)
    g.label(X(0.96 * pi), Y(0.61), "E", TEAL, 17, heavy=True)
    g.label(X(2.06 * pi), Y(-0.62), "B", RUST, 17, heavy=True)
    X, Y = split(
        g,
        1,
        "L, W,   GE / (π√π)",
        0,
        0.46,
        ticks,
        [(0, "0"), (0.125, "1/8"), (0.375, "3/8")],
        "t",
    )
    for y, text, color, style in [
        (0.375, "W = 3/8", TEAL, ""),
        (0.125, "L = 1/8", RUST, "7 5"),
        (0.0625, "1/16", NAVY, ""),
    ]:
        g.path([(X(0), Y(y)), (X(4 * pi), Y(y))], color, 3, style)
        g.label(
            X(2 * pi if y > 0.1 else 3.5 * pi), Y(y) - 7, text, color, 15, heavy=True
        )
    return g.finish()


def trajectory(r, width=0.055, n=600):
    length = 1 / sqrt(1 + r * r)
    mu = ((1 + r * r) ** 2 / 4 - 1 + r * r) / (2 * r)

    def f(s):
        return (1 + 2 * mu * s - s * s) / (1 + s * s)

    def rate(s):
        return 2 * sqrt(f(s)) / length

    def value(s):
        u = rate(s) * s / (1 + s * s)
        v = (2 * mu - 2 * s - 2 * s * f(s)) / ((1 + s * s) * length * sqrt(f(s)))
        return ((2 * u + v) / 3) ** 2 + 0.8 * ((u - v) / 3) ** 2

    rows = [(0.0, 29 / 16, (-94879 if r == 2 else -158879) / 768)]
    for h in (-width / n, width / n):
        s = r
        for k in range(1, n + 1):
            t = h * k
            a = rate(s)
            b = rate(s + h * a / 2)
            c = rate(s + h * b / 2)
            d = rate(s + h * c)
            s += h * (a + 2 * b + 2 * c + d) / 6
            if k % 6 == 0:
                q = value(s)
                rest = (q - 29 / 16 + 357 * t / 32 - 11463 * t * t / 256) / t**3
                rows.append((t, q, rest))
    return sorted(rows)


def temporal():
    g = Graph(
        248,
        "A third-order difference in vacuum",
        "Solid teal is r=2, dashed brown is r=-1/2. The original curves nearly "
        "overlap. After subtracting the common quadratic, the third-order "
        "coefficients differ by 500/6 at zero.",
    )
    ticks = [(-0.055, "−.055"), (0, "0"), (0.055, ".055")]
    X, Y = split(
        g,
        0,
        "Q(τ)",
        1.15,
        2.7,
        ticks,
        [(1.25, "1.25"), (1.8125, "29/16"), (2.5, "2.5")],
        "τ",
        256,
    )
    U, V = split(
        g,
        1,
        "(Q − P₂) / τ³",
        -270,
        -80,
        ticks,
        [(-250, "−250"), (-200, "−200"), (-150, "−150"), (-100, "−100")],
        "τ",
        256,
    )
    for r, color, style in [(2, TEAL, ""), (-0.5, RUST, "6 5")]:
        rows = trajectory(r)
        g.path([(X(t), Y(q)) for t, q, _ in rows], color, 4 if r == 2 else 2.5, style)
        g.path([(U(t), V(e)) for t, _, e in rows], color, 3.5, style)
        g.dot(U(0), V(rows[len(rows) // 2][2]), color, 5)
    g.dot(X(0), Y(29 / 16), NAVY, 5)
    g.label(X(0.024), Y(2.18), "r = 2, −1/2", NAVY, 16, heavy=True)
    g.label(U(0.015), V(-106), "r = 2", TEAL, 16, heavy=True)
    g.label(U(0.023), V(-231), "r = −1/2", RUST, 16, heavy=True)
    return g.finish()


def figures():
    funcs = [branch, cascade, frame, quantum, scans, pair, zero, static, temporal]
    return {ROOT / ("directional-" + f.__name__ + ".svg"): f() for f in funcs}


if __name__ == "__main__":
    for path, content in figures().items():
        path.write_text(content, encoding="utf-8", newline="\n")
        print(path.name)
