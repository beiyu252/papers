"""Reproduce Figs. 6–8 from the analyzer and Eqs. (47)–(51), with no dependencies."""

from math import cos, pi, sin, sqrt
from pathlib import Path
from xml.sax.saxutils import escape

ROOT = Path(__file__).resolve().parents[1] / "figures"
NAVY, TEAL, RUST = "#143A50", "#00746A", "#A44A2D"
GRAY, GRID, PALE = "#435F70", "#D1E1E4", "#EAF4F3"


class Graph:
    def __init__(self, height, title, description):
        self.lines = [
            f'<svg xmlns="http://www.w3.org/2000/svg" width="720" height="{height}" '
            f'viewBox="0 0 720 {height}" role="img">',
            f"<title>{escape(title)}</title><desc>{escape(description)}</desc>",
            '<rect width="100%" height="100%" fill="white"/>',
            '<g font-family="Arial, Liberation Sans, sans-serif" font-size="15">',
        ]

    def label(self, x, y, s, color=GRAY, size=15, side="middle", heavy=False):
        weight = "bold" if heavy else "normal"
        self.lines.append(
            f'<text x="{x:.2f}" y="{y:.2f}" fill="{color}" font-size="{size}" '
            f'text-anchor="{side}" font-weight="{weight}">{escape(str(s))}</text>'
        )

    def path(self, coordinates, color=GRID, width=1, dash="", fill="none"):
        data = " ".join(f"{x:.2f},{y:.2f}" for x, y in coordinates)
        pattern = f' stroke-dasharray="{dash}"' if dash else ""
        self.lines.append(
            f'<polyline points="{data}" fill="{fill}" stroke="{color}" '
            f'stroke-width="{width}" stroke-linecap="round" stroke-linejoin="round"{pattern}/>'
        )

    def dot(self, x, y, color, radius=5):
        self.lines.append(
            f'<circle cx="{x:.2f}" cy="{y:.2f}" r="{radius}" '
            f'fill="{color}" stroke="white" stroke-width="1.6"/>'
        )

    def finish(self):
        return "\n".join(self.lines + ["</g>", "</svg>", ""])


def analyzer():
    g = Graph(
        188,
        "Binary prediction with two arms",
        "The first two scores are kept. The exchange of signs on arm two forces a common "
        "score there. The optimal unrestricted and invariant scores are shown.",
    )
    g.path(
        [(195, 107), (556, 107), (556, 179), (195, 179), (195, 107)], PALE, 1, fill=PALE
    )
    for x, head in [
        (51, "z"),
        (143, "i"),
        (242, "(i, y)"),
        (356, "A"),
        (497, "A ∈ V"),
        (645, "S + O"),
    ]:
        g.label(x, 18, head, NAVY, 16, heavy=True)
    g.path([(16, 28), (704, 28)])
    g.label(45, 110, "±1", NAVY, 20, heavy=True)
    for i, (y, sign, color) in enumerate([(67, "u", TEAL), (143, "v", RUST)], 1):
        g.path([(71, 105), (129, y)], NAVY, 1.45)
        g.label(143, y + 5, i, NAVY, 16, heavy=True)
        for j, z in enumerate([y - 17, y + 17]):
            g.path([(157, y), (204, z)], color, 1.7)
            g.label(242, z + 5, f"({i}, {'+' if j == 0 else '−'})", color, 16)
            g.path([(277, z), (330, z)], color, 1.5)
            g.label(356, z + 5, ("+" if j == 0 else "−") + sign, color, 17, heavy=True)
            g.path(
                [(380, z), (469, z if i == 1 else y)],
                color,
                1.8,
                "" if i == 1 else "6 4",
            )
            if i == 1:
                g.label(497, z + 5, ["+u", "−u"][j], color, 17, heavy=True)
        g.path([(571, y - 18), (578, y - 18), (578, y + 18), (571, y + 18)], color, 1.6)
        g.label(
            645, y + 6, ("S = u²/2" if i == 1 else "O = v²/2"), color, 17, heavy=True
        )
    g.label(497, 149, "0", RUST, 18, heavy=True)
    return g.finish()


def kinetic():
    g = Graph(
        260,
        "Sharp collisionless scaling bounds",
        "The upper curve is dust, the lower curve is radiation. Between them lies a "
        "massive group whose rest mass equals its initial momentum.",
    )

    def x(q):
        return 80 + 138 * (q - 1)

    def y(r):
        return 204 - 188 * (r - 0.125)

    g.label(33, 18, "M(t) / M(r)", NAVY, 15, "start", True)
    g.label(700, 248, "a(t) / a(r)", NAVY, 15, "end", True)
    qs = [1 + i / 60 for i in range(241)]
    shaded = [(x(q), y(1 / q)) for q in qs] + [(x(5), y(1)), (x(1), y(1))]
    g.path(shaded, "none", 0, fill=PALE)
    for i in range(1, 6):
        g.path([(x(i), y(1)), (x(i), 204)])
        g.label(x(i), 226, i)
        g.path([(80, y(i / 5)), (637, y(i / 5))])
        g.label(66, y(i / 5) + 5, f"{i / 5:.1f}", side="end")
    g.path([(80, 29), (80, 204), (641, 204)], GRAY, 1.35)
    g.path([(x(1), y(1)), (x(5), y(1))], NAVY, 2.7, "9 5")
    g.path([(x(q), y(sqrt((1 + 1 / (q * q)) / 2))) for q in qs], TEAL, 2.8)
    g.path([(x(q), y(1 / q)) for q in qs], RUST, 2.6)
    for r, label, c in [
        (1, "p = 0", NAVY),
        (sqrt(0.52), "p = m", TEAL),
        (0.2, "m = 0", RUST),
    ]:
        g.label(647, y(r) + 5, label, c, 15, "start", True)
        g.dot(x(5), y(r), c)
        g.dot(x(2), y({NAVY: 1, TEAL: sqrt(5 / 8), RUST: 0.5}[c]), c)
    g.dot(x(1), y(1), NAVY)
    return g.finish()


def state(t):
    a = 1 + (4 * sin(2 * t) - sin(3 * t) - sin(t)) / 128
    v = (8 * cos(2 * t) - 3 * cos(3 * t) - cos(t)) / 128
    return a, 1024 * a * v * v


def cycle():
    g = Graph(
        299,
        "Two expanding events on one closed solution",
        "At t = 0 and t = pi the scale is one. The excess 2048 G M minus 1024 a is "
        "one and nine, respectively. Both derivatives of the scale are positive.",
    )

    def x(t):
        return 195 + 386 * t / pi

    def y1(a):
        return 73 - 1080 * (a - 1)

    def y2(k):
        return 260 - 9.7 * k

    ts = [pi * (j / 400 - 0.25) for j in range(601)]
    g.label(74, 17, "a(t)", NAVY, 16, "start", True)
    g.label(74, 150, "2048 G M(t) − 1024 a(t)", NAVY, 16, "start", True)
    for f, values, labels in [
        (y1, [0.96, 1, 1.04], ["0.96", "1.00", "1.04"]),
        (y2, [0, 4, 8], ["0", "4", "8"]),
    ]:
        for v, s in zip(values, labels):
            g.path([(78, f(v)), (685, f(v))], GRAY if s in ("1.00", "0") else GRID, 1.0)
            g.label(64, f(v) + 5, s, side="end")
    for j in range(5):
        t = pi * j / 4
        c = RUST if j in (0, 4) else GRID
        for lo, hi in [(24, 121), (159, 260)]:
            g.path([(x(t), lo), (x(t), hi)], c, 1.15, "5 4")
        g.label(
            x(t),
            284,
            ["0", "π/4", "π/2", "3π/4", "π"][j],
            c if j in (0, 4) else GRAY,
            16,
            heavy=j in (0, 4),
        )
    g.path([(x(t), y1(state(t)[0])) for t in ts], TEAL, 2.65)
    g.path([(x(t), y2(state(t)[1])) for t in ts], NAVY, 2.65)
    for j in (0, 1):
        g.dot(x(j * pi), y1(1), RUST, 5.4)
        g.dot(x(j * pi), y2(1 + 8 * j), RUST, 5.4)
        g.label(x(j * pi) - 12, y2(1 + 8 * j) - 10, 1 + 8 * j, RUST, 17, "end", True)
    g.label(684, 284, "t", NAVY, 17, "end", True)
    return g.finish()


def figures():
    return {ROOT / f"{f.__name__}.svg": f() for f in (analyzer, kinetic, cycle)}


if __name__ == "__main__":
    for path, svg in figures().items():
        path.write_bytes(svg.encode("utf-8"))
