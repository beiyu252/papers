"""Draw Fig. C3 for E_k and the absolute phase matrix entry."""

import argparse
from math import cos, log10, log, prod, sin
from pathlib import Path

FILE = Path(__file__).with_name("propagation.svg")
INK, TEAL, RED, GRAY = "#153747", "#006967", "#a64326", "#526977"


def remainder(k, r):
    # log10 of (83) when the input norm, J and T are one
    return log10(2 / (1 - r)) + 2 / (r * log(10)) + k * log10(r)


def entry(k):
    return (
        sin(1)
        * cos(2 ** (-k - 1)) ** 2
        * prod(sin(2 ** (-j - 1)) ** 2 for j in range(1, k))
    )


def render():
    out = [
        '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1180 366" width="1180" height="366" role="img">',
        "<title>Two logarithmic scales for two different quantities</title>",
        "<desc>Left, the norm error bound drops below one hundredth at ten or fifteen "
        "cells, depending on the chosen ratio. Right, a matrix entry certifies a nonzero response even at site twelve.</desc>",
        '<g font-family="DejaVu Sans, Arial, sans-serif" fill="#153747">',
        '<rect width="1180" height="366" fill="white"/>',
    ]
    add = out.append

    def text(x, y, s, c=INK, size=24, anchor="middle"):
        add(
            f'<text x="{x}" y="{y}" font-size="{size}" fill="{c}" text-anchor="{anchor}">{s}</text>'
        )

    def line(x, y, u, v, color, width=2, dash="none"):
        add(
            f'<path d="M{x:.2f},{y:.2f} L{u:.2f},{v:.2f}" fill="none" stroke="{color}" stroke-width="{width}" stroke-dasharray="{dash}"/>'
        )

    def panel(left, title, lo, hi, step, start, stop, ticks, curves):
        def sx(k):
            return left + (k - start) * 468 / (stop - start)

        def sy(v):
            return 55 + 248 * (hi - v) / (hi - lo)

        text(left - 47, 29, title, INK, 28)
        text(left, 29, "log₁₀", INK, 23, "start")
        for val in range(lo, hi + 1, step):
            y = sy(val)
            line(left, y, left + 468, y, "#d9e1e3")
            text(left - 15, y + 8, str(val), GRAY, 22, "end")
        line(left, 55, left, 303, GRAY)
        line(left, 303, left + 468, 303, GRAY)
        for k in ticks:
            x = sx(k)
            line(x, 303, x, 309, GRAY)
            text(x, 339, str(k), GRAY, 23)
        text(left + 498, 339, "k")
        if title == "A":
            line(left, sy(-2), left + 468, sy(-2), INK, 2, "8 8")
            text(left + 94, 29, "E", INK, 25)
            text(left + 102, 34, "k", INK, 16)
        else:
            text(left + 94, 29, "L", INK, 25)
            text(left + 102, 34, "k", INK, 16)
        for fn, color, label, x in curves:
            if label:
                line(left + x - 42, 21, left + x - 10, 21, color, 5)
                text(left + x, 29, label, color, 22, "start")
            pts = []
            for k in range(start, stop + 1):
                v = fn(k)
                if not lo <= v <= hi:
                    raise ValueError("Plot range")
                pts.append((sx(k), sy(v)))
            for a, b in zip(pts, pts[1:]):
                line(*a, *b, color, 4)
            for i, (u, v) in enumerate(pts):
                fill = color if color != RED else "white"
                add(
                    f'<circle cx="{u:.2f}" cy="{v:.2f}" r="5.2" stroke="{color}" stroke-width="2.5" fill="{fill}"/>'
                )

    panel(
        83,
        "A",
        -8,
        4,
        2,
        0,
        19,
        [0, 5, 10, 15, 19],
        [
            (lambda k: remainder(k, 0.5), TEAL, "r = 1/2", 202),
            (lambda k: remainder(k, 0.25), RED, "r = 1/4", 380),
        ],
    )
    panel(
        665,
        "B",
        -50,
        0,
        10,
        1,
        12,
        [1, 3, 6, 9, 12],
        [(lambda k: log10(entry(k)), TEAL, None, 0)],
    )
    return "\n".join([*out, "</g>", "</svg>", ""])


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write", action="store_true")
    data = render().encode("utf-8")
    if parser.parse_args().write:
        FILE.write_bytes(data)
    if FILE.read_bytes() != data:
        raise ValueError("Figure C3 differs from its mathematical specification")
    for r, n in ((0.5, 15), (0.25, 10)):
        if not remainder(n, r) < -2 <= remainder(n - 1, r):
            raise ValueError("Threshold")
    print("Figure C3 matches (83) and (99). Thresholds at 15 and 10 cells verified.")
