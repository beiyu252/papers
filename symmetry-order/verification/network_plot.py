"""Regenerate the network paper's analytic illustrations.

Use --check for a byte comparison with the committed SVG files.
The renderer in control_plot.py uses the standard library only.
"""
from argparse import ArgumentParser
from math import acos, acosh, asinh, atan, cos, exp, hypot, log2, pi, sin, sqrt
from pathlib import Path

from control_plot import AMBER, BLUE, INK, TEAL, Axis, Plot


ROOT = Path(__file__).resolve().parent


def pointer():
    p = Plot("Clocks with diminishing contrast",
             "An unbiased saturated contact with vanishing direct device cost. "
             "A shrinking contrast allows larger rates, but the shear assay fails.")
    a = Axis(p, 0, (0, 1, 0, 2.1), [0, .5, 1], [0, 1, 2], "M / |f|,  μ / (2|f|)", "δ")
    a.curve(lambda d: d)
    a.curve(lambda d: 2-d, AMBER, "14 9")
    a.label(.44, .21, "M", TEAL)
    a.label(.4, 1.86, "μ / 2", AMBER)
    p.dot(a.x(1), a.y(1), INK)
    b = Axis(p, 1, (0, 8, 0, 10), range(0, 9, 2), [0, 2, 4, 6, 8, 10],
             "log₂ |f|,   t / t*", "n")
    b.discrete([(n, n+1) for n in range(9)], TEAL)
    b.discrete([(n, 1-2**(-n)) for n in range(9)], AMBER, True, "9 6")
    b.label(3.4, 6.5, "log₂ |f|", TEAL)
    b.label(6.7, 2.0, "t / t*", AMBER)
    return p.finish()


def transit():
    p = Plot("Proper delays and a finite optical end",
             "The causal reachable region depends on delay accumulated "
             "along a walk, not on the shortest single edge.")
    a = Axis(p, 0, (0, 10, 0, 8), [0, 2, 4, 6, 8, 10], [0, 2, 4, 6, 8],
             "d(0, 2ⁿ)", "n")
    a.discrete([(n, sum(1/i for i in range(1, 2**n+1))) for n in range(11)], TEAL)
    a.discrete([(n, 1-2**(-2**n)) for n in range(11)], AMBER, True, "14 8")
    a.label(6, 6.1, "1 / j", TEAL)
    a.label(6.8, 2.0, "2⁻ʲ", AMBER)
    b = Axis(p, 1, (0, 5, 0, 6), [0, 1, 2, 3, 4, 5], [0, 2, 4, 6],
             "∫ dx / N", "z")
    b.curve(lambda z: acos(exp(-z)), AMBER, "14 8")
    b.curve(lambda z: sqrt(2*z))
    b.curve(lambda z: acosh(exp(z)), BLUE, "3 9")
    b.label(4.2, 1.05, "q = 0", AMBER)
    b.label(4.1, 2.34, "q = 2", TEAL)
    b.label(3.0, 4.5, "q = 4", BLUE)
    return p.finish()


def material():
    p = Plot("Clock and pressure in the normalized family",
             "For exponent four the exact lapse and pressure are shown "
             "at two central gradients. Larger outward slopes compress the pressure.")
    for panel, (top, ticks, lab) in enumerate([(7, [0, 1, 3, 5, 7], "N"), (1, [0, .5, 1], "P")]):
        a = Axis(p, panel, (0, 4, 0, top), range(5), ticks, lab, "x")
        for s, color, style in [(0, TEAL, "none"), (1, AMBER, "14 9")]:
            a.curve(lambda x: (1+2*s*x+(1+s*s)*x*x)**(.5 if panel == 0 else -2),
                    color, style)
    p.text(372, 117, "s = 1", AMBER, 26, "middle", True)
    p.text(390, 264, "s = 0", TEAL, 26, "middle", True)
    p.text(758, 198, "s = 0", TEAL, 26, "middle", True)
    p.text(699, 328, "s = 1", AMBER, 26, "middle", True)
    return p.finish()


def merging():
    p = Plot("Smooth merger in an incompletely specified material",
             "Center displacement and speed of the moving solution "
             "vanish on the final interval. The scalar defect is evaluated one "
             "unit to the right of the center.")

    def offset(t):
        return exp(1/(t+1))/4 if t < -1 else 0

    def speed(t):
        return offset(t)/(t+1)**2 if t < -1 else 0

    a = Axis(p, 0, (-4, 0, 0, .2), [-4, -3, -2, -1, 0], [0, .1, .2],
             "a,  |a′|", "t", (-1, 0))
    a.curve(offset)
    a.curve(speed, AMBER, "12 7")
    a.label(-2.65, .167, "a", TEAL)
    a.label(-2.6, .088, "|a′|", AMBER)
    b = Axis(p, 1, (-4, 0, 0, 2.5), [-4, -3, -2, -1, 0], [0, 1, 2],
             "1000 Δ", "t", (-1, 0))
    b.curve(lambda t: 1000*speed(t)**2/8)
    b.curve(lambda t: 0, AMBER, "13 9", 3.6)
    p.dot(b.x(-2), b.y(1000*speed(-2)**2/8))
    return p.finish()


def servo():
    p = Plot("The local current measurement",
             "Two output populations and their difference for a unit "
             "phase scan. The slope stays below the signal speed.")
    a = Axis(p, 0, (-1, 1, 0, 1), [-1, -.5, 0, .5, 1], [0, .5, 1], "p+,  p−", "u")
    a.curve(lambda u: 5/8+sin(pi*u)/4)
    a.curve(lambda u: 3/8-sin(pi*u)/4, AMBER, "14 8")
    a.label(.5, .725, "p+", TEAL)
    a.label(-.5, .765, "p−", AMBER)
    b = Axis(p, 1, (-1, 1, -1, 1), [-1, -.5, 0, .5, 1], [-1, 0, 1],
             "F,   ∂F / ∂z", "u")
    b.curve(lambda u: 1/4+sin(pi*u)/2)
    b.curve(lambda u: cos(pi*u)/2, AMBER, "14 8")
    b.label(.55, .48, "F", TEAL)
    b.label(0, -.20, "∂F / ∂z", AMBER)
    return p.finish()


def mirror():
    p = Plot("Reflection and quantum load",
             "The two supported geometric histories begin on a common "
             "reflection orbit. Distinct absolute readings release a score "
             "whose allocation depends on the measured load.")
    a = Axis(p, 0, (0, 1, -1, 2), [0, .5, 1], [-1, 0, 1, 2],
             "2a / π", "τ")
    a.curve(lambda t: t-1)
    a.curve(lambda t: t+1, AMBER, "14 9")
    a.curve(lambda t: 1-t, BLUE, "3 9")
    p.dot(a.x(0), a.y(1), AMBER)
    p.dot(a.x(0), a.y(-1), TEAL)
    a.label(.7, 1.34, "b", AMBER)
    a.label(.48, .92, "|a|", BLUE)
    a.label(.71, -.65, "a", TEAL)
    b = Axis(p, 1, (0, 3, 0, .5), [0, 1, 2, 3], [0, .25, .5],
             "S,   O", "m")
    b.curve(lambda m: .5/(1+m))
    b.curve(lambda m: .5*m/(1+m), AMBER, "14 8")
    b.label(2.6, .09, "S", TEAL)
    b.label(2.6, .423, "O", AMBER)
    return p.finish()


def fluctuations():
    p = Plot("The moving detector",
             "Shown at the first tick on even active bonds. Mean source stays "
             "fixed. The second moment grows, although each fixed link goes quiet.")

    def anti(x):
        return (x*hypot(x, 1)+asinh(x))/2

    def noise(j):
        f = 1/(2*(anti(j+1)-anti(j)))
        z = (3/8)*4.0**(2-j)
        return (.4*f)**2*(1-z)/z

    a = Axis(p, 0, (2, 24, 0, 32), [2, 8, 16, 24], [0, 8, 16, 24, 32],
             "log₂ (1 + m)", "j")
    a.discrete([(j, log2(1+noise(j))) for j in range(2, 25, 2)], TEAL)
    b = Axis(p, 1, (2, 24, 0, 1), [2, 8, 16, 24], [0, .5, 1],
             "S / I,   O / I", "j")
    b.discrete([(j, 1/(1+noise(j))) for j in range(2, 25, 2)], TEAL)
    b.discrete([(j, noise(j)/(1+noise(j))) for j in range(2, 25, 2)], AMBER, True, "12 8")
    b.label(18, .15, "S / I", TEAL)
    b.label(18, .85, "O / I", AMBER)
    return p.finish()


def decoder():
    p = Plot("Incomplete quantum interface",
             "Full and diagonal scores of two rays with overlap r. The source "
             "prediction error is bounded by the two-vector residual.")
    a = Axis(p, 0, (0, 1, 0, .5), [0, .5, 1], [0, .25, .5], "I", "r")
    a.curve(lambda r: (1-r*r)/2)
    a.curve(lambda r: (1-r*r)/(2*(1+r*r)), AMBER, "14 8")
    a.label(.59, .405, "I", TEAL)
    a.label(.50, .19, "I′", AMBER)
    b = Axis(p, 1, (0, 1, 0, .45), [0, .5, 1], [0, .2, .4],
             "ΔM / (24g),   √(ε / 2)", "r")
    b.curve(lambda r: r*(sqrt(2/(1+r*r))-1))
    b.curve(lambda r: r*sqrt((1-r*r)/(1+r*r)), AMBER, "14 8")
    b.label(.53, .075, "ΔM / (24g)", TEAL)
    b.label(.52, .275, "√(ε / 2)", AMBER)
    return p.finish()


def work():
    p = Plot("Absolute stroke and the force calibration",
             "The standard with κ equal to one is decomposed into two components. "
             "Measuring only a normal stroke leaves an anisotropic ambiguity.")
    a = Axis(p, 0, (0, 4, 0, 1), range(5), [0, .5, 1], "X,   Y   (κ = 1)", "s")
    a.curve(lambda s: 2/hypot(2, s))
    a.curve(lambda s: s/hypot(2, s), AMBER, "14 8")
    a.label(3.5, .65, "X", TEAL)
    a.label(1, .30, "Y", AMBER)
    b = Axis(p, 1, (0, 4, 0, 4.5), range(5), [0, 1, 2, 3, 4], "W", "s")
    for k, color, style in [(0, TEAL, "none"), (1, AMBER, "13 8"), (4, BLUE, "3 9")]:
        b.curve(lambda s: hypot(k+1, s)-k, color, style)
    b.label(2.2, 3.18, "κ = 0", TEAL)
    b.label(2.8, .99, "κ = 4", BLUE)
    b.label(3.52, 2.71, "1", AMBER)
    return p.finish()


def directional():
    p = Plot("Directional rates at fixed trace and volume",
             "A kinematic family with H1 = H2 = r, H3 = (3 − r²)/(2r). "
             "The angular spread vanishes exactly at r = 1.")
    a = Axis(p, 0, (.5, 2, -1, 3), [.5, 1, 1.5, 2], [-1, 0, 1, 2, 3],
             "H", "r")
    a.curve(lambda r: r)
    a.curve(lambda r: (3-r*r)/(2*r), AMBER, "14 8")
    a.label(1.65, 2.25, "1, 2", TEAL)
    a.label(.88, 2.38, "3", AMBER)
    b = Axis(p, 1, (.5, 2, 0, 2.2), [.5, 1, 1.5, 2], [0, 1, 2],
             "E − M", "r")
    for k, color, style in [(0, TEAL, "none"), (2, AMBER, "14 8")]:
        b.curve(lambda r: sqrt((k+3)**2+9*(r*r-1)**2/5)-k-3, color, style)
    b.label(1.66, 1.52, "κ = 0", TEAL)
    b.label(1.86, .49, "2", AMBER)
    p.dot(b.x(1), b.y(0))
    return p.finish()


def tails():
    p = Plot("Finite population with infinite total work",
             "Centered windows of half width R. The clock population settles at "
             "π/2 per angular factor. Work per measured unit length stays positive.")
    a = Axis(p, 0, (0, 6, 0, 1.8), range(0, 7, 2), [0, .5, 1, 1.5],
             "∫ P dx", "R")
    a.curve(lambda r: pi/2, AMBER, "13 8", 3.5)
    a.curve(lambda r: atan(r)+r/(1+r*r))
    a.label(4, 1.31, "π / 2", AMBER)
    b = Axis(p, 1, (0, 6, 0, 12), range(0, 7, 2), range(0, 13, 3), "E / C", "R")
    b.curve(lambda r: 2*r)
    b.label(3.4, 8.7, "2R", TEAL)
    return p.finish()


FIGURES = {
    "pointer": pointer, "transit": transit, "material": material, "merger": merging,
    "servo": servo, "mirror": mirror, "noise": fluctuations, "decoder": decoder,
    "work": work, "axes": directional, "tails": tails,
}


def main():
    parser = ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true")
    args = parser.parse_args()
    for name, draw in FIGURES.items():
        path = ROOT / ("network-" + name + ".svg")
        data = draw().encode("utf-8")
        if args.check:
            if path.read_bytes() != data:
                raise ValueError("Plot mismatch in " + path.name)
        else:
            path.write_bytes(data)
        print(path.name, len(data), "bytes")


if __name__ == "__main__":
    main()
