"""Draw Figure 19 from the two exact round-slice formulas in Appendix D."""

from pathlib import Path

OUTPUT = Path(__file__).resolve().parents[1] / "figures" / "size.svg"


def figure() -> str:
    navy, teal, gray = "#183B53", "#08786F", "#405C70"
    board = [
        '<svg xmlns="http://www.w3.org/2000/svg" width="720" height="230" '
        'viewBox="0 0 720 230" role="img" aria-label="Probe length and physical radius">',
        "<title>Probe length and physical radius on a round slice</title>",
        "<desc>Left, the same intrinsic curve shifts as the radius doubles. "
        "Right, matter energies relative to their values at maximum radius. "
        "At half radius radiation has twice the energy of dust.</desc>",
        '<rect width="720" height="230" fill="white"/>',
        '<g font-family="Arial, Liberation Sans, sans-serif" font-size="14">',
    ]

    def line(x, y, x1, y1, color=gray, width=1, extra=""):
        board.append(
            f'<line x1="{x:.2f}" y1="{y:.2f}" x2="{x1:.2f}" y2="{y1:.2f}" '
            f'stroke="{color}" stroke-width="{width}" {extra}/>'
        )

    def label(x, y, value, color=gray, align="middle", size=14):
        board.append(
            f'<text x="{x:.2f}" y="{y:.2f}" text-anchor="{align}" '
            f'font-size="{size}" fill="{color}">{value}</text>'
        )

    def panel(x0, lo, hi, top, xs, ys, vertical, horizontal, curves):
        def X(x):
            return x0 + 284 * (x - lo) / (hi - lo)

        def Y(y):
            return 182 - 132 * y / top

        label(x0 - 4, 22, vertical, navy, "start", 15)
        label(x0 + 142, 224, horizontal, navy, "middle", 15)
        for y in ys:
            line(x0, Y(y), x0 + 284, Y(y), gray if y == 0 else "#CEDDE2")
            label(x0 - 8, Y(y) + 5, f"{y:g}", gray, "end")
        for x in xs:
            line(X(x), 182, X(x), 186)
            label(X(x), 201, f"{x:g}")
        line(x0, 50, x0, 182)
        line(X(0.5), 50, X(0.5), 182, "#9AB1BA", 1.2, 'stroke-dasharray="3,4"')
        for j, (labeltext, fn, color) in enumerate(curves):
            extra = 'stroke-dasharray="7,4"' if j else ""
            xx = x0 + 98 + 104 * j
            line(xx, 17, xx + 24, 17, color, 2.6, extra)
            label(xx + 30, 22, labeltext, color, "start")
            points = []
            for i in range(385):
                x = lo + (hi - lo) * i / 384
                y = fn(x)
                if not 0 <= y <= top:
                    raise ArithmeticError("Point outside the plotted range")
                points.append(f"{X(x):.2f},{Y(y):.2f}")
            board.append(
                f'<polyline points="{" ".join(points)}" fill="none" '
                f'stroke="{color}" stroke-width="2.6" stroke-linejoin="round" {extra}/>'
            )
            board.append(
                f'<circle cx="{X(0.5):.2f}" cy="{Y(fn(0.5)):.2f}" r="3.6" '
                f'fill="{color}" stroke="white" stroke-width="1"/>'
            )

    def reading(radius):
        return lambda probe: 2 * (probe / radius) / (1 + (probe / radius) ** 4)

    panel(
        40,
        0,
        1.5,
        1.25,
        [0, 0.5, 1, 1.5],
        [0, 0.5, 1],
        'D<tspan baseline-shift="sub" font-size="11">S</tspan> / π²',
        "s / L",
        [("a = L/2", reading(0.5), navy), ("a = L", reading(1), teal)],
    )
    panel(
        408,
        0.25,
        1,
        4,
        [0.25, 0.5, 0.75, 1],
        [0, 1, 2, 3, 4],
        'E<tspan baseline-shift="sub" font-size="11">mat</tspan> / E<tspan baseline-shift="sub" font-size="11">L</tspan>',
        "a / L",
        [("p = 0", lambda x: 1, navy), ("p = ε/3", lambda x: 1 / x, teal)],
    )
    return "\n".join([*board, "</g>", "</svg>", ""])


if __name__ == "__main__":
    OUTPUT.write_bytes(figure().encode("utf-8"))
