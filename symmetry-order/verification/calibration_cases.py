"""Exact independent experiments for the clock and calibration chapter.

Run with Python and SymPy. Computes 4D curvature from metric entries,
including the off-diagonal time-space term of a tilted graph. The
symbolic checks do not certify a spatial or temporal limit.
"""

from collections import Counter
from fractions import Fraction as F
from itertools import product, combinations

import sympy as sp

from check_channel import require


def curvature(g, coordinates):
    """Mixed Einstein tensor from the Levi-Civita connection, no field input."""
    dims = range(4)
    inv = g.inv()
    connection = {}
    for a, i, j in product(dims, repeat=3):
        connection[a, i, j] = sp.cancel(sum(
            inv[a, k] * (g[k, j].diff(coordinates[i]) + g[k, i].diff(coordinates[j])
                         - g[i, j].diff(coordinates[k])) / 2 for k in dims))
    ric = sp.zeros(4)
    for i, j in product(dims, repeat=2):
        value = sum(
            connection[a, i, j].diff(coordinates[a]) -
            connection[a, i, a].diff(coordinates[j]) +
            sum(connection[a, a, k]*connection[k, i, j] -
                connection[a, j, k]*connection[k, i, a] for k in dims)
            for a in dims)
        ric[i, j] = sp.trigsimp(sp.cancel(value))
    mixed = inv*ric
    return mixed-sp.eye(4)*mixed.trace()/2, connection


def calculations():
    counts, bad = Counter(), Counter()

    def check(group, ok):
        require(bool(ok), f"Failed {group}")
        counts[group] += 1

    def reject(group, ok):
        require(bool(ok), f"Missed alteration in {group}")
        bad[group] += 1

    def zero(group, expr):
        for a in list(expr) if isinstance(expr, sp.MatrixBase) else [expr]:
            v = sp.sympify(a)
            require(not v.has(sp.Float), f"Inexact test {group}")
            if v != 0:
                v = sp.cancel(v)
            if v != 0:
                v = sp.simplify(sp.trigsimp(v))
            require(v == 0, f"Failed {group} on {v}")
            counts[group] += 1

    # General diagonal three-torus, with lapse left free.
    t, x, y, z = sp.symbols("t x y z", real=True)
    coord = (t, x, y, z)
    N, a, b, c = [sp.Function(s, positive=True)(t) for s in ("N", "a", "b", "c")]
    g = sp.diag(-N**2, a**2, b**2, c**2)
    ein, _ = curvature(g, coord)
    H = [r.diff(t)/(N*r) for r in (a, b, c)]
    rho = sum(u*v for u, v in combinations(H, 2))
    press = [-(H[i].diff(t)+H[j].diff(t))/N-H[i]**2-H[j]**2-H[i]*H[j]
             for i, j in ((1, 2), (0, 2), (0, 1))]
    zero("torus tensor with lapse", ein-sp.diag(-rho, *press))
    zero("redundant balance check", rho.diff(t)/N+sum(q*(rho+r) for q, r in zip(H, press)))

    # Use the computed tensor for the shearing family. Varying
    # one transverse ruler probes a fourth root of the plane area.
    u = sp.Symbol("u", positive=True)
    lam = sp.Symbol("lambda", real=True)
    h = (1-lam)*u + lam*(3+u**4)/4
    at = {N: 3*t**2, a: t**2, b: t**2, c: h.subs(u, t)}
    rhs = ein.subs(at, simultaneous=True).doit().subs(t, u)
    V = u**4*h
    mass = (1-lam)*8/(9*u) + lam/(3*u**2) + 5*lam*u**2/9
    sigma = sp.Symbol("delta", real=True)
    # Change only a1 by exp(delta), so u -> u exp(delta/4).
    p = -mass.subs(u, u*sp.exp(sigma/4)).diff(sigma).subs(sigma, 0)/V
    zero("directional virtual stroke", p+u*mass.diff(u)/(4*V))
    zero("loaded torus equations", rhs-sp.diag(-mass/V, p, p, 0))
    zero("pressure from both rulers", -mass.diff(u)/(3*u**2) - 2*p*V*2/(3*u**3))
    for weight in [F(0), F(1, 3), F(2, 3), F(7, 9), F(1)]:
        for r in [F(1, 3), F(1, 2), F(1), F(3, 2), F(2), F(7)]:
            pt = {lam: weight, u: r}
            check("dominant matter", (mass/V).subs(pt) >= 2*abs(p.subs(pt)))
            check("positive volume", V.subs(pt) > 0)
            if p.subs(pt) != 0:
                reject("omit pressure", rhs[1, 1].subs(pt) != 0)
    f, g3 = 2/(3*u**3), h.diff(u)/(3*u**2*h)
    X, Z = V*f*g3, V*f**2
    zero("integrated normal products", 2*X+Z-mass)
    dev = sp.Rational(4, 5)*(X-Z)**2
    e2 = (2*X+Z)**2+dev
    zero("same first data", sp.Matrix([h-1, h.diff(u)-1, V-1,
         f-sp.Rational(2, 3), g3-sp.Rational(1, 3), mass-sp.Rational(8, 9),
         dev-sp.Rational(16, 405), e2-sp.Rational(112, 135)]).subs(u, 1))
    ds = lambda v: sp.cancel((v.diff(u)/(3*u**2)).subs(u, 1))
    zero("proper load rate", ds(mass)-4*(3*lam-2)/27)
    zero("proper work-square rate", ds(e2)-32*(9*lam-7)/405)
    zero("normal cancellation", ds(mass).subs(lam, F(2, 3)))
    zero("work cancellation", ds(e2).subs(lam, F(7, 9)))
    reject("drop anisotropy", ds(e2).subs(lam, F(2, 3)) < 0)
    reject("replace work by matter", ds(mass).subs(lam, F(7, 9)) > 0)
    reject("reparametrize without lapse", e2.diff(u).subs({u: 1, lam: 1}) != ds(e2).subs(lam, 1))
    reject("single first-data slope", ds(e2).subs(lam, 0) < 0 < ds(e2).subs(lam, 1))

    # Reduced power laws are checked against the computed isotropic tensor.
    k = sp.Symbol("k", real=True)
    U = sp.Symbol("U", positive=True)
    # At U=1+(3-k)t. Chain rule d/dt=(3-k)d/dU, with lapse 1.
    scale = sp.exp(2*sp.log(U)/(3-k))
    d = lambda v: (3-k)*v.diff(U)
    speed = sp.cancel(d(scale)/scale)
    zero("initial expansion", speed.subs(U, 1)-2)
    zero("isotropic density", 3*speed**2-12/U**2)
    zero("isotropic pressure", -2*d(speed)-3*speed**2 + k*(12/U**2)/3)
    zero("power exponent", 2*k/(3-k) - 6/(3-k) + 2)
    zero("initial work slope", d(12*sp.exp(2*k*sp.log(U)/(3-k))).subs(U, 1)-24*k)
    for exponent in [-1, 0, 1]:
        check("expansion signs", sp.sign(24*exponent) == exponent)

    # Unit-period proper time in the static round model.
    r = sp.Symbol("r", positive=True)
    sphere = sp.diag(-1, r**2, r**2*sp.sin(x)**2, r**2*sp.sin(x)**2*sp.sin(y)**2)
    ein3, _ = curvature(sphere, coord)
    zero("static three-sphere", ein3 - sp.diag(-3, -1, -1, -1)/r**2)
    volume = sp.integrate(r**3*sp.sin(x)**2*sp.sin(y),
                          (z, 0, 2*sp.pi), (y, 0, sp.pi), (x, 0, sp.pi))
    zero("sphere volume", volume-2*sp.pi**2*r**3)
    zero("sphere work", -ein3[0, 0]*volume-6*sp.pi**2*r)
    zero("virtual pressure on sphere",
         -(-ein3[0, 0]*volume).diff(r)/volume.diff(r)-ein3[1, 1])
    vac, _ = curvature(sp.diag(-1, 1, 1, 1), coord)
    zero("flat vacuum", vac)

    # General graph time T(t,x), including nonzero shift.
    tau = sp.Function("T", real=True)(t, x)
    j = sp.eye(4)
    j[0, 0], j[0, 1] = tau.diff(t), tau.diff(x)
    ambient = sp.diag(-1, 1, 1, sp.sin(y)**2)
    metric = j.T*ambient*j
    ein4, connection = curvature(metric, coord)
    zero("off-diagonal graph tensor", ein4-sp.diag(-1, -1, 0, 0))
    for i, k in product(range(2), repeat=2):
        zero("graph connection", connection[0, i, k] -
             tau.diff(coord[i], coord[k])/tau.diff(t))
    zero("tilt spatial volume", metric[1:, 1:].det()-(1-tau.diff(x)**2)*sp.sin(y)**2)
    v = sp.sin(t)*sp.cos(x)/2
    rod = sp.sqrt(1-v**2)
    n = sp.Matrix([1, v, 0, 0])/rod
    e = sp.Matrix([v, 1, 0, 0])/rod
    zero("future unit normal", (n.T*ambient*n)[0]+1)
    zero("spatial unit tangent", (e.T*ambient*e)[0]-1)
    zero("orthogonality", (n.T*ambient*e)[0])
    zero("normal curvature rate", (n.diff(x).T*ambient*e)[0]/rod-v.diff(x)/rod**3)
    zero("tilted energy density", (n.T*ambient*ein4*n)[0]-1)
    zero("timelike contraction", (n.T*ambient*ein4*sp.eye(4)[:, 0])[0]*rod-1)
    zero("period moment", sp.integrate(v**2, (x, 0, 2*sp.pi))-sp.pi*sp.sin(t)**2/4)
    reject("ignore tilt", rod.subs({t: sp.pi/2, x: 0}) != 1)

    # Use real two-spinors instead of the chord formula. For a time
    # dependent traceless generator L, angle x has angular speed
    # 2 det(v,Lv), with v = (cos(x/2),sin(x/2)).
    A, B, C = sp.symbols("A B C", real=True)
    L = sp.Matrix([[-C, B-A], [B+A, C]])/2
    det = lambda v, w: v[0]*w[1]-v[1]*w[0]
    ca = sp.Matrix([sp.cos(x/2), sp.sin(x/2)])
    zero("spinor phase", sp.trigsimp(2*det(ca, L*ca) -
         (A+B*sp.cos(x)+C*sp.sin(x)), method="fu"))
    aa, bb, cc, dd = sp.symbols("aa bb cc dd")
    l, m = sp.Matrix([aa, bb]), sp.Matrix([cc, dd])
    zero("two-spinor determinant", det(l, L*m)+det(L*l, m))
    reject("common scale missing", det(l, (L+sp.eye(2))*m)+det((L+sp.eye(2))*l, m) != 0)

    def output(w, refs):
        a0, b0, c0 = refs
        return sp.Matrix([det(a0, w)*det(c0, b0), det(b0, w)*det(c0, a0)])

    def contrast(v, w):
        return sp.cancel((1-v.dot(w)/sp.sqrt(v.dot(v)*w.dot(w)))/2)

    refs = [sp.Matrix(v) for v in [(1, 0), (0, 1), (1, 1)]]
    v1, v2 = sp.Matrix([1, 1]), sp.Matrix([1, 2])
    old = output(v1, refs), output(v2, refs)
    d0 = contrast(*old)
    zero("canonical comparison", d0-(1-3/sp.sqrt(10))/2)
    for p, q, r in product(range(-2, 3), range(-2, 3), (1, 2, 3)):
        G = sp.Matrix([[1, p], [0, 1]])*sp.Matrix([[1, 0], [q, 1]])*sp.diag(1, r)
        moved = [G*v for v in refs]
        first, second = output(G*v1, moved), output(G*v2, moved)
        zero("common projectivity", first-r**2*old[0])
        zero("orientation", second-r**2*old[1])
        zero("bright and dark", contrast(first, second)-d0)
        zero("private sign", contrast(first, -second)+d0-1)
        stale = (output(G*v1, refs), output(G*v2, refs))
        if p == q == 0 and r != 1:
            reject("stationary standards", sp.simplify(contrast(*stale)-d0) != 0)
    for r in [sp.Rational(1, 2), sp.Integer(1), sp.Integer(2), sp.Integer(16)]:
        # Sine feedback, homogeneous lifts of the two approaching phases.
        a0 = sp.Matrix([1, r])
        b0 = sp.Matrix([1, 2*r])
        frame = [refs[0], refs[1], a0]
        zero("closing comparison", contrast(output(a0, frame), output(b0, frame))-d0)
        zero("standard separation", sp.simplify(
            (2*sp.atan(r*sp.exp(t/2))).diff(t) -
            sp.sin(2*sp.atan(r*sp.exp(t/2)))/2))
        # Distinct lifts of a full turn, and a double turn.
        zero("one full turn", contrast(a0, -a0)-1)
        reject("double turn without gate", contrast(a0, a0) != 1)

    # Concrete complex overlaps, the least-squares optimum and source.
    I3 = sp.eye(3)
    plate = sp.diag(1, 0, 0)
    private = [I3[:, i] for i in (1, 2)]
    for d, phase in product([sp.Rational(j, 8) for j in range(9)], (1, sp.I, -1)):
        a0 = sp.sqrt(1-d/2)
        b0 = phase*sp.sqrt(d/2)
        v1, v2 = (a0*I3[:, 0]+b0*e for e in private)
        projectors = v1*v1.H, v2*v2.H
        optimum = projectors[0]-projectors[1]
        measure = lambda T: (T*projectors[0]).trace()-(T*projectors[1]).trace()
        cost = lambda T: ((T*T)*(projectors[0]+projectors[1])).trace()
        # Optimum of (2*signal-cost)/4.
        amount = sp.expand((2*measure(optimum)-cost(optimum))/4)
        zero("joint gain", amount-d/2+d**2/8)
        zero("stationary gain", (optimum*(projectors[0]+projectors[1])+
             (projectors[0]+projectors[1])*optimum)/2-optimum)
        weight = (plate*projectors[0]).trace()
        zero("marked fraction", sp.sqrt(1-2*amount)-weight)
        zero("marked load", 53-24*weight-(29+12*d))
        if d:
            reject("private component ignored", amount > 0)
        for noise in (0, 1, 7, 31):
            sym = amount/(1+noise)
            order = noise*sym
            zero("scale partition", sym+order-amount)
            if d and noise:
                reject("symmetry alone", sym < amount)
    for bias, r in product((0, 1, 2, 3), (1, 2, 5)):
        n2 = (bias+r)**2+r**2
        nx, nz = r/sp.sqrt(n2), (bias+r)/sp.sqrt(n2)
        X2, Z2 = sp.Matrix([[0, 1], [1, 0]]), sp.diag(1, -1)
        state = (sp.eye(2)+nx*X2+nz*Z2)/2
        zero("pure needle", state**2-state)
        zero("quantum ratio", (Z2*state).trace()/(X2*state).trace()-sp.Rational(bias+r, r))
        for mm, vv in product((-3, 0, 5), (0, 1, 4)):
            w = sp.sqrt((bias+abs(mm))**2+vv)-bias
            delta = sp.sqrt(mm**2+vv)-w
            check("doubling error", 0 <= delta <= bias)
            if bias and vv:
                reject("biased needle", delta > 0)
    for bias in range(7):
        ratio = lambda r: sp.Rational(bias+r, r)
        zero("two load calibration", 2*(ratio(1)-ratio(2))-bias)
        check("doubling selection", (ratio(1) == ratio(2)) == (bias == 0))

    # Exhaust all binary words on paths up to length six. Here
    # d_e = 1/(e+1), the cover has no bounded-time escape.
    for links in range(1, 7):
        for word in product((0, 1), repeat=links):
            v = 3
            time = F(0)
            for bit in word:
                d = 1 if bit else -1
                w = max(0, v+d)
                if w != v:
                    time += F(1, 1+min(v, w))
                v = w
            displacement = abs(sum((F(1, j+1) for j in range(3, v)), F(0))
                               - sum((F(1, j+1) for j in range(v, 3)), F(0)))
            check("weighted travel cone", displacement <= time)
    # Geometric start weights, transported along directed samples.
    # Finite rational laws include a lump at the last site.
    for cut, hops in product((9, 15, 32, 67), (1, 3, 5)):
        w = [F(1, 2**(i+1)) for i in range(cut)] + [F(1, 2**cut)]
        zero("start weights", sum(w)-1)
        for n in range(10):
            trigger = 2**n
            arrival = lambda i: i+((3*i+n) % (1+hops))
            tail = sum(p for i, p in enumerate(w) if arrival(i) >= trigger)
            check("finite propagation of tails", tail <= sum(w[max(0, trigger-hops):]))
            for contrast in (F(1, 4), F(1, 2), F(1)):
                gain = contrast/2-contrast**2/8
                def sym(j):
                    cost = j**2 if j >= trigger and j % 2 == n % 2 else 0
                    return gain/(1+cost)
                S = sum(p*sym(arrival(i)) for i, p in enumerate(w))
                check("receiver loss bound", 0 <= gain-S <= gain*tail)
            if trigger > cut+hops:
                reject("transport to remote flash", all(trigger-arrival(i) > 0 for i in range(len(w))))
    for k in range(2, 48):
        # Failing cover d_e=2^(-e-1) reaches every station.
        time = sum(F(1, 2**(i+1)) for i in range(k))
        check("bounded-time escape", time == 1-F(1, 2**k))
        weights = [0]*k+[1]
        zero("normalized moving point", sum(weights)-1)
        reject("replace tightness by normalization", sum(weights[k//2:]) > F(1, 2))
    # The derivative of the null-referenced stroke is independent
    # of adding a primitive evaluated at fixed endpoints.
    r0, q0, q1 = sp.symbols("r0 q0 q1", real=True)
    h0 = sp.Function("h0")
    b0 = sp.Function("b0")
    action = h0(r0)+b0(q1)-b0(q0)
    zero("endpoint variation", action.diff(r0)-h0(r0).diff(r0))
    reject("move endpoint", action.subs(q1, r0).diff(r0) != h0(r0).diff(r0))

    print("Independent exact calibration calculations")
    for name, total in counts.items():
        print(f"  {name} = {total}")
    print(f"Positive checks {sum(counts.values())} in {len(counts)} groups")
    for name, total in bad.items():
        print(f"  rejected / {name} = {total}")
    print(f"Negative checks {sum(bad.values())} in {len(bad)} groups")
    print("FINITE CALIBRATION TESTS PASSED")
    return counts, bad


if __name__ == "__main__":
    calculations()
