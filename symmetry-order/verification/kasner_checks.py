"""Independent checks for Appendix E, from the three coordinate scale factors.

The algebra starts with a general diagonal metric. The second calculation
uses angular quadrature and complete elliptic integrals separately. Only
the exact residuals enter the symbolic counters.
"""

import mpmath as mp
import sympy as s
import review_checks as audit
import directional_checks as chart

check = audit.check
u = s.Symbol("u", positive=True)
den = u**2 + u + 1
p, q, r = (u + 1) / den, -u / den, u * (u + 1) / den


def coordinate():
    t = chart.t
    a, b, c = [s.Function(name, positive=True)(t) for name in ("a", "b", "c")]
    g = s.diag(-1, a * a, b * b, c * c)
    inv, curvature, ric = chart.curvature(g)
    H = [x.diff(t) / x for x in (a, b, c)]
    check(
        "All Ricci components from a diagonal coordinate metric",
        inv * g - s.eye(4),
        inv * ric
        - s.diag(
            sum(k.diff(t) + k * k for k in H), *(k.diff(t) + k * sum(H) for k in H)
        ),
    )
    check(
        "Vacuum without external stress on the ordered Kasner sector",
        p + q + r - 1,
        p * p + q * q + r * r - 1,
        p * q + q * r + r * p,
        *[(e * (p + q + r) - e) for e in (p, q, r)],
        p * r - (q * q - q),
        (r - p) ** 2 - (1 - q) * (1 + 3 * q),
        r / p - u,
    )
    x, v, z = s.symbols("x v z", real=True)
    level = v + (1 - s.cos(v)) * s.sin(x) / 2
    zx = level.diff(x)
    jac = s.Matrix([[1, 0], [0, 1], [zx, 0]])
    tile = jac.T * g[1:, 1:] * jac
    slope = c * zx / a
    check(
        "Induced metric, spatial area and degree-one period",
        tile - s.diag(a**2 * (1 + slope**2), b**2),
        tile.det() - (a * b) ** 2 * (1 + slope**2),
        level.diff(v) - 1 - s.sin(v) * s.sin(x) / 2,
        level.subs(v, v + 2 * s.pi) - level - 2 * s.pi,
    )
    tangent = [0, 1, 0, z]
    section = sum(
        g[i, i] * tangent[i] * tangent[j] * curvature(i, 2, j, 2)
        for i in (1, 3)
        for j in (1, 3)
    ) / (b * b * (a * a + c * c * z * z))
    check(
        "Curvature of the tilted plane in coordinates",
        section
        - H[1] * (a * a * H[0] + z * z * c * c * H[2]) / (a * a + c * c * z * z),
        H[1] * H[0] - curvature(1, 2, 1, 2) / (b * b),
        H[1] * H[2] - curvature(3, 2, 3, 2) / (b * b),
    )
    induced = s.diag(a * a + c * c * z * z, b * b)
    check(
        "Proper-time determinant agrees with the ambient contraction",
        (induced.inv() * induced.diff(t) / 2).det() - section,
    )


def spectral():
    a, b, c, d, e, f, z = s.symbols("a b c d e f z", real=True)
    K = s.Matrix([[a, d, f], [d, b, e], [f, e, c]])
    identity = s.eye(3)
    m = s.trace(K) / 3
    H = K - m * identity
    v = s.trace(H * H)
    phi = (1 + s.sqrt(5)) / 2
    vectors = []
    for j in (-1, 1):
        vectors += [(1, j * phi, 0), (0, 1, j * phi), (j * phi, 0, 1)]

    def Q(M):
        return (
            sum((s.Matrix(i).dot(M * s.Matrix(i)) / (1 + phi**2)) ** 2 for i in vectors)
            / 6
        )

    check(
        "Three spectral scores using six actual rays",
        Q(K) - m**2 - 2 * v / 15,
        Q(K - identity) - Q(K) - 1 + 2 * m,
        15 * Q((H + H * H).applyfunc(s.expand)) - 2 * v - 12 * H.det() - 2 * v**2,
        (z * identity - K).det() - (z - m) ** 3 + v * (z - m) / 2 + H.det(),
    )
    A = s.diag(a, a, 0)
    B = s.diag(0, a, a)
    check(
        "Isospectral tensors on one prescribed tangent plane",
        *[
            Q(C) - Q(D)
            for C, D in ((A, B), (A - identity, B - identity), (A + A * A, B + B * B))
        ],
        A[:2, :2].det() - B[:2, :2].det() - a * a,
    )
    x, lam = s.symbols("x lam", real=True)
    P = s.diag(p, q, r)
    check(
        "All unshifted histories at one reference and the additional gain",
        s.trace(P**3) - 1 - 3 * p * q * r,
        s.trace(P**4) - 1 - 4 * p * q * r,
        Q(x * P) - x * x / 5,
        Q(x * P + lam * x * x * (P**2))
        - x * x * (1 + lam * x) ** 2 / 5
        - 4 * lam * x**3 * (3 + 2 * lam * x) * p * q * r / 15,
        P.det() - q**3 + q**2,
    )


def shape():
    y, z, h, F, J, w, k, lam = s.symbols("y z h F J w k lam", positive=True)
    w1 = s.sqrt(1 + y * h)
    w2 = s.sqrt(1 + z * h)
    check(
        "Pointwise support for the square of the mean area weight",
        ((lam * lam + 1) * w2 + (y - z) * h / w2 - 2 * lam * w1) * w2
        - (w1 - lam * w2) ** 2,
        3 * (w**4 - k**4)
        - 4 * k * (w**3 - k**3)
        - (w - k) ** 2 * (3 * w**2 + 2 * w * k + k * k),
        w1 - y * h / w1 - 1 / w1,
    )
    A = s.sqrt(F) * F - 1
    B = s.sqrt(F) * y * J
    check(
        "Weighted integrand and variation retaining both endpoint masses",
        w1 * (p + r * y * h) / (1 + y * h) - p * w1 - (r - p) * y * h / w1,
        s.sqrt(F) * (p * F + (r - p) * y * J) - p - p * A - (r - p) * B,
        (-q) * (p * A + (r - p) * B) - u * (u + 1) * (A + (u - 1) * B) / den**2,
        den**2 - u**3 * (u + 1) - u**3 - 3 * u**2 - 2 * u - 1,
    )
    de = (1 + 3 * r) / 2
    check(
        "Scaling of the two time limits",
        s.Rational(3, 2) * (p + q) - 2 + de,
        de - 2 * (r - p) - (1 - r + 4 * p) / 2,
        de - s.Rational(3, 2) * (r - p) - (1 + 3 * p) / 2,
        3 * p / 8 + (r - p) / 2 - (4 * r - p) / 8,
        s.pi ** s.Rational(3, 2) * (2 / s.pi) ** s.Rational(3, 2) - s.sqrt(2) ** 3,
    )
    check(
        "Angular mean at small slope and the sharp slope exponents at u=2",
        s.integrate(s.cos(z) ** 2, (z, 0, 2 * s.pi)) / (2 * s.pi) - s.Rational(1, 2),
        s.integrate(abs(s.cos(z)), (z, 0, 2 * s.pi)) / (2 * s.pi) - 2 / s.pi,
        ((1 - r + 4 * p) / 2).subs(u, 2) - s.Rational(13, 14),
        ((1 + 3 * p) / 2).subs(u, 2) - s.Rational(8, 7),
        ((4 * r - p) / 8).subs(u, 2) - s.Rational(3, 8),
    )


def precision():
    x, lam, val = s.symbols("x lam val", positive=True)
    base = x * x * (1 + lam * x) ** 2 / 5
    resp = 4 * lam * x**3 * (3 + 2 * lam * x) / 15
    target = base + resp * p * q * r
    check(
        "Uniform gain error without a compact set of test settings",
        -p * q * r * den**3 - (u * (u + 1)) ** 2,
        den**3
        - u**4 * (u + 1) ** 2
        - ((den**2 - (u * (u + 1)) ** 2) * u**2 + (u + 1) * den**2),
        8 * (1 + base) / 3 - resp - 8 * s.S.One / 3 - 4 * x**2 * (2 + lam * x) / 15,
        val / (1 + target)
        - val / (1 + base)
        + val * resp * p * q * r / ((1 + base) * (1 + target)),
    )

    # Positive contraction f, two coordinates and one scalar sample.
    f = -q
    X, Z = f * (1 + f), f * (r - p)
    D = -(p * q * r)
    A, B = s.symbols("A B", positive=True)
    check(
        "Unit-slice energy and squares of the two scaled coordinates",
        D - f**2 * (1 + f),
        X**2 - D * (1 + f),
        Z**2 - D * (1 - 3 * f),
        f * (p * A + (r - p) * B) - A * (X - Z) / 2 - B * Z,
        1 + target.subs({lam: 1, x: 1}) - (9 * s.S.One / 5 - 4 * D / 3),
    )
    j, k = s.symbols("j k", positive=True)
    d, e = j**2 * (1 + j), k**2 * (1 + k)
    a, b = (9 * s.S.One / 5 - 4 * m / 3 for m in (d, e))
    check(
        "Difference identities for the upper and lower precision bounds",
        (val / a - val / b) * a * b - 4 * val * (d - e) / 3,
        d - e - (j - k) * (j**2 + (j + k) * (1 + k)),
        d * (1 - 3 * j) - e * (1 - 3 * k) - (d - e) * (1 - 3 * j) + 3 * e * (j - k),
        d * (1 + j) - e * (1 + k) - (d - e) * (1 + j) - e * (j - k),
        9 * u**4 - den**2 - (u - 1) * (2 * u + 1) * (3 * u**2 + den),
    )


def integrals():
    """Compare direct weighted mass integration to an elliptic-integral reduction."""
    with mp.workdps(46):
        examples = {}
        for k in (2, 10, 1000):
            n = mp.mpf(k)
            d = n * n + n + 1
            P, Q, T = (n + 1) / d, -n / d, n * (n + 1) / d
            for t in [mp.mpf(1) / 100, mp.mpf(1), mp.mpf(100)]:
                a, b, c = t**P, t**Q, t**T
                y = (c / a) ** 2

                def sample(level):
                    def slope2(x):
                        return y * level**2 * mp.cos(x) ** 2

                    def density(x):
                        return a * b * mp.sqrt(1 + slope2(x))

                    def sectional(x):
                        return Q * (P + T * slope2(x)) / (t * t * (1 + slope2(x)))

                    area = 8 * mp.pi * mp.quad(density, [0, mp.pi / 2])
                    signed = (
                        8
                        * mp.pi
                        * mp.quad(lambda x: density(x) * sectional(x), [0, mp.pi / 2])
                    )
                    return (area / (4 * mp.pi)) ** mp.mpf("1.5") * signed / (2 * area)

                ref = 2 * abs(sample(0) - sample(1))
                F = 2 * mp.ellipe(-y) / mp.pi
                H = 2 * mp.ellipk(-y) / mp.pi
                A = F * mp.sqrt(F) - 1
                B = mp.sqrt(F) * (F - H)
                reduced = (
                    (mp.pi * a * b) ** mp.mpf("1.5")
                    * (-Q)
                    * (P * A + (T - P) * B)
                    / (t * t)
                )
                if not (ref > 0 and abs(ref - reduced) < ref * mp.mpf("1e-34")):
                    raise ArithmeticError((k, t, ref, reduced))
                examples[k, int(100 * t)] = ref
            print(
                f"  u={k}  E at t=0.01,1,100  "
                + "  ".join(mp.nstr(examples[k, i], 14) for i in (1, 100, 10000))
            )
        ratio = examples[2, 100] / examples[1000, 100]
        if not (221 < ratio < 222):
            raise ArithmeticError(ratio)
        print("  Unit-slice ratio u=2 vs u=1000  " + mp.nstr(ratio, 14))
        print(
            "Nine numerical comparisons, relative tolerance 1e-34. These checks are not proofs of quadrature error."
        )


if __name__ == "__main__":
    print(f"SymPy {s.__version__}, mpmath {mp.__version__}")
    coordinate()
    spectral()
    shape()
    precision()
    integrals()
    print(
        f"PASS: {audit.group_count} groups, {audit.zero_count} exact scalar residuals."
    )
