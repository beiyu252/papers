"""Render Figures 16–18 from the exact response functions in Sections 50–53."""

from prediction_plots import Graph, ROOT, NAVY, TEAL, RUST, GRAY
from rate_plots import curve, panel


def axes():
    g = Graph(
        251,
        "Mass increments at two round visits",
        "The thin dashed curves give the alternative axis. "
        "Perpendicular at t=0 and polar at t=π attain the respective infima.",
    )
    for index, k in enumerate((1, -1)):
        start = 52 + 354 * index
        X, Y = panel(
            g,
            start,
            260,
            0,
            9.2,
            [(0, "0"), (0.5, "0.5"), (1, "1")],
            [(0, "0"), (3, "3"), (6, "6"), (9, "9")],
            "t = " + ("0" if index == 0 else "π"),
            "r",
            top=51,
            bottom=217,
        )
        g.label(start + 260, 22, "(2Gm − r³) / ε²", GRAY, 16, "end")

        def polar(x, k=k):
            return x**3 * (2 + k * x * x) ** 2

        def east(x, k=k):
            return x**3 * (3 - (4 * k / 3 + 4 / 15) * x**2 + x**4 / 5)

        low, high = (east, polar) if k == 1 else (polar, east)
        color = TEAL if k == 1 else RUST
        curve(g, X, Y, high, 0, 1, GRAY, "5 4", width=1.9)
        curve(g, X, Y, low, 0, 1, color, width=4)
        g.dot(X(1), Y(high(1)), GRAY, 4.8)
        g.dot(X(1), Y(low(1)), color, 5.8)
        g.label(
            X(1) + 10, Y(high(1)) + 5, "9" if k == 1 else "64/15", GRAY, 15, "start"
        )
        g.label(
            X(1) + 10, Y(low(1)) + 5, "8/5" if k == 1 else "1", color, 16, "start", True
        )
        for j, (c, lab, ls) in enumerate(
            [(color, "⊥" if k == 1 else "∥", ""), (GRAY, "∥" if k == 1 else "⊥", "5 4")]
        ):
            y = 78 + j * 25
            g.path([(start + 18, y), (start + 56, y)], c, 3.8 if j == 0 else 1.9, ls)
            g.label(start + 70, y + 6, lab, c, 18, "start", True)
    return g.finish()


def transfer():
    g = Graph(
        249,
        "Dimensionless response at fixed first rate",
        "The minimum switches at p/v=1. The left branch increases as z squared. "
        "The right branch decreases to 2/5.",
    )
    X, Y = panel(
        g,
        61,
        585,
        0.125,
        1.1,
        [(0.5, "1/2"), (0.75, "3/4"), (1, "1"), (1.25, "5/4"), (1.5, "3/2")],
        [(0.25, "1/4"), (0.4, "2/5"), (0.7, "0.7"), (1, "1")],
        "(D − 1) / v²",
        "p/v",
        top=39,
        bottom=214,
    )
    g.path([(X(1), Y(1)), (X(1), Y(0.125))], GRAY, 1.3, "3 4")
    curve(g, X, Y, lambda z: z * z, 0.5, 1, RUST, width=3.9)
    curve(g, X, Y, lambda z: (9 + 22 * z - 16 * z * z) / 15, 1, 1.5, TEAL, width=3.9)
    for x, y, c in [(0.5, 0.25, RUST), (1, 1, NAVY), (1.5, 0.4, TEAL)]:
        g.dot(X(x), Y(y), c, 6)
    g.label(X(0.69), Y(0.81), "k = −1", RUST, 17, "middle", True)
    g.label(X(1.31), Y(0.38), "k = +1", TEAL, 17, "middle", True)
    g.label(X(1), Y(1) - 13, "s = 0", NAVY, 16, "middle", True)
    g.label(X(0.5) + 11, Y(0.25) - 22, "t = π", RUST, 15, "start")
    g.label(X(1.5) + 11, Y(0.4) + 5, "t = 0", TEAL, 15, "start")
    return g.finish()


def visits():
    g = Graph(
        252,
        "Four events under the best fixed orientation",
        "At 77/40 the later visit exceeds the earlier one by 4329/1600. "
        "The pair at 83/40 has the same gap. Diamonds indicate midpoints.",
    )
    X, Y = panel(
        g,
        64,
        548,
        0.6,
        4.85,
        [(1.85, ""), (77 / 40, "77/40"), (2, "2"), (83 / 40, "83/40"), (2.15, "")],
        [(1, "1"), (2, "2"), (3, "3"), (4, "4")],
        "h = (GE* − 1) / ε²",
        "x / ε",
        top=39,
        bottom=217,
    )
    g.label(611, 22, "λ = 3/40", NAVY, 16, "end", True)
    for x, c, a, b, low, high in [
        (77 / 40, RUST, 1, (77 / 40) ** 2, "π", "3π"),
        (83 / 40, TEAL, 8 / 5, (83 / 40) ** 2, "0", "2π"),
    ]:
        xi = X(x)
        mid = Y((a + b) / 2)
        g.path([(xi, Y(a)), (xi, Y(b))], c, 3)
        for y, label in [(Y(a), low), (Y(b), high)]:
            g.dot(xi, y, c, 5.7)
            g.label(xi + 14, y + 5, "t = " + label, c, 15, "start", True)
        g.path(
            [(xi - 6, mid), (xi, mid - 6), (xi + 6, mid), (xi, mid + 6), (xi - 6, mid)],
            NAVY,
            1.8,
            "",
            NAVY,
        )
        g.label(xi - 14, mid + 5, "4329/1600", GRAY, 14, "end")
        g.path([(xi - 21, Y(b)), (xi - 28, Y(b)), (xi - 28, mid - 14)], GRAY, 1.2)
        g.path([(xi - 21, Y(a)), (xi - 28, Y(a)), (xi - 28, mid + 14)], GRAY, 1.2)
    return g.finish()


def figures():
    return {
        ROOT / (n + ".svg"): f()
        for n, f in [("axes", axes), ("transfer", transfer), ("visits", visits)]
    }


if __name__ == "__main__":
    for path, content in figures().items():
        path.write_text(content, encoding="utf-8", newline="\n")
        print(path.name)
