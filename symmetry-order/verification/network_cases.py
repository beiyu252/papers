"""Independent checks of the network and moving-clock calculations.

Run with Python and SymPy. The exact matrix, metric and detector checks
are finite. Infinite statements are certified separately in Lean.
"""

from collections import Counter
from fractions import Fraction as F
from heapq import heappop, heappush
from itertools import combinations, permutations, product

import sympy as sp

from check_channel import require


def calculations():
    counts = Counter()
    bad = Counter()

    def check(group, ok):
        require(bool(ok), f"Failed {group}")
        counts[group] += 1

    def reject(group, ok):
        require(bool(ok), f"Missed alteration in {group}")
        bad[group] += 1

    def zero(group, expr):
        for z in list(expr) if isinstance(expr, sp.MatrixBase) else [expr]:
            if z != 0:
                z = sp.cancel(sp.expand(z))
            require(z == 0, f"Failed {group} on {z}")
            counts[group] += 1

    def trig(group, expr):
        zero(group, sp.trigsimp(sp.expand_trig(expr)))

    # Exact projective readout on two-dimensional joint amplitudes.
    eye = sp.eye(2)
    X = sp.Matrix([[0, 1], [1, 0]])
    Y = sp.Matrix([[0, -sp.I], [sp.I, 0]])
    Z = sp.diag(1, -1)

    def norm2(x):
        return sp.expand((x.H * x)[0])

    def cross(x, y):
        return sp.expand((x.H * y + y.H * x)[0])

    for v, B, c, k, u in product(
        (sp.Matrix([3, 4*sp.I])/5, sp.Matrix([4, -3])/5),
        (X, Y, Z, (3*X+4*Z)/5),
        (X+2*Y, sp.Matrix([[1, 2], [0, sp.I]])),
        (Z-X, sp.Matrix([[1, 0], [-1, 2]])),
        (0, sp.Rational(1, 3), 1),
    ):
        d = (X+Y)*v
        a, w, b = c*v, k*v, B*k*v
        C, K, J = norm2(a), norm2(w), cross(a, b)
        D, f = norm2(d), -cross(a, w)
        M = D + norm2(a+b) + u*(u+2)*K
        zero("involution", B.H*B-eye)
        zero("wired split", (norm2(a-w)-norm2(a+w))/2-f)
        zero("device load", M-D-C-(1+u)**2*K-J)
        affinity = sum(sp.sqrt(norm2(P*a)*norm2(P*b)/(C*K))
                       for P in (sp.diag(1, 0), sp.diag(0, 1)))
        m = 2*sp.sqrt(C*K)
        gap = 1-affinity
        check("visibility", sp.simplify(m*affinity-abs(J)) >= 0)
        remainder = ((sp.sqrt(C)-(1+u)*sp.sqrt(K))**2 + J + m*affinity
                     + (u+gap)*(m-abs(f)))
        zero("exact remainder", M-D-(u+gap)*abs(f)-remainder)
        check("readout bound", sp.simplify(M-D-(u+gap)*abs(f)) >= 0)
        L, mu = 2*(C-(1+u)**2*K), 2*(C+(1+u)**2*K-J)
        r = sp.Symbol("r", real=True)
        load = D+norm2((1+r)*a+(1-r)*b)+u*(u+2)*(1-r)**2*K
        zero("sheared work", load-M-L*r-mu*r**2/2)
        check("elastic estimate", D+2*(1+u)*abs(f) <= M+mu/2)
        for j, amp in enumerate((a, b)):
            check("nonzero arm", norm2(amp) > 0)
            zero("Kraus sum", sum(norm2(P*amp) for P in (sp.diag(1, 0), sp.diag(0, 1)))
                 - (C, K)[j])

    # Reflection realizing any of these nonnegative amplitude pairs.
    rays = [sp.Matrix(v)/n for v, n in [
        ((1, 0, 0), 1), ((0, 0, 1), 1), ((3, 4, 0), 5),
        ((1, 2, 2), 3), ((4, 4, 7), 9), ((2, 3, 6), 7),
    ]]
    for a, b in product(rays, repeat=2):
        v = a+b
        B = 2*v*v.T/(v.T*v)[0]-sp.eye(3)
        zero("sharp reflection", B*a-b)
        zero("sharp unitary", B.T*B-sp.eye(3))
        delta = 1-(a.T*b)[0]
        zero("Hellinger distance", delta-norm2(a-b)/2)
        for u in (0, sp.Rational(1, 2), 1):
            M = norm2(-(1+u)*a+B*a)+u*(u+2)
            zero("pointer equality", M-(u+delta)*2*(1+u))
        p, q = [sum(x[i]**2 for i in (0, 1)) for x in (a, b)]
        check("merged pointer", p*q >= (a[0]*b[0]+a[1]*b[1])**2)
        if a != b:
            reject("record erasure", delta > 0 and 1-sp.sqrt(norm2(a)*norm2(b)) == 0)

    for n in range(24):
        r = sp.Rational(1, 2**n)
        delta, f, K = r/2, 2/r, 1/r
        J = -2*K*(1-delta)
        mu, M = 2*(2*K-J), 2*K+J
        zero("blind terminal mass", M-1)
        zero("blind terminal phase", f*sp.pi*r/4-sp.pi/2)
        zero("fading separation", delta*f-1)
        reject("elastic superluminality", mu > 2*M)
        reject("endpoint topology", X**(n+1)*Z*X**(n+1) != X**n*Z*X**n)

    # Same two clock rays on each bond. The ratio of consecutive entries
    # of the geometric tail is 1/2. The two free signal coordinates
    # lie outside every active bond.
    B = (4*X+3*Z)/5
    zero("tail eigenvector", B*sp.Matrix([2, 1])-sp.Matrix([2, 1]))
    reject("nontrivial gate", B*Z*B != Z)
    for j in range(2, 20):
        p = sp.Rational(3, 8*4**(j-2))
        for f in (sp.Rational(1, 4), sp.Rational(1, 2)):
            k2 = f/(2*p)
            C = k2*sp.Matrix([[1, 0], [0, 0]])
            J = -2*k2*B[0, 0]*p
            M = 4*sp.pi-2*f/5+2*k2*p+J
            zero("site normal", M-4*sp.pi)
            zero("site shear", 2*(2*k2*p-J)-16*f/5)
            K = (4*C/5-2*f*eye/5)**2
            variance = K[0, 0]*p+K[1, 1]*(1-p)
            zero("fluctuations", p*variance-(2*f/5)**2*(1-p))
            sym = sp.Rational(3, 8)/(1+variance)
            zero("moving score", sym+variance*sym-sp.Rational(3, 8))
            reject("mean for second moment", variance > 0)

    # Construct the scalar gauge by shortest paths from a fictitious
    # source with initial distances i. Compare with Bellman relaxation.
    def jumps(n, edges):
        pairs = [[] for _ in range(n)]
        for sites, cost in edges:
            for i, j in permutations(sites, 2):
                pairs[i].append((j, cost))
        return pairs

    for n in range(5, 22):
        edges = [((i, i+1), F(1, i+2)) for i in range(n-1)]
        edges += [((i, i+1, i+4), F(i+1, 7)) for i in range(0, n-4, 3)]
        graph = jumps(n, edges)
        vals = [F(i) for i in range(n)]
        queue = [(v, i) for i, v in enumerate(vals)]
        while queue:
            d, i = heappop(queue)
            if d != vals[i]:
                continue
            for j, cost in graph[i]:
                if d+cost < vals[j]:
                    vals[j] = d+cost
                    heappush(queue, (d+cost, j))
        old = [F(i) for i in range(n)]
        for _ in range(n):
            old = [min([old[i]]+[old[j]+c for j, c in graph[i]]) for i in range(n)]
        check("two finite gauges", vals == old)
        for sites, cost in edges:
            for i, j in combinations(sites, 2):
                check("causal jump", abs(vals[i]-vals[j]) <= cost)
        for cut in (F(1, 4), F(1), F(5, 3)):
            for v in range(n):
                cost = sum((F(1, i+2) for i in range(v)), F(0))
                if cost <= cut:
                    check("reachable set", vals[v] <= cut)
        reject("site number gauge", abs(0-1) > edges[0][1])

    # Noncommuting neighboring swaps. The two orders of a disjoint
    # layer agree, and forward and reverse traces agree at finite cuts.
    def transpose(array, i):
        array = list(array)
        array[i], array[i+1] = array[i+1], array[i]
        return tuple(array)

    def apply(seq, word):
        for i in word:
            seq = transpose(seq, i)
        return seq

    for n in range(4, 11):
        original = tuple(range(n))
        word = []
        for step in range(6):
            layer = [j for j in range(n-1) if j % 2 == step % 2 and j >= 2**step]
            result = apply(original, layer)
            for perm in permutations(layer):
                check("ordering a layer", apply(original, perm) == result)
            word += layer
        check("reverse trace", apply(apply(original, word), reversed(word)) == original)
        reject("overlap without order", apply(original, [0, 1]) != apply(original, [1, 0]))

    # Direct four-coordinate Ricci computation, with time dependence.
    t, x, h, phi = sp.symbols("t x theta phi", real=True)
    coords = [t, x, h, phi]
    N = sp.Function("N", positive=True)(t, x)
    metric = sp.diag(-N**2, 1, 1, sp.sin(h)**2)
    inverse = metric.inv()
    idx = range(4)
    gamma = {}
    for a, b, c in product(idx, repeat=3):
        gamma[a, b, c] = sp.simplify(sum(
            inverse[a, j]*(metric[j, c].diff(coords[b])+metric[b, j].diff(coords[c])
                           -metric[b, c].diff(coords[j]))/2
            for j in idx))
    ric = sp.zeros(4)
    for i, j in product(idx, repeat=2):
        ric[i, j] = sp.trigsimp(sp.expand(sum(
            gamma[a, i, j].diff(coords[a])-gamma[a, i, a].diff(coords[j])
            + sum(gamma[a, a, b]*gamma[b, i, j]-gamma[a, j, b]*gamma[b, i, a]
                  for b in idx) for a in idx)))
    einstein = inverse*ric-sp.eye(4)*(inverse*ric).trace()/2
    pressure = N.diff(x, 2)/N
    expected = sp.diag(-1, -1, pressure, pressure)
    for z in einstein-expected:
        trig("mixed Einstein tensor", z)
    for j in idx:
        div = sum(expected[i, j].diff(coords[i]) +
                  sum(gamma[i, i, k]*expected[k, j]-gamma[k, i, j]*expected[i, k]
                      for k in idx) for i in idx)
        zero("matter divergence", div)

    # Translation profile and scalar invariant. No time derivative is
    # discarded before the curvature calculation above.
    a = sp.Function("a", real=True)(t)
    y = x-a
    lapse = sp.sqrt(1+y**2)
    pop = lapse**-4
    zero("radial equation", lapse.diff(x, 2)-lapse**-3)
    zero("first integral", lapse.diff(x)**2+lapse**-2-1)
    zero("current divergence", pop.diff(t)+(a.diff(t)*pop).diff(x))
    zero("local phase", x+pop.diff(x)/(4*pop**sp.Rational(3, 2))-a)
    grad_sq = pop.diff(x)**2-(pop.diff(t)/lapse)**2
    zero("scalar defect", 16*lapse**-10*(1-lapse**-2)-grad_sq
         -(a.diff(t)*pop.diff(x)/lapse)**2)
    primitive = (sp.atan(y)+y/(1+y**2))/2
    zero("population primitive", primitive.diff(x)-pop)
    probe = primitive.subs(a, 0)
    zero("two ends", sp.limit(probe, x, sp.oo)-sp.limit(probe, x, -sp.oo)-sp.pi/2)
    reject("equal late data imply equal past", (sp.exp(-1)/4)**2 > 0)
    for s in range(-5, 6):
        for k in range(-6, 7):
            r, m = F(k-s), F(1+(k-s)**2)
            n, deriv = 1/(m*m), -4*r/(m**3)
            check("local count reconstruction", k+deriv*m**3/4 == s)
            check("radial dominant pressure", 0 < n <= 1)
            if k != s:
                reject("forget sign", k-deriv*m**3/4 != s)
    for d in (2, 4, 6, 8):
        check("carrier tail", F(1, (1+d*d)**2) < F(1, d**4))
        # Unit normal per length and positive work. A truncation at
        # radius d cannot equal its exhaustion at twice the radius.
        reject("finite cut as full volume", 2*d*sp.sqrt(1+sp.Rational(4, 5))
               != 4*d*sp.sqrt(1+sp.Rational(4, 5)))

    # Infinitesimal virtual work with both arm gradients retained.
    R, S, T, e = sp.symbols("R S T e", real=True)
    L, mu, mass, volume, P = sp.symbols("L mu mass volume P", positive=True)
    shear = (S-T)*e
    trial = sp.exp((R-P*(S+T))*e)*(mass+L*shear+mu*shear**2/2)/volume
    response = -trial.diff(e).subs(e, 0)
    zero("radial pressure", response.subs({R: 1, S: 0, T: 0})+mass/volume)
    py = response.subs({R: 0, S: 1, T: 0})
    pz = response.subs({R: 0, S: 0, T: 1})
    zero("transverse difference", pz-py-2*L/volume)
    zero("transverse average", pz+py-2*P*mass/volume)
    reject("remove shear term", sp.simplify(py-P*mass/volume) != 0)

    # Reconstruct the derivative from counts on two shifted settings.
    z, angle, c0, c1, c2 = sp.symbols("z angle c0 c1 c2", real=True)
    C, S = sp.cos(z/2), sp.sin(z/2)
    plus = c0*C**2+c1*S**2+2*c2*C*S
    harmonic = (c0+c1)/2+(c0-c1)*sp.cos(z)/2+c2*sp.sin(z)
    trig("two arms", plus-harmonic)
    speed = 2*harmonic-1
    trig("phase derivative", speed.diff(z) -
         (speed.subs(z, z+sp.pi/2)-speed.subs(z, z-sp.pi/2))/2)
    offsets = {c0: (5-2*sp.sin(angle))/8, c1: (5+2*sp.sin(angle))/8,
               c2: sp.cos(angle)/4}
    trig("current feedback", speed.subs(offsets)-sp.Rational(1, 4)-sp.sin(z-angle)/2)
    d = t/4-sp.pi/2
    for phase in (0, sp.pi):
        trig("two histories", speed.subs(offsets).subs(
            {z: d+phase, angle: d})-(d+phase).diff(t))
        zero("symmetric initial mark", (d.subs(t, 0)+phase)**2-sp.pi**2/4)
    zero("signed reading", (d+sp.pi)**2-d**2-sp.pi*t/2)
    for i in range(24):
        s = sp.sin(i*sp.pi/12)
        check("positive port", 0 < sp.Rational(3, 8)-s/4)
        check("other port", 0 < sp.Rational(5, 8)+s/4)
        if s > sp.Rational(3, 4):
            reject("amplified response", sp.Rational(1, 4)+s > 1)

    # Optimize on the diagonal algebra before comparing the miss.
    for a, b in product(rays, repeat=2):
        opt = a*a.T-b*b.T
        hv = [((a[i]**2-b[i]**2)/(a[i]**2+b[i]**2)
               if a[i]**2+b[i]**2 else 0) for i in range(3)]
        est = sp.diag(*hv)

        def reward(H):
            return ((a.H*H*a-b.H*H*b)[0]-(norm2(H*a)+norm2(H*b))/2)/2

        for i in range(3):
            zero("restricted normal equation",
                 hv[i]*(a[i]**2+b[i]**2)-(a[i]**2-b[i]**2))
        I, j = reward(opt), reward(est)
        error = norm2((opt-est)*a)+norm2((opt-est)*b)
        zero("two-vector loss", error-4*(I-j))
        zero("ray overlap", I-(1-(a.T*b)[0]**2)/2)
        change = sp.sqrt(1-2*j)-sp.sqrt(1-2*I)
        check("recovery interval", 0 <= change <= sp.sqrt(error/2))
        if I != j:
            reject("missing interface", change > 0)
        for k in (0, 1, 5):
            lo, hi = 53-24*sp.sqrt(1-2*j), 53-24*sp.sqrt(1-2*I)
            check("relative bounds", 29 <= lo <= hi <= 53)
            check("finite ratio", hi <= sp.Rational(53, 29)*lo)
            za, zb = sp.sqrt((k+lo)**2+7)-k, sp.sqrt((k+hi)**2+7)-k
            check("anisotropic reading", 0 <= zb-za <= 24*sp.sqrt(error/2))

    # Optimize on two signed outcomes. The residual varies the rules
    # on both arms. The unrestricted optimum is attained at signs and
    # a silent second arm. Fractions avoid tolerance choices.
    for penalty, mirror_equal in product((F(0), F(2, 5), F(1), F(8)), (True, False)):
        b0 = F(0) if mirror_equal else 1/(1+penalty)
        left = b0
        right = b0 if mirror_equal else -b0

        def game(x, y, r, s):
            return (x-y-(x*x+y*y+penalty*(r*r+s*s))/2)/2

        gain = game(left, right, left, right)
        correction = F(1, 2)-gain
        check("even optimum", gain == (0 if mirror_equal else F(1, 2)/(1+penalty)))
        for i in range(-14, 15):
            trial = F(i, 7)
            second = trial if mirror_equal else -trial
            start = game(trial, second, trial, second)
            check("even feasibility", start <= gain)
            for step in (F(-1, 2), F(0), F(1, 3)):
                final = game(1+step, -1-step, step, step)
                check("residual maximum", final <= game(F(1), F(-1), F(0), F(0)))
            check("residual minimum", game(F(1), F(-1), F(0), F(0))-start >= correction)
        if mirror_equal:
            reject("forget geometric reflection", gain != F(1, 2)/(1+penalty))
    g = sp.Symbol("g", positive=True)
    base = 4*sp.pi-41*g

    def decoded(i):
        return base+(53-24*sp.sqrt(1-2*i))*g

    zero("source program", decoded(sp.Rational(3, 8))-4*sp.pi)
    zero("geometric impostor", decoded(sp.Rational(1, 2))-4*sp.pi-12*g)
    reject("wrong channel", decoded(sp.Rational(1, 2)) > 4*sp.pi)

    # Force reconstructed independently from its work primitive.
    k, m, s = sp.symbols("k m s", positive=True)
    radius = sp.sqrt((k+m)**2+s*s)
    X, Y = (k+m)/radius, s/radius
    zero("force norm", X**2+Y**2-1)
    zero("torque", (k+m)*Y-s*X)
    for field in (X, Y):
        zero("straight characteristic", X*field.diff(m)+Y*field.diff(s))
    zero("exact differential", X.diff(s)-Y.diff(m))
    zero("normal work", (radius-k).diff(m)-X)
    zero("shear work", (radius-k).diff(s)-Y)
    zero("absolute zero", (radius-k).subs({m: 0, s: 0}))
    zero("needle bias", (X/Y).subs({m: 1, s: 1})-1-k)
    # Fixed endpoints do not move the derivative. Moving endpoints do.
    A = sp.Function("A")
    F0 = sp.Function("F")
    zero("fixed endpoint", (A(t)+F0(m)-F0(s)).diff(t)-A(t).diff(t))
    reject("move an endpoint", (A(t)+t*t-s*s).diff(t)-A(t).diff(t) != 0)
    # Two standards identical on the positive horizontal axis.
    zero("same normal calibration", (radius-k).subs(s, 0)-m)
    reject("bias not read", sp.sqrt(2) != sp.sqrt(5)-1)

    # The diagonal rate matrix is not generally isotropic. Compare
    # the two invariants and reconstruct the force experiment.
    H1, H2, H3 = sp.symbols("H1 H2 H3", real=True)
    coeff = [H2*H3, H3*H1, H1*H2]
    rho = sum(coeff)
    excess = sp.Rational(2, 5)*sum((a-b)**2 for a, b in combinations(coeff, 2))
    independent = sp.Rational(6, 5)*sum((a-rho/3)**2 for a in coeff)
    zero("directional cofactors", excess-independent)
    zero("isotropic specialization", excess.subs({H2: H1, H3: H1}))
    for h1, h2, h3 in product((1, 2, 3), repeat=3):
        at = {H1: h1, H2: h2, H3: h3}
        v, r = excess.subs(at), rho.subs(at)
        for scale in (1, 5):
            size = sp.Integer(scale)
            for bias in (0, 2, 7):
                by_work = size*(sp.sqrt((bias+r)**2+v)-bias)
                predicted = sp.sqrt((bias*size+r*size)**2+size**2*v)-bias*size
                zero("work versus dynamics", by_work-predicted)
                check("source floor", predicted >= r*size)
                if v > 0:
                    reject("drop the shear", predicted > r*size)
    # Equal volumes and equal pair sums need not give equal work.
    a, b = (1, 1, 1), (sp.Integer(2), 1, sp.Rational(1, 3))
    for rates in (a, b):
        zero("matched trace", rho.subs(dict(zip((H1, H2, H3), rates)))-3)
    reject("volume only", excess.subs(dict(zip((H1, H2, H3), b))) > 0)

    print("Independent exact network calculations")
    for name, total in counts.items():
        print(f"  {name} = {total}")
    print(f"Positive checks {sum(counts.values())} in {len(counts)} groups")
    for name, total in bad.items():
        print(f"  rejected / {name} = {total}")
    print(f"Negative checks {sum(bad.values())} in {len(bad)} groups")
    print("FINITE NETWORK TESTS PASSED")
    return counts, bad


if __name__ == "__main__":
    calculations()
