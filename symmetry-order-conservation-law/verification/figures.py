"""Regenerate the article's SVG figures. Only the Python standard library is required."""

from __future__ import annotations

from html import escape
from math import cos, log2, pi, sin, sqrt
from pathlib import Path

OUT = Path(__file__).resolve().parents[1] / "figures"
OUT.mkdir(exist_ok=True)
BLUE = "#163a55"
TEAL = "#006d66"
RED = "#a24620"
GRID = "#b4c5ce"
FAINT = "#e8f4f1"


class Plot:
    def __init__(self, name, height, desc):
        self.name = name
        self.items = [
            f'<svg xmlns="http://www.w3.org/2000/svg" width="780" height="{height}" viewBox="0 0 780 {height}">',
            "<title>" + escape(desc) + "</title>",
        ]

    def add(self, tag, **kw):
        self.items.append(
            "<"
            + tag
            + " "
            + " ".join(k.replace("_", "-") + '="' + str(v) + '"' for k, v in kw.items())
            + "/>"
        )

    def line(self, x, y, u, v, c=GRID, stroke=1.2, **kwargs):
        self.add(
            "line", x1=x, y1=y, x2=u, y2=v, stroke=c, stroke_width=stroke, **kwargs
        )

    def dot(self, x, y, c=RED, r=4.3):
        self.add("circle", cx=x, cy=y, r=r, fill=c)

    def label(self, x, y, s, c=BLUE, size=16, anchor="middle", bold=False):
        self.items.append(
            f'<text font-family="Arial, sans-serif" font-weight="{"bold" if bold else "normal"}" text-anchor="{anchor}" font-size="{size}" x="{x}" y="{y}" fill="{c}">{escape(str(s))}</text>'
        )

    def curve(self, points, c=TEAL, w=3.6):
        self.add(
            "polyline",
            points=" ".join(f"{x:.3f},{y:.3f}" for x, y in points),
            fill="none",
            stroke=c,
            stroke_width=w,
            stroke_linejoin="round",
        )

    def save(self):
        (OUT / (self.name + ".svg")).write_text(
            "\n".join(self.items + ["</svg>", ""]), encoding="utf-8", newline="\n"
        )


def deficit(t):
    p = (1 - sqrt(1 + 8 * sin(pi * t / 2) ** 2) / 4) / 2
    return 1 + p * log2(p) + (1 - p) * log2(1 - p)


def orbit():
    a = Plot(
        "orbit",
        257,
        "The initial domain, orbit and structural information over two ticks",
    )
    a.label(12, 28, "A", TEAL, 19, bold=True)
    a.label(310, 28, "B", TEAL, 19, bold=True)
    x, y, r = 137, 128, 99
    a.add(
        "circle",
        cx=x,
        cy=y,
        r=r,
        fill="none",
        stroke=GRID,
        stroke_width=1.5,
        stroke_dasharray="5 4",
    )
    a.add(
        "ellipse", cx=x, cy=y, rx=r, ry=r / 3, fill=FAINT, stroke=TEAL, stroke_width=2.5
    )
    a.line(x - r - 8, y, x + r + 8, y)
    a.line(x, y - r - 8, x, y + r + 8)
    a.label(x + 13, 22, "z")
    a.label(x + r + 17, y + 5, "x")
    a.add(
        "ellipse",
        cx=x,
        cy=y,
        rx=0.75 * r,
        ry=0.25 * r,
        fill="none",
        stroke=RED,
        stroke_width=3,
    )
    for t, dx, dy in [(0, -9, -13), (0.5, 7, -14), (1, 10, -10), (2, -10, 24)]:
        px = x + 0.75 * r * sin(pi * t / 2)
        py = y - 0.25 * r * cos(pi * t / 2)
        a.dot(px, py)
        a.label(round(px + dx, 2), round(py + dy, 2), str(t), RED, 15)
    X = lambda t: 372 + 182 * t
    Y = lambda f: 213 - 374 * f
    for t in (0, 0.5, 1, 1.5, 2):
        a.line(X(t), Y(0), X(t), Y(0.5))
        a.label(X(t), 239, str(t))
    for i in range(6):
        f = i / 10
        a.line(X(0), Y(f), X(2), Y(f))
        a.label(357, Y(f) + 5, f"{f:.1f}", anchor="end", size=15)
    a.line(X(0), Y(0), X(2), Y(0), BLUE, 1.8)
    a.line(X(0), Y(0.5), X(0), Y(0), BLUE, 1.8)
    a.curve([(X(j / 128), Y(deficit(j / 128))) for j in range(257)])
    for t in (0, 0.5, 1, 2):
        a.dot(X(t), Y(deficit(t)), RED)
    a.label(753, 239, "t")
    a.label(402, 57, "I (bit)", BLUE, 17, "start")
    a.label(615, 32, "0.4564", RED, 16)
    a.label(468, 189, "0.0456", RED, 16)
    a.save()


def refine():
    a = Plot("refine", 153, "Five queries identifying three orthogonal uniform pieces")
    gaps = [(1, 1, 1), (2, 2, 0), (2, 2, 3), (4, 0, 3), (4, 5, 3)]
    colors = ["#ffffff", BLUE, "#946534", TEAL, "#5d5479", "#a64b26"]
    scores = ["1/5 1/5 3/5", "1/3 2/3 -", "1/3 2/3 1", "1 - 1", "1 1 1"]
    for j, pieces in enumerate(gaps):
        x = 20 + 157 * j
        a.label(x + 54, 22, "Q" + str(j + 1), TEAL, 17, bold=True)
        for i, k in enumerate(pieces):
            xx = x + 37 * i
            a.add(
                "rect",
                x=xx,
                y=40,
                width=36,
                height=42,
                fill=colors[k],
                stroke=GRID if not k else "white",
                stroke_width=1.2,
            )
            if k:
                a.label(xx + 18, 67, scores[j].split()[i], "#ffffff", 16)
        if j < 4:
            a.line(x + 119, 61, x + 144, 61, BLUE, 1.8)
            a.line(x + 138, 56, x + 144, 61, BLUE, 1.8)
            a.line(x + 138, 66, x + 144, 61, BLUE, 1.8)
        a.label(x + 55, 128, "B = " + str(4 - j), BLUE, 18)
    a.save()


def slope():
    a = Plot(
        "slope",
        245,
        "Frozen spectral readout slope and minimum certainty error in one tick",
    )
    X = lambda t: 70 + 659 * t
    Y = lambda y: 205 - 430 * y

    def quantities(t):
        c = cos(pi * t / 2) ** 2
        s = sin(pi * t / 2) ** 2
        v = sqrt(s + c / 9)
        return pi * sin(pi * t) / (12 * v), (1 - sqrt(s + c / 81) / v) / 2

    for j in range(5):
        a.line(X(0), Y(j / 10), X(1), Y(j / 10))
        a.label(56, Y(j / 10) + 5, f"{j / 10:.1f}", anchor="end", size=15)
    for t, l in ((0, "0"), (1 / 3, "1/3"), (0.5, "1/2"), (1, "1")):
        a.line(
            X(t),
            Y(0),
            X(t),
            Y(0.4),
            GRID if t in (0, 1) else BLUE,
            1.2,
            stroke_dasharray="5 4",
        )
        a.label(X(t), 231, l, size=16)
    a.line(X(0), Y(0), X(1), Y(0), BLUE, 1.8)
    a.line(X(0), Y(0.4), X(0), Y(0), BLUE, 1.8)
    for idx, color in enumerate([TEAL, RED]):
        a.curve([(X(j / 300), Y(quantities(j / 300)[idx])) for j in range(301)], color)
        for t in (1 / 3, 0.5):
            a.dot(X(t), Y(quantities(t)[idx]), color)
    a.label(X(1 / 3), 21, "π/8", TEAL, 18, bold=True)
    a.label(X(0.64), Y(0.321), "g(t)", TEAL, 18, bold=True)
    a.label(X(0.24), Y(0.126), "e(t)", RED, 18, bold=True)
    a.label(755, 229, "t")
    a.save()


if __name__ == "__main__":
    orbit()
    refine()
    slope()
