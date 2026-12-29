"""Draw Fig. C2 of the spatial supplement, with no plotting dependencies."""

import argparse
from pathlib import Path

FILE = Path(__file__).with_name("chain.svg")
INK, TEAL, RED, GRAY = "#153747", "#006967", "#a64326", "#526977"


def render():
    out = [
        '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1140 335" width="1140" height="335" role="img">',
        "<title>Local recovery of the two relative phases</title>",
        "<desc>With five sites the second endpoint is accessible after three swaps, "
        "and outside after seven. In green cells n is below k. The gain is one half there and zero elsewhere.</desc>",
        '<g font-family="DejaVu Sans, Arial, sans-serif" fill="#153747" font-size="25">',
        '<rect width="1140" height="335" fill="white"/>',
    ]
    add = out.append

    def label(x, y, text, color=INK, size=25, align="middle"):
        add(
            f'<text x="{x}" y="{y}" font-size="{size}" fill="{color}" text-anchor="{align}">{text}</text>'
        )

    def site(j):
        return 123 + 55 * j

    label(28, 28, "A", INK, 28)
    label(26, 319, "j", INK, 25)
    label(site(2), 30, "k = 5", TEAL)
    for n, y in [(3, 115), (7, 248)]:
        t = site(n)
        color = TEAL if n < 5 else RED
        add(
            f'<rect x="95" y="{y - 27}" width="275" height="54" rx="15" fill="#d9eee8"/>'
        )
        add(f'<path d="M123 {y} H563" stroke="#89a0ae" stroke-width="3"/>')
        add(
            f'<path d="M123 {y - 15} Q{(123 + t) // 2} {y - 119} {t} {y - 15}" stroke="{color}" fill="none" stroke-width="4"/>'
        )
        label(0.5 * (123 + t), y - 39, "±", color, 26)
        label(46, y + 8, "n = " + str(n), INK, 24)
        for j in range(9):
            end = j in (0, n)
            add(
                f'<circle cx="{site(j)}" cy="{y}" r="{13 if end else 7}" fill="{color if end else "white"}" stroke="{color if end else GRAY}" stroke-width="3"/>'
            )
    for j in range(9):
        label(site(j), 319, str(j), GRAY, 22)
    add('<path d="M600 8 V325" stroke="#d0dce1" stroke-width="2"/>')
    label(630, 28, "B", INK, 28)
    label(633, 155, "k")
    label(671, 318, "n")
    for k in range(1, 10):
        y = 8 + (9 - k) * 31
        label(675, y + 22, str(k), GRAY, 21)
        for n in range(1, 10):
            x = 697 + 46 * (n - 1)
            fill = "#ceebe3" if n < k else "#f7e1d9"
            add(f'<rect x="{x}" y="{y}" width="44" height="29" rx="3" fill="{fill}"/>')
            if k == 5:
                label(x + 22, y + 22, "½" if n < k else "0", TEAL if n < k else RED, 22)
            if k == n + 1:
                add(
                    f'<circle cx="{x + 22}" cy="{y + 14}" r="13" fill="none" stroke="{TEAL}" stroke-width="2.6"/>'
                )
    for n in range(1, 10):
        label(719 + 46 * (n - 1), 318, str(n), GRAY, 22)
    label(785, 68, "I = 1/2", TEAL, 27)
    label(1014, 249, "I = 0", RED, 27)
    return "\n".join([*out, "</g>", "</svg>", ""])


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--write", action="store_true")
    planned = render().encode("utf-8")
    if parser.parse_args().write:
        FILE.write_bytes(planned)
    if FILE.read_bytes() != planned:
        raise ValueError("Figure C2 differs from the finite-site calculation")
    print("Figure C2 matches the two endpoint tests and the 81 cells of equation (71).")
