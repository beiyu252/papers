"""Draw Fig. C1 from (23), (39) and (40) of the short-step supplement."""

import argparse
from math import exp, log, sqrt
from pathlib import Path

FILE = Path(__file__).with_name("channel.svg")
NAVY, TEAL, RED, GRAY = "#153747", "#006967", "#a64326", "#526977"


def values(x):
    square = exp(-2 * x)
    gain = 7 * square / 32
    polarization = 9 / 16 + 7 * square / 16 - 2 * gain
    four = 100 * (1 / square - 1)
    mixed = 100 * ((3 + sqrt(1 - 2 * gain)) / 3.75 - 1)
    return gain, polarization, four, mixed


def render():
    svg = [
        '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1140 365" width="1140" height="365">',
        "<title>Mirror pair and two errors under pure dephasing</title>",
        "<desc>As the mirror gain decreases the recovered longitudinal polarization stays fixed. "
        "The four-setting error reaches 300 percent at log two. The mixed purity error is 5.17 percent there.</desc>",
        '<rect width="1140" height="365" fill="#f5f9fa"/>',
        '<g font-family="Segoe UI, Arial, sans-serif" font-size="23">',
    ]
    out = svg.append

    def text(x, y, s, color=GRAY, size=22, align="middle", weight="400"):
        out(
            f'<text x="{x:.2f}" y="{y:.2f}" font-size="{size}" fill="{color}" '
            f'text-anchor="{align}" font-weight="{weight}">{s}</text>'
        )

    def line(x, y, u, v, color, width=1.5, dash="none"):
        out(
            f'<path d="M{x:.2f},{y:.2f}L{u:.2f},{v:.2f}" fill="none" '
            f'stroke="{color}" stroke-width="{width}" stroke-dasharray="{dash}"/>'
        )

    top, bottom, width = 79, 286, 282
    choices = [
        ("A", 0.6, [0, 0.2, 0.4, 0.6], [(0, TEAL), (1, NAVY)]),
        ("B", 700, [0, 200, 400, 600], [(2, RED)]),
        ("C", 7, [0, 2, 4, 6], [(3, RED)]),
    ]
    for j, (letter, cap, ticks, series) in enumerate(choices):
        start = j * 380 + 70
        text(start - 43, 43, letter, NAVY, size=27, weight="700")
        if j == 0:
            text(start + 69, 43, "I(t)", TEAL, 25, weight="600")
            text(start + 214, 43, "ν(t) − 2I(t)", NAVY, 25, weight="600")
        else:
            label = "100 (i / I(t) − 1)" if j == 1 else "100 (E′ / E − 1)"
            text(start + 137, 43, label, RED, 25, weight="600")

        def height(y):
            return bottom - (bottom - top) * y / cap

        def time(x):
            return start + width * x

        for y in ticks:
            line(start, height(y), start + width, height(y), "#cddde2")
            text(start - 12, height(y) + 7, f"{y:g}", align="end")
        for x in (0, 0.25, 0.5, 0.75, 1):
            line(time(x), bottom, time(x), bottom + 7, GRAY)
            text(time(x), bottom + 32, f"{x:g}", size=21)
        text(start + width / 2, 351, "t − s", NAVY, size=23, weight="600")
        line(start, top - 4, start, bottom, GRAY)
        line(start, bottom, time(1), bottom, GRAY)
        mark = log(2)
        line(time(mark), top - 4, time(mark), bottom, "#7994a0", 2, "6 6")
        for k, color in series:
            path = " ".join(
                f"{time(m / 160):.2f},{height(values(m / 160)[k]):.2f}"
                for m in range(161)
            )
            out(
                f'<polyline points="{path}" fill="none" stroke="{color}" '
                'stroke-linejoin="round" stroke-width="5"/>'
            )
            y = height(values(mark)[k])
            out(
                f'<circle cx="{time(mark):.2f}" cy="{y:.2f}" r="6.5" fill="{color}" '
                'stroke="white" stroke-width="2"/>'
            )
            if j > 0:
                text(
                    time(mark) - 12,
                    y - 10,
                    "300" if j == 1 else "5.17",
                    NAVY,
                    23,
                    align="end",
                    weight="600",
                )
    return "\n".join([*svg, "</g>", "</svg>", ""])


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write", action="store_true")
    data = render().encode()
    if parser.parse_args().write:
        FILE.write_bytes(data)
    if FILE.read_bytes() != data:
        raise ValueError("Channel plot differs from the analytic formulas")
    print("Figure C1 matches the normalized dephasing curves.")
