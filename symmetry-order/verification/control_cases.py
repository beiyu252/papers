"""Independent exact tests for the control, propagation and gravity formulas.

These are finite computations. Only the accompanying Lean proofs are
used for the infinite-volume claims. Run with Python and SymPy.
"""

from collections import Counter
from fractions import Fraction

import sympy as sp

from check_channel import require


def calculations():
    tests = Counter()
    controls = Counter()

    def zero(part, x):
        for e in list(x) if isinstance(x, sp.MatrixBase) else [x]:
            require(sp.cancel(sp.expand(e)) == 0, f"{part} failed on {e}")
            tests[part] += 1

    def check(part, condition):
        require(bool(condition), f"{part} failed")
        tests[part] += 1

    def negative(part, condition):
        require(bool(condition), f"Negative control missed in {part}")
        controls[part] += 1

    def square(a):
        return a.H * a

    def mean(p, a):
        return sp.expand((p.H * a * p)[0] / p.dot(p, hermitian=True))

    def cov(p, a, b):
        return mean(p, (a * b + b * a) / 2) - mean(p, a) * mean(p, b)

    # Noncommuting sources. Neither factorization nor a classical
    # probability distribution over simultaneous stresses is used.
    ii = sp.I
    one = sp.eye(2)
    z = sp.diag(1, -1)
    x = sp.Matrix([[0, 1], [1, 0]])
    y = sp.Matrix([[0, -ii], [ii, 0]])
    states = [
        sp.Matrix(u) for u in ((1, 0), (0, 1), (1, ii), (1, 2 - ii), (3, 4))
    ]
    for n in (1, 2, 5):
        d = x + n * ii * z
        c = ii * y - (n + 1) * z / 3
        k = one + ii * x / n
        for B in (z, x, y, (3 * x + 4 * z) / 5):
            zero("reflection", B - B.H)
            zero("reflection", B * B - one)
            for u in (0, sp.Rational(1, 3), 1, 4):
                T = [square(d), square(c), (1 + u) ** 2 * square(k),
                     c.H * B * k + k.H * B * c]
                actual = sum(T, sp.zeros(2))
                direct = square(d) + square(c + B * k) + u * (u + 2) * square(k)
                zero("common response", actual - direct)
                low = square(d) + square(c + k) + u * (u + 2) * square(k)
                high = square(d) + square(c - k) + u * (u + 2) * square(k)
                for p in states:
                    f = (mean(p, high) - mean(p, low)) / 2
                    zero("test pair", f + mean(p, c.H * k + k.H * c))
                    slack = mean(p, actual) - mean(p, T[0]) - u * abs(f)
                    check("noncommuting bound", slack >= 0)
                # Independently invert the readout of the optimized score.
                p = states[-2]
                ref = sp.Rational(2, 5)
                field = x - y / 3
                residual = sp.Rational(3, 7)

                def decode(a, l, t):
                    loss = mean(p, square(field + a * one + l * t)) + residual
                    t0 = 1 / (1 + loss)
                    s = ref * (2 * t0 - t0**2 - loss * t0**2)
                    t1 = loss * t0
                    o = ref * (2 * t1 - t1**2 - loss * t0**2)
                    zero("two optimizations", s + o - ref)
                    return ref / s - 1

                def first(t):
                    return sum(a * l * decode(a, l, t)
                               for a in (-1, 1) for l in (-1, 1)) / 8

                def second(t):
                    return (decode(0, 1, t) + decode(0, -1, t)) / 2 - decode(0, 0, t)

                zero("recovered stress", first(actual) - mean(p, actual))
                zero("recovered split", (first(high) - first(low)) / 2
                     + mean(p, c.H * k + k.H * c))
                a, b = T[1], T[3]
                zero("symmetrized covariance",
                     (second(a + b) - second(a) - second(b)) / 2
                     - first(a) * first(b) - cov(p, a, b))
    for u in (0, sp.Rational(1, 3), 1, 7):
        k0 = sp.Rational(7, 3)
        c0 = -(1 + u) * k0
        f = -2 * c0 * k0
        zero("sharp coefficient", (c0 + k0)**2 + u * (u + 2) * k0**2 - u * abs(f))
        negative("larger coefficient", (u + sp.Rational(1, 100)) * f >
                 (c0 + k0)**2 + u * (u + 2) * k0**2)
    for n in (1, 10, 1000):
        # B=x, p a +1 eigenvector. The physical channel still flips z.
        p = sp.Matrix([1, 1])
        actual = one + square(-n * one + x * n)
        zero("silent port without clock cost", mean(p, actual) - 1)
        zero("observable exchange", x * z * x + z)
        negative("unpriced clock", 2 * n**2 > mean(p, actual))
        negative("extra port", 4 * n**2 + 1 > mean(p, 4 * n**2 * one))

    # Explicit finite Schrödinger runs. The two preparations are orthogonal
    # phases and have identical integrated stresses at every active site.
    def exchange(dim, i):
        e = sp.eye(dim)
        edge = e[:, i] - e[:, i + 1]
        return e - edge * edge.H

    for m in (2, 3, 6, 10):
        ident = sp.eye(m + 2)
        a = ident[:, 1] - ii * ident[:, 0]
        b = ident[:, 1] + ii * ident[:, 0]
        zero("orthogonal labels", a.H * b)
        for i in range(m):
            gate = exchange(m + 2, i)
            pop = 0 if i == 0 else sp.Rational(1, 2)
            for p in (a, b):
                zero("active population", mean(p, gate) - pop)
                for c0, s0 in [(3, 4), (4, 3), (0, 5)]:
                    r = (c0 * ident + ii * s0 * gate) / 5
                    zero("partial contact", mean(r * p, gate) - pop)
            for W in (1, i + 1, 2**i, (i + 1)**2):
                root2 = sp.sympify(W) / (9 - 4 * pop)
                mass = root2 * (9 * ident - 4 * gate)
                for p in (a, b):
                    zero("same normal constraint", mean(p, mass) - W)
                    zero("stress variance", cov(p, mass, mass)
                         - 16 * root2**2 * (1 - pop**2))
                freq = 4 * root2
                h = sp.pi * (9 - 4 * pop) / (8 * W)
                zero("clock pulse", freq * h - sp.pi / 2)
            a, b = gate * a, gate * b
            A, B = a * a.H / 2, b * b.H / 2
            zero("perfect finite score", mean(a, A - B) - 1)
            zero("perfect finite score", mean(b, A - B) + 1)
            for k in range(1, i + 2):
                zero("missing coherence", (A - B)[:k, :k])
            negative("one more site", (A - B)[:i + 2, :i + 2] != sp.zeros(i + 2))
        zero("dyadic duration",
             sum(sp.pi * (9 if i == 0 else 7) / (8 * 2**i) for i in range(m))
             - sp.pi * (16 - sp.Rational(14, 2**m)) / 8)

    # Repeated visits, noncommuting neighbors and switching order.
    # The Hilbert-Schmidt bound below suffices for this rank-one score.
    # A rational rotor has |sin(theta)|=2q/(1+q²) <= theta <= 2q.
    for word in ([0, 1, 2, 3], [1, 3, 2, 0, 1, 2, 1, 3], [3, 2, 0, 1, 0, 2, 3]):
        dim = 5
        Id = sp.eye(dim)
        x0 = Id[:, 0] * Id[:, 0].H
        for sign in (1, -1):
            U = Id
            V = [Id for _ in range(5)]
            toll = [sp.S.Zero] * 4
            for j, i in enumerate(word):
                q = sp.Rational(j % 3 + 1, 8 + i)
                s, c = 2 * q / (1 + q*q), (1 - q*q) / (1 + q*q)
                r = sp.expand(c * Id + sign * ii * s * exchange(dim, i))
                U = sp.expand(r * U)
                toll[i] += 2 * s
                for n in range(5):
                    if i < n:
                        V[n] = sp.expand(r * V[n])
                    for adj in (True, False):
                        def apply(g):
                            op = g.H if adj else g
                            return sp.expand(op * x0 * op.H)
                        d = apply(U) - apply(V[n])
                        hs2 = sum(sp.expand(z.conjugate()*z) for z in d if z)
                        check("finite cut in both orders",
                              hs2 <= (toll[n]**2 if n < 4 else 0))
                for m in range(1, 5):
                    weights = [sp.Rational(1, n + 1) for n in range(m)]
                    money = sum(w * t for w, t in zip(weights, toll))
                    check("finite weighted screen", min(toll[:m]) * sum(weights) <= money)
    for n in (1, 3, 7, 20, 100, 256):
        check("linear dyadic block",
              sum(Fraction(1, i + 1) for i in range(n, 2*n)) >= Fraction(1, 2))
        check("quadratic comparison", sum(Fraction(1, (i + 1)**2)
              for i in range(n, 2*n)) < Fraction(1, n))

    # Independently realize the semiclassical two-level source.
    g, b = sp.symbols("g b", positive=True, real=True)
    ctrl = sp.diag(-3, -6) * sp.sqrt(g)
    hand = sp.diag(2, 1) * sp.sqrt(g)
    device = sp.diag(sp.sqrt(b + 16*g), sp.sqrt(b + g))
    T = [square(device), square(ctrl), 4 * square(hand),
         ctrl.H * z * hand + hand.H * z * ctrl]
    total = sum(T, sp.zeros(2))
    zero("matrix gravity source", total - (b + 41*g) * one + 12*g*z)
    zero("wired levels", square(device) + square(ctrl + hand)
         + 3*square(hand) - (b + 29*g) * one)
    zero("wired levels", square(device) + square(ctrl - hand)
         + 3*square(hand) - (b + 53*g) * one)
    for p in states:
        w = mean(p, z)
        zero("Born source", mean(p, total) - b - (41 - 12*w)*g)
        zero("signed latitude",
             (2 * (mean(p, T[0]) - b) - 17*g) / (15*g) - w)
        for r0, t0 in zip((sp.Rational(15, 2), -sp.Rational(27, 2), 6, -12, -12),
                          T + [total]):
            zero("clock noise", cov(p, t0, t0) - r0*r0*g*g*(1-w*w))
        zero("contact covariance", cov(p, T[1], T[2]) + 81*g*g*(1-w*w))
    # Work is a derivative with the preparation held fixed.
    # Test the two smooth pieces independently and match their jets at the join.
    V = 2 * sp.pi**2
    A = sp.Symbol("a", positive=True)
    gain = V * A / 20
    base = 3 * V * A * (1 + (A-1)**sp.Rational(3, 2)) - 41*gain
    U = base + 41*gain
    p0 = -sp.diff(U, A) / (3 * V * A**2)
    rho0 = U / (V * A**3)
    s = sp.Symbol("s", nonnegative=True)
    for direction in (-1, 1):
        a = 1 + s**4
        v = direction * sp.diff(a, s) / 4
        acc = direction * sp.diff(v, s) / 4
        rho, pressure = (sp.simplify(q.subs(A, a)) for q in (rho0, p0))
        zero("normal equation", a*a*rho - 3*(1 + v*v))
        zero("spatial equation", a*a*pressure + 1 + v*v + 2*a*acc)
        zero("dominant energy certificate", a*a*(rho + pressure)
             - 1 - (s*s - 1)**2 * (s*s + 2) / 2)
        zero("density jump", rho.subs(s, 0) - 3)
        zero("pressure jump", pressure.subs(s, 0) + 1)
        zero("velocity join", v.subs(s, 0))
        zero("acceleration join", acc.subs(s, 0))
        energy = U.subs(A, a)
        zero("virtual work", direction * sp.diff(energy, s) / 4 + 3 * V*a*a*v*pressure)
        angle = -24 * V / 20 * (4*direction) * (s + s**5 / 5)
        zero("autonomous phase", direction * sp.diff(angle, s) / 4 + 24*gain.subs(A, a))
        negative("missing pressure", pressure.subs(s, 1) != 0)
        negative("kinematic constancy", energy.subs(s, 1) != energy.subs(s, 0))

    # Two real preparations and the full Hermitian score, including
    # identically marked states and perfectly separated ones.
    e0, e1, e2 = (sp.eye(3)[:, i] for i in range(3))
    P = e0 * e0.H
    Q = sp.eye(3) - P
    for weight in (sp.S.Zero, sp.Rational(1, 5), sp.S.Half,
                   sp.Rational(3, 4), sp.S.One):
        uu, vv = (sp.sqrt(weight) * e0 + sp.sqrt(1-weight) * a for a in (e1, e2))
        for phase in (1, ii, (3 - 4*ii)/5):
            rot = P + phase * Q
            u, w = rot*uu, rot*vv
            zero("marked normalization", u.H * u - sp.eye(1))
            zero("clock acts on both labels", u.H*w - weight*sp.eye(1))
            H = (b + 29*g)*P + (b + 53*g)*Q
            zero("common source", mean(u, H) - mean(w, H))
            best = u*u.H - w*w.H

            def risk(test):
                return (mean(u, square(sp.eye(3) - test)) +
                        mean(w, square(sp.eye(3) + test))) / 2

            I = (1 - risk(best))/2
            zero("attained information", 2*I - 1 + weight**2)
            zero("forecast from score", mean(u, H) - b - (53-24*sp.sqrt(1-2*I))*g)
            for test in (sp.zeros(3), sp.eye(3), H.subs({b: 3, g: 1}),
                         sp.Matrix([[2, ii, 0], [-ii, 1, 1], [0, 1, 0]])/2):
                check("optimal score", risk(best) <= risk(test))
            if weight not in (0, 1):
                for arm in T:
                    X = arm[0, 0]*P + arm[1, 1]*Q
                    zero("fluctuating sector",
                         cov(u, X, X) - weight*(1-weight)*(arm[0, 0]-arm[1, 1])**2)
        # Dropping the orthogonal label changes the score even when the
        # source and every gravitational moment are the same.
        zero("indistinguishable markers", mean(uu, H) - mean(vv, H))
        if weight < 1:
            negative("unmarked pair", risk(0*P) > risk(best))

    for c0 in (29, 53):
        for direction in (-1, 1):
            phase = V*direction*((19 + c0)*(s + s**5/5)/5 +
                                 12*(s**7/7 + s**11/11))
            level = (base + c0*gain).subs(A, 1+s**4)
            zero("absolute phase", direction * sp.diff(phase, s)/4 - level)
            zero("phase join", phase.subs(s, 0))
            zero("phase slope at join", level.subs(s, 0) - V*(19+c0)/20)
    # The static half has exactly the same clock rates and radial jets at t=0.
    zero("smooth static pressure", sp.diff(3*V*A, A).subs(A, 1) - 3*V)
    for j in (1, 3, 15, 60, 100):
        r0 = sp.Rational(1, j)
        a = 1 + r0**4
        check("no force Lipschitz constant",
              (sp.diff(U, A).subs(A, a)-3*V)/(a-1) >= 9*V*j**2/2)
        negative("shared past, distinct futures", U.subs(A, a) > 3*V)

    # Independent spatial Einstein residual. Each spatial component
    # omits the expansion rate along its own axis.
    Y = sp.symbols("Y1:4", positive=True)
    h = sp.symbols("h1:4", real=True)
    p = sp.symbols("p1:4", real=True)
    theta = sum(h)
    n0 = sp.prod(Y)
    pairs = [h[i-1] * h[i-2] for i in range(3)]
    normal = sum(pairs)
    excess = sp.Rational(2, 5) * sum((pairs[i-1] - pairs[i])**2 for i in range(3))
    rates = [-theta*x0 + p0 + (normal - sum(p))/2 for x0, p0 in zip(h, p)]
    velocity = dict(zip((*Y, *h), [*(-r*s for r, s in zip(h, Y)), *rates]))

    def derivative(f):
        return sum(sp.diff(f, r)*d for r, d in velocity.items())

    for i in range(3):
        j, k = i-1, i-2
        zero("directional Einstein equations", rates[j] + rates[k] +
             h[j]**2 + h[k]**2 + h[j]*h[k] + p[i])
    zero("propagation of normal constraint",
         derivative(normal) + normal*theta + sum(r*q for r, q in zip(p, h)))
    base = sp.Rational(9, 10) + sum((i+1)*v for i, v in enumerate(Y))
    gain = sp.Rational(1, 25) + sum((i+1)*v/100 for i, v in enumerate(Y))
    a = sp.symbols("a1:4", positive=True)
    mark = sp.Symbol("w", real=True)
    M = base + (41 - 12*mark)*gain
    pressure = [n0*v*sp.diff(M, v) for v in Y]
    zero("directional work",
         derivative(M) + sum(v*c for v, c in zip(h, pressure))/n0)
    for i, r in enumerate(a):
        to_a = dict(zip(Y, [1/c for c in a]))
        zero("period response", pressure[i].subs(to_a) + r*sp.diff(M.subs(to_a), r)/sp.prod(a))
    seed = dict(zip((*Y, *h, mark), (1, 1, 1, 1, 2, 3, 0)))
    seed.update({k: v.subs(seed) for k, v in zip(p, pressure)})
    energy2 = (normal**2 + excess) / n0**2
    for f0, v0 in zip((M, normal, excess, energy2, derivative(M), derivative(energy2)/2),
                      (11, 11, '52/5', '657/5', '-987/50', '-61029/250')):
        zero("triaxial prediction", f0.subs(seed) - sp.Rational(v0))
    negative("neglecting gravity correction", M.subs(seed)**2 < energy2.subs(seed))
    for k in (0, 1, 10, 50):
        E = sp.sqrt((normal.subs(seed) + k)**2 + excess.subs(seed)) - k
        zero("anisotropic calibration", (E-11)*(E+11+2*k) - sp.Rational(52, 5))
        zero("inverse calibration", (sp.Rational(52, 5)/(E-11)-E-11)/2 - k)
        negative("different calibrations",
                 sp.sqrt((12+k)**2 + sp.Rational(52, 5))-(k+1) < E)
    # Round transverse section of unit radius. The angular pressure
    # equals zero, the extensive direction has unit tension.
    amp = sp.Symbol("l", positive=True)
    L = 3*V
    src = amp*L
    zero("cylinder axial", -sp.diff(src, amp).subs(amp, 1)/L + 1)
    zero("cylinder angular", sp.diff(src, A))
    zero("cylinder normal", src.subs(amp, 1)/L - 1)
    zero("flat vacuum cancellation", src.subs(amp, 1)/L + (-1))
    for k in (2, 5, 100, 100000):
        negative("infinite cylinders", k*L > L)

    # An inverse recovered from two forward observations and the input.
    # Test on several inequivalent selfadjoint generators and inputs.
    for gate in (x, y, z, (3*x + 4*y)/5):
        for q in (sp.S.Zero, sp.Rational(3, 7), sp.S.One, sp.Rational(7, 3)):
            cs = (1-q*q)/(1+q*q)
            rotor = cs*one + ii*2*q*gate/(1+q*q)
            for obs in (x, y, z):
                after = rotor.H*obs*rotor
                before = rotor*obs*rotor.H
                zero("causal reverse", before - rotor.H*after*rotor
                     + (4*cs**2-1)*(after-obs))
                if q != 0 and after != obs:
                    negative("incorrect inverse", before !=
                             rotor.H*after*rotor - 4*cs**2*(after-obs))
    # Stationary optical coordinate with a finite end. Each interval
    # has light travel time 2^(-i-1). Deliberately change the placement
    # on odd links as well to test which delay dominates.
    for size in (4, 8, 15, 22):
        gaps = [sp.Rational(1, 2**(i+1)) for i in range(size)]
        zero("optical length", sum(gaps) + sp.Rational(1, 2**size) - 1)
        for factor in (1, 17, 100):
            price = duration = 0
            for i, d0 in enumerate(gaps):
                gap = factor*d0 if i % 2 else d0
                W = sp.S(2)**i
                w = sp.S.Half if i else sp.S.Zero
                alpha = 9 - 4*w
                t0 = sp.pi*alpha/(8*W)
                tick = max(gap, t0)
                r2 = sp.pi/(8*tick)
                device2 = W - (alpha-1)*r2
                check("extra apparatus load", device2 >= r2)
                zero("exact specified mass", device2 + 8*r2 - 4*w*r2 - W)
                zero("required angle", 4*r2*tick - sp.pi/2)
                check("causal traversal", gap/tick <= 1)
                price += max(gap, 1/(2*W))
                duration += tick
            check("shared clock budget", price <= duration)
            if factor > 1:
                negative("skip signal travel", duration > 2*sp.pi)
    for size in (1, 2, 7, 45, 100):
        for W in ([1]*size, range(1, size+1), [2**n for n in range(size)]):
            check("finite profile bound",
                  sum(W)*sum(Fraction(1, w) for w in W) >= size**2)
    # A contact with exactly the same operator for the Schrödinger
    # driver and the gravitating source. Work in the reflection basis.
    m0, f = sp.symbols("m0 f", positive=True)
    for w in (sp.S.Zero, sp.S.Half):
        a = m0 + w*f
        d2 = sp.diag(a - 2*f, a - 5*f/2)
        c1 = sp.diag(-sp.sqrt(f), -sp.sqrt(2*f))
        k1 = sp.diag(sp.sqrt(f)/2, sp.sqrt(2*f)/4)
        arms = [d2, square(c1), 4*square(k1), c1.H*z*k1 + k1.H*z*c1]
        S0 = sum(arms, sp.zeros(2))
        zero("matched operator", S0 - a*one + f*z)
        for sign in (-1, 1):
            wired = d2 + square(c1 + sign*k1) + 3*square(k1)
            zero("scalar wired levels", wired - (a-sign*f)*one)
        for phase in (sp.S.One, -ii, (3+4*ii)/5):
            state = sp.Matrix([sp.sqrt(1+w), phase*sp.sqrt(1-w)])
            zero("constant mass during pulse", mean(state, S0) - m0)
            for op, rel in zip(arms + [S0], (16, 4, 16, 1, 1)):
                zero("independent quantum fluctuations",
                     rel*cov(state, op, op) - f**2*(1-w**2))
            negative("discarding interference",
                     cov(state, sum(arms[:3], sp.zeros(2)),
                         sum(arms[:3], sp.zeros(2))) != f**2*(1-w**2))
        # Remove the common phase before checking the differential
        # equation and restore it with the product rule.
        u = sp.Symbol("u", real=True)
        action = sp.pi*(3*u**2-2*u**3)/2
        freq = sp.diff(action, u)
        for sign in (-1, 1):
            phi = m0*(u+1) + (w-sign)*action
            psi = sp.exp(-ii*phi)
            zero("driven equation",
                 sp.simplify(ii*sp.diff(psi, u) - (a-sign*f).subs(f, freq)*psi))
            zero("unitary endpoint", sp.simplify(psi.subs(u, 1) -
                 sp.exp(-ii*(m0 + (w-sign)*sp.pi/4)*2)))
        zero("zero ramp at start", freq.subs(u, 0))
        zero("zero ramp at end", freq.subs(u, 1))
        zero("pulse maximum", 3*sp.pi/4 - freq - 3*sp.pi*(u-sp.Rational(1, 2))**2)

    # A coordinate-basis implementation independent of the frame
    # contraction in Lean. Keep the lapse arbitrary until the last line.
    coords = sp.symbols("t x th ph", real=True)
    t, r, th, ph = coords
    N = sp.Function("N")(r)
    metric = sp.diag(-N**2, 1, 1, sp.sin(th)**2)
    inv = metric.inv()
    at = range(4)

    def diff(i, j, k):
        return sp.diff(metric[i, j], coords[k])

    gamma = {
        (i, j, k): sp.simplify(sum(
            inv[i, m]*(diff(k, m, j) + diff(j, m, k) - diff(j, k, m)) / 2
            for m in at)) for i in at for j in at for k in at
    }

    def ric(i, j):
        return sp.trigsimp(sum(
            sp.diff(gamma[k, i, j], coords[k]) - sp.diff(gamma[k, i, k], coords[j])
            + sum(gamma[k, k, l]*gamma[l, i, j] - gamma[k, j, l]*gamma[l, i, k]
                  for l in at) for k in at))

    Ric = sp.Matrix(4, 4, ric)
    Ein = Ric - metric*(inv*Ric).trace()/2
    frame = sp.diag(1/N, 1, 1, 1/sp.sin(th))
    predicted = sp.diag(1, -1, sp.diff(N, r, 2)/N, sp.diff(N, r, 2)/N)
    simplify = lambda y: sp.simplify(sp.expand_trig(y.rewrite(sp.sin)))
    zero("Einstein tensor", (frame * Ein * frame - predicted).applyfunc(simplify))
    zero("exponential lapse", predicted.subs(N, sp.exp(r)).doit() - sp.diag(1, -1, 1, 1))
    zero("constant lapse", predicted.subs(N, 1).doit() - sp.diag(1, -1, 0, 0))
    a, b, c = sp.symbols("a b c", positive=True)
    load = m0*a/(b*c)
    for arm, expected in ((a, -1), (b, 1), (c, 1)):
        zero("geometric pressure",
             -sp.diff(load, arm).subs({a: 1, b: 1, c: 1})/m0 - expected)
    zero("optical law", sp.diff(1-sp.exp(-r), r)*sp.exp(r) - 1)
    spacing = sp.log(2)
    for i in (0, 1, 2, 4, 16, 31):
        lo, hi = i*spacing+sp.log(spacing), (i+1)*spacing+sp.log(spacing)
        zero("average lapse", sp.simplify(sp.integrate(sp.exp(r), (r, lo, hi))
             - spacing*2**i))
        check("proper load", 4*sp.pi*spacing - 5*3*sp.pi/8 > 0)
        dt = sp.Rational(2, 2**i)
        gap = sp.integrate(sp.exp(-r), (r, i*spacing, (i+1)*spacing))
        zero("synchronized duration", dt*2**i - 2)
        zero("optical arrival", dt - 4*gap)
        check("wait for signal", gap < dt/2)
        if i:
            negative("uniform-lapse timing", dt != 2)
        left, right = 4*(1 - sp.S(2)**(-i)), 4*(1 - sp.S(2)**(-i-1))
        zero("exact finite clock", right - left - dt)
        for q in (sp.S.Zero, sp.S.Half, sp.S.One, sp.S(3)/2, sp.S(2)):
            now = left + dt*q/2
            zero("local proper time", (now - left)*2**i - q)
            # The first half of each contact is inactive. There is
            # time for a signal before any changed reading.
            if q > 1:
                check("strictly later than light", gap < now - left)
            check("complete cylinder", i <= (2*i + q)/2 <= i+1)
    for i in (1, 2, 5, 20, 500):
        spatial_delay = sp.S(1)/2**i
        sequence = [sp.S(2)/2**n for n in range(i)]
        zero("elapsed time on the exponential end", sum(sequence) - 4*(1-spatial_delay))
        zero("elapsed time on the ordinary end", sum([2]*i) - 2*i)
        if i > 1:
            negative("common endpoint assumption", sum(sequence) != 2*i)
    print("Independent exact calculations")
    for part, count in tests.items():
        print(f"  {part} = {count}")
    print(f"Passed {sum(tests.values())} scalar and matrix-entry checks in {len(tests)} groups.")
    print("Negative controls", ", ".join(f"{k} = {v}" for k, v in controls.items()))
    print(f"Detected {sum(controls.values())} changed predictions in {len(controls)} groups.")


if __name__ == "__main__":
    calculations()
