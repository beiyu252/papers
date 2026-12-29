"""Generate the nine analytic figures of the calibration supplement.

Run with --check to verify the exact committed bytes.
Only the Python standard library and control_plot.py are needed.
"""
from argparse import ArgumentParser
from math import atan, cos, exp, hypot, log, log1p, pi, sin, sqrt, asinh
from pathlib import Path

from control_plot import AMBER, BLUE, INK, TEAL, Axis, Plot


ROOT = Path(__file__).resolve().parent


def phase():
    p = Plot("Phases and the normalized reference detector",
             "Two phases move toward pi. The one-rod gap closes while "
             "the three-reference reading remains positive at every finite time.")

    def z(t, k):
        return 2*atan(k*exp(t/2))

    a = Axis(p, 0, (-6, 10, 0, 1.1), [-6, -2, 2, 6, 10], [0, .5, 1],
             "z / π", "t")
    a.curve(lambda t: z(t, 1)/pi)
    a.curve(lambda t: z(t, 2)/pi, AMBER, "14 8")
    a.label(-3.8, .43, "2", AMBER)
    a.label(.55, .34, "1", TEAL)
    b = Axis(p, 1, (-6, 10, 0, .8), [-6, -2, 2, 6, 10], [0, .4, .8],
             "Δz,   10d", "t")
    b.curve(lambda t: z(t, 2)-z(t, 1))
    b.curve(lambda t: 5*(1-3/sqrt(10)), AMBER, "14 8")
    b.label(4.3, .38, "10d", AMBER)
    b.label(1.6, .65, "Δz", TEAL)
    return p.finish()


def code():
    p = Plot("Weighted preparation and source spectroscopy",
             "The overlap and optimal gain are read independently of "
             "the normal source. The horizontal variable is the dark fraction d.")
    a = Axis(p, 0, (0, 1, 0, 1.01), [0, .5, 1], [0, .5, 1], "p,   I", "d")
    a.curve(lambda d: 1-d/2)
    a.curve(lambda d: d/2-d*d/8, AMBER, "14 8")
    a.label(.67, .83, "p", TEAL)
    a.label(.36, .29, "I", AMBER)
    b = Axis(p, 1, (0, 1, 28, 42), [0, .5, 1], [29, 35, 41], "(M − b) / g", "d")
    b.curve(lambda d: 29+12*d)
    b.curve(lambda d: 35, BLUE, "3 9")
    p.dot(b.x(.5), b.y(35), INK)
    b.label(.3, 37, "d = ½", BLUE)
    return p.finish()


def scan():
    p = Plot("Visible and unreachable remote flashes",
             "The order share at the first lit even site and weighted "
             "averages with geometric detector weights on the even sites.")

    def share(n, j):
        def primitive(x):
            return (x*hypot(x, 1)+asinh(x))/2
        f = 2**(n-1)/(primitive(j+1)-primitive(j))
        q = log(3/8)+(2-j)*log(4)
        m = 2*log(.4*f)+log1p(-exp(q))-q
        return 1/(1+exp(-m))

    def mean(m, r):
        n = 2*m+2
        j = 2**(n-1)
        return sum((1-r)*r**(l-1)*share(n, 2*l) for l in range(j, 4097))

    a = Axis(p, 0, (0, 5, 0, 1.06), range(6), [0, .5, 1], "O / I", "m")
    a.discrete([(m, share(2*m+2, 2**(2*m+2))) for m in range(6)], TEAL)
    a.discrete([(m, mean(m, .92)) for m in range(6)], AMBER, True, "14 9")
    a.label(3.6, .89, "j = 2ⁿ", TEAL)
    a.label(2.8, .34, "r = 0.92", AMBER)
    b = Axis(p, 1, (0, 5, 0, 1.06), range(6), [0, .5, 1], "P ( j ≥ 2ⁿ )", "m")
    for r, color, style in [(.92, AMBER, "14 8"), (.985, TEAL, "none")]:
        b.discrete([(m, r**(2**(2*m+1)-1)) for m in range(6)],
                   color, r == .92, style)
    b.label(3.8, .53, "0.985", TEAL)
    b.label(.7, .21, "0.92", AMBER)
    return p.finish()


def balance():
    p = Plot("Selecting the balance by doubling its loads",
             "One load ratio suffices to estimate the bias. A second "
             "measurement independently tests scale invariance.")
    a = Axis(p, 0, (.5, 4, .5, 5.2), [.5, 1, 2, 3, 4], [1, 3, 5], "R(r)", "r")
    for k, color, style in [(2, TEAL, "none"), (1, AMBER, "14 8"), (0, BLUE, "3 9")]:
        a.curve(lambda r: 1+k/r, color, style)
        for r in (1, 2):
            p.dot(a.x(r), a.y(1+k/r), color)
    a.label(1.8, 3.4, "κ = 2", TEAL)
    a.label(2.6, 2.47, "1", AMBER)
    a.label(3.6, .7, "0", BLUE)
    b = Axis(p, 1, (0, 4, 0, 2.2), range(5), [0, 1, 2], "R(1) − R(2)", "κ")
    b.curve(lambda k: k/2)
    p.dot(b.x(0), b.y(0), INK)
    b.label(.69, .92, "κ / 2", TEAL)
    return p.finish()


def power():
    p = Plot("One initial event and three pressure laws",
             "All normalized energies equal one initially. Their slopes "
             "have all three signs despite the same initial expansion.")
    a = Axis(p, 0, (0, 1, .8, 3.2), [0, .5, 1], [1, 2, 3], "a", "t")
    b = Axis(p, 1, (0, 1, 0, 3.2), [0, .5, 1], [0, 1, 2, 3], "E / 12", "t")
    for k, ink, style in [(1, TEAL, "none"), (0, BLUE, "3 9"), (-1, AMBER, "14 8")]:
        a.curve(lambda t: (1+(3-k)*t)**(2/(3-k)), ink, style)
        b.curve(lambda t: (1+(3-k)*t)**(2*k/(3-k)), ink, style)
    a.label(.48, 2.45, "k = 1", TEAL)
    a.label(.79, 1.62, "−1", AMBER)
    b.label(.55, 2.67, "1", TEAL)
    b.label(.78, 1.37, "0", BLUE)
    b.label(.63, .22, "−1", AMBER)
    p.dot(b.x(0), b.y(1), INK)
    return p.finish()


def levels():
    p = Plot("Matching ruler data with different materials",
             "The two axial lengths meet tangentially. Source and shear "
             "loads agree at the common event despite different pressure responses.")
    a = Axis(p, 0, (.6, 1.6, .4, 2.6), [.6, 1, 1.4], [.5, 1, 1.5, 2, 2.5], "c", "u")
    a.curve(lambda u: u)
    a.curve(lambda u: (3+u**4)/4, AMBER, "14 8")
    p.dot(a.x(1), a.y(1), INK)
    a.label(1.38, 2.18, "λ = 1", AMBER)
    a.label(1.5, 1.15, "0", TEAL)
    b = Axis(p, 1, (.6, 1.6, .4, 1.8), [.6, 1, 1.4], [.5, 1, 1.5], "M", "u")
    b.curve(lambda u: 8/(9*u))
    b.curve(lambda u: 1/(3*u*u)+5*u*u/9, AMBER, "14 8")
    p.dot(b.x(1), b.y(8/9), INK)
    b.label(1.24, 1.4, "1", AMBER)
    b.label(1.48, .78, "0", TEAL)
    return p.finish()


def shear():
    p = Plot("Nonlinear contribution to the total work",
             "Both critical materials have the same energy and source "
             "at u equal to one. Different stress responses select which slope vanishes.")
    for i, l in enumerate([2/3, 7/9]):
        a = Axis(p, i, (.86, 1.14, .87, .98), [.9, 1, 1.1], [.88, .92, .96],
                 "E,   M   (λ = "+("2/3" if i == 0 else "7/9")+")", "u")

        def mass(u):
            return (1-l)*8/(9*u)+l*(1/(3*u*u)+5*u*u/9)

        def energy(u):
            d = 2*(1-l+l*u**3)/(9*u)-4*((1-l)*u+l*(3+u**4)/4)/(9*u*u)
            return hypot(mass(u), 2*d/sqrt(5))

        a.curve(energy)
        a.curve(mass, AMBER, "14 8")
        p.dot(a.x(1), a.y(energy(1)), TEAL)
        p.dot(a.x(1), a.y(mass(1)), AMBER)
        a.label(.99, .941, "E", TEAL)
        a.label(.99, .876, "M", AMBER)
    return p.finish()


def slopes():
    p = Plot("Two distinct cancellations at one event",
             "The material derivative vanishes at two thirds. "
             "The derivative of squared work vanishes at seven ninths.")
    a = Axis(p, 0, (0, 1, -.62, .25), [0, .5, 1], [-.6, -.3, 0], "DM,   D(E²)", "λ")
    a.curve(lambda l: 0, BLUE, "3 9")
    a.curve(lambda l: 4*(3*l-2)/27, AMBER, "14 8")
    a.curve(lambda l: 32*(9*l-7)/405)
    a.label(.21, -.06, "DM", AMBER)
    a.label(.5, -.49, "D(E²)", TEAL)
    b = Axis(p, 1, (.625, .825, -.13, .13), [.65, .725, .8], [-.1, 0, .1], "DM,   D(E²)", "λ")
    b.curve(lambda l: 0, BLUE, "3 9")
    b.curve(lambda l: 4*(3*l-2)/27, AMBER, "14 8")
    b.curve(lambda l: 32*(9*l-7)/405)
    b.label(.662, .055, "2/3", AMBER)
    b.label(.782, -.046, "7/9", TEAL)
    for ax in (a, b):
        p.dot(ax.x(2/3), ax.y(0), AMBER)
        p.dot(ax.x(7/9), ax.y(0), TEAL)
    return p.finish()


def slices():
    p = Plot("Two measurements on tilted compact slices",
             "The graph moves in one static solution. Normalized proper volume "
             "changes while the current with the original time direction stays fixed.")
    a = Axis(p, 0, (0, 2, -.12, 1.12), [0, 1, 2], [0, .5, 1], "t / π", "x/π")
    for t, ink, style in [(0, BLUE, "3 9"), (.5, TEAL, "none"), (1, BLUE, "3 9")]:
        a.curve(lambda x: t+sin(pi*t)*sin(pi*x)/(2*pi), ink, style)
    a.label(.58, .42, "s = π/2", TEAL)
    b = Axis(p, 1, (0, 2, .86, 1.02), [0, 1, 2], [.875, .94, 1], "E / E₀,   Q / Q₀", "s/π")

    def ratio(s):
        return sum(sqrt(1-(sin(s*pi)*cos((i+.5)*pi/128)/2)**2)
                   for i in range(256))/256

    b.curve(lambda s: 1, AMBER, "14 8")
    b.curve(ratio)
    b.label(.48, .966, "Q", AMBER)
    b.label(1.46, .895, "E", TEAL)
    return p.finish()


FIGURES = {
    "phase": phase, "code": code, "scan": scan, "balance": balance,
    "power": power, "levels": levels, "shear": shear, "slopes": slopes,
    "slice": slices,
}


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true")
    args = parser.parse_args()
    for name, draw in FIGURES.items():
        path = ROOT / ("calibration-" + name + ".svg")
        data = draw().encode("utf-8")
        if args.check:
            if path.read_bytes() != data:
                raise ValueError("Plot mismatch in " + path.name)
        else:
            path.write_bytes(data)
        print(path.name, len(data), "bytes")


if __name__ == "__main__":
    main()
