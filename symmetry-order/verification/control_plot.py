"""Rebuild the calibration and spacetime figures in the control supplement.

Each panel is computed from the expressions in the text. This file uses
only the Python standard library. Run with --check to compare existing SVGs.
"""
from argparse import ArgumentParser
from html import escape
from math import pi, sqrt
from pathlib import Path


ROOT = Path(__file__).resolve().parent
INK = "#14374a"
TEAL = "#006966"
AMBER = "#b64f21"
BLUE = "#426698"
GRAY = "#435d6d"
GRID = "#d8e3e6"
WHITE = "#ffffff"
PANEL = "#edf6f5"


class Plot:
    def __init__(self, label, description):
        self.rows = [
            '<svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 1104 416" '
            'width="1104" height="416" role="img">',
            f'<title>{escape(label)}</title>',
            f'<desc>{escape(description)}</desc>',
            '<rect width="1104" height="416" fill="white"/>',
            '<g font-family="DejaVu Sans, Arial, sans-serif">',
        ]

    def finish(self):
        return "\n".join(self.rows + ["</g>", "</svg>", ""])

    def text(self, x, y, title, ink=GRAY, size=25, anchor="middle", bold=False):
        weight = "700" if bold else "400"
        self.rows.append(
            f'<text x="{x:.1f}" y="{y:.1f}" text-anchor="{anchor}" fill="{ink}" '
            f'font-size="{size}" font-weight="{weight}">{escape(str(title))}</text>'
        )

    def path(self, points, ink=TEAL, width=5.5, dash="none"):
        commands = " L".join(f"{x:.2f},{y:.2f}" for x, y in points)
        self.rows.append(
            f'<path d="M{commands}" fill="none" stroke="{ink}" stroke-width="{width}" '
            f'stroke-linecap="round" stroke-linejoin="round" stroke-dasharray="{dash}"/>'
        )

    def dot(self, x, y, c=TEAL, r=7, hollow=False):
        fill = WHITE if hollow else c
        self.rows.append(
            f'<circle cx="{x:.2f}" cy="{y:.2f}" r="{r}" fill="{fill}" stroke="{c}" stroke-width="3"/>'
        )


class Axis:
    def __init__(self, plot, side, box, xticks, yticks, ylabel, xlabel, band=None):
        self.g = plot
        a, b, c, d = box
        self.x = lambda u: 67 + side*552 + (u-a)/(b-a)*425
        self.y = lambda v: 343 - (v-c)/(d-c)*268
        self.a, self.b = a, b
        left, right = self.x(a), self.x(b)
        plot.text(left-42, 39, "AB"[side], INK, 31, "start", True)
        plot.text(left+10, 39, ylabel, INK, 27, "start")
        plot.text(right+36, 390, xlabel, INK, 26, "middle")
        if band:
            x0, x1 = map(self.x, band)
            plot.rows.append(
                f'<rect x="{x0:.2f}" y="75" width="{x1-x0:.2f}" height="268" fill="{PANEL}"/>'
            )
        for v in yticks:
            z = self.y(v)
            if v > c:
                plot.path([(left, z), (right, z)], GRID, 2)
            plot.text(left-12, z+8, f"{v:g}", GRAY, 23, "end")
        plot.path([(left, self.y(d)), (left, self.y(c)), (right, self.y(c))], GRAY, 2.5)
        for v in xticks:
            x = self.x(v)
            plot.path([(x, 343), (x, 350)], GRAY, 2.5)
            plot.text(x, 385, str(v).replace("-", "−"), GRAY, 24)

    def curve(self, f, ink=TEAL, dash="none", width=5.5):
        pts = []
        for i in range(241):
            x = self.a+(self.b-self.a)*i/240
            pts.append((self.x(x), self.y(f(x))))
        self.g.path(pts, ink, width, dash)

    def label(self, x, y, s, ink=INK, anchor="middle"):
        self.g.text(self.x(x), self.y(y)+8, s, ink, 26, anchor, True)

    def discrete(self, points, ink, hollow=False, dash="none"):
        pts = [(self.x(x), self.y(y)) for x, y in points]
        self.g.path(pts, ink, 4, dash)
        for x, y in pts:
            self.g.dot(x, y, ink, 6, hollow)


def information():
    p = Plot("Two scores and a physical label",
             "The two fractions cross at unit cost. Increasing the common weight "
             "decreases distinguishability and the source level.")
    a = Axis(p, 0, (0, 4, 0, 1), range(5), [0, .5, 1], "S/I, O/I", "D")
    a.curve(lambda x: 1/(1+x))
    a.curve(lambda x: x/(1+x), AMBER, "10 10")
    p.dot(a.x(1), a.y(.5), INK, 5)
    a.label(3.6, .13, "S", TEAL)
    a.label(3.6, .89, "O", AMBER)
    b = Axis(p, 1, (0, 1, 0, 1), [0, .5, 1], [0, .5, 1], "2I,  (M − b − 29g) / 24g", "p")
    b.curve(lambda x: 1-x*x)
    b.curve(lambda x: 1-x, AMBER, "10 10")
    b.label(.67, .76, "2I", TEAL)
    b.label(.25, .40, "1 − p", AMBER)
    p.dot(b.x(.5), b.y(.75))
    p.dot(b.x(.5), b.y(.5), AMBER, hollow=True)
    return p.finish()


def range_test():
    p = Plot("Two ways to protect a record",
             "Partial sums of reciprocal profiles and optical gaps. The two delays "
             "can be largest on different links, so one must sum the pointwise maximum.")
    a = Axis(p, 0, (0, 9, 0, 7), [0, 3, 6, 9], [0, 2, 4, 6], "Σ 1/Wᵢ   (i < 2ᵏ)", "k")
    a.discrete([(k, sum(1/i for i in range(1, 2**k+1))) for k in range(10)], TEAL)
    a.discrete([(k, sum(1/i**2 for i in range(1, 2**k+1))) for k in range(10)], AMBER, True)
    a.label(5.6, 6.5, "i + 1", TEAL)
    a.label(6, .71, "(i + 1)²", AMBER)
    b = Axis(p, 1, (-.5, 8.5, 0, 2.25), range(9), [0, 1, 2], "dᵢ,  r/Wᵢ", "i")
    for j in range(9):
        x = b.x(j)
        for dx, h, c in [(-7, .5 if j % 2 else 2, TEAL), (7, 2 if j % 2 else .5, AMBER)]:
            p.path([(x+dx, b.y(0)), (x+dx, b.y(h))], c, 9)
    return p.finish()


def pulse():
    p = Plot("A timed exchange with a silent first half",
             "The action increases smoothly from zero to pi over two after the "
             "light signal arrives. The total variance is sixteen times the device variance.")
    a = Axis(p, 0, (0, 2, 0, 1), [0, .5, 1, 1.5, 2], [0, .5, 1], "2A/π, f/π", "τ", (0, 1))
    def f(t):
        q = max(t-1, 0)
        return 3*q*(1-q)
    def area(t):
        q = max(t-1, 0)
        return 3*q*q - 2*q**3
    a.curve(area)
    a.curve(f, AMBER, "12 9")
    p.path([(a.x(.5), 338), (a.x(.5), 130)], BLUE, 2.5, "6 8")
    a.label(.5, .9, "τ = 1/2", BLUE)
    a.label(1.25, .83, "f/π", AMBER)
    a.label(1.48, .12, "2A/π", TEAL)
    b = Axis(p, 1, (1, 2, 0, 1), [1, 1.5, 2], [0, .5, 1], "Var / Var(max)", "τ")
    for k, c, dash in [(1, TEAL, "none"), (4, BLUE, "12 8"), (16, AMBER, "3 6")]:
        b.curve(lambda t: (f(t)/.75)**2/k, c, dash)
    b.label(1.5, .61, "H, Z", TEAL)
    b.label(1.5, .35, "C", BLUE)
    b.label(1.5, .145, "D, K", AMBER)
    return p.finish()


def clocks():
    p = Plot("The same exchanges on two time scales",
             "The ordinary cylinder takes two time units per link. On the exponential "
             "end the accumulation time is four. Solid segments give the active half.")
    for side in range(2):
        hi = 12 if not side else 4.5
        a = Axis(p, side, (0, 6, 0, hi), range(7),
                 range(0, 13, 3) if not side else range(5),
                 "t     N = 1" if not side else "t     N = exp(x)", "i")
        stamp = (lambda k: 4*(1-2**(-k))) if side else (lambda k: 2*k)
        if side:
            p.path([(a.x(0), a.y(4)), (a.x(6), a.y(4))], AMBER, 3, "9 8")
        for i in range(6):
            t0, t1 = stamp(i), stamp(i+1)
            mid = (t0+t1)/2
            p.path([(a.x(i), a.y(t0)), (a.x(i+.5), a.y(mid))], GRAY, 4, "5 7")
            p.path([(a.x(i+.5), a.y(mid)), (a.x(i+1), a.y(t1))], TEAL, 7)
        for i in range(7):
            p.dot(a.x(i), a.y(stamp(i)), TEAL, 5)
        if side:
            a.label(3.65, 1.53, "4(1 − 2⁻ⁱ)", INK)
        else:
            a.label(4.45, 4.55, "2i", INK)
    return p.finish()


def branch():
    p = Plot("Two continuations through rest",
             "The expanding and contracting solutions agree with the stationary "
             "solution on opposite half-lines. The load need not be constant.")
    for j in range(2):
        a = Axis(p, j, (-4, 4, .75, [2, 4][j]), [-4, -2, 0, 2, 4],
                 [1, 1.5, 2] if not j else [1, 2, 3, 4],
                 "a" if not j else "E / (3V₀)", "t")
        for d, ink, dash in ((-1, BLUE, "12 9"), (1, TEAL, "none")):
            def value(t):
                q = max(d*t/4, 0)
                return (1+q**4)*(1+q**6 if j else 1)
            a.curve(value, ink, dash, 6)
        a.curve(lambda t: 1, AMBER, "2 7", 4)
        p.dot(a.x(0), a.y(1), AMBER, 6)
        a.label(-1.99, [1.68, 3.37][j], "−1", BLUE)
        a.label(1.99, [1.68, 3.37][j], "+1", TEAL)
    return p.finish()


def gravity():
    p = Plot("Separating the energy calibration from the state readout",
             "The isotropic datum cannot select kappa. The triaxial datum partially "
             "lifts the degeneracy. Increasing kappa suppresses the shear term.")
    a = Axis(p, 0, (0, 20, 0, 5), [0, 5, 10, 15, 20], [0, 2, 4],
             "(E − M) / M    (%)", "κ")
    a.curve(lambda k: 100*(sqrt((11+k)**2+52/5)-11-k)/11)
    a.curve(lambda k: 0, AMBER, "9 9")
    a.label(10, 3.5, "h = (1, 2, 3)", TEAL)
    a.label(10, .6, "v = 0", AMBER)
    b = Axis(p, 1, (0, 40, -2, 1), [0, 10, 20, 30, 40], [-2, -1, 0, 1],
             "E − M,   dE/dt − dM/dt", "κ")
    def difference(k):
        d = sqrt((11+k)**2+52/5)
        # V' = 6, Q' = M' - 66. The excess derivative follows from
        # E'(0)E(0) = -61029/250 at k = 0.
        qd = -987/50 - 66
        return 6*(d-k) + (-61029/250 - 6*(657/5) + k*qd)/d + 987/50
    b.curve(lambda k: sqrt((11+k)**2+52/5)-11-k)
    b.curve(difference, AMBER, "12 8")
    return p.finish()


FIGURES = {"gains": information, "range": range_test, "ramp": pulse,
           "clocks": clocks, "fork": branch, "shear": gravity}


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true")
    args = parser.parse_args()
    for key, draw in FIGURES.items():
        path = ROOT / ("control-" + key + ".svg")
        data = draw().encode("utf-8")
        if args.check:
            if path.read_bytes() != data:
                raise ValueError("Plot mismatch in " + path.name)
        else:
            path.write_bytes(data)
        print(path.name, len(data), "bytes")


if __name__ == "__main__":
    main()
