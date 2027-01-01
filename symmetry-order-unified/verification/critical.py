"""A reproducible four-hit example for §35.13. Python 3.10+, standard library.

This supplementary interval calculation uses rational endpoints. It is separate
from the general proof in Lean. Run with assertions enabled. Floating point is
used only to print human-readable bounds after all tests pass.

Write the state as I/2 + [[Z, X+iY], [X-iY, -Z]]/20 and let s=t/pi.
With k=2**(s/2), the coordinates are
  X = 4 (u cos(t) - v sin(t)) + kz
  Y = 3 + 2 (u sin(t) + v cos(t))
  Z = kz .
This is (327) in a rescaled basis. With lambda=ln(2)/(2*pi), the system
X'=-2(Y-3T)+lambda*Z, Y'=(X-Z)/2, Z'=lambda*Z, T'=0,
uses T=Re Tr(A), equal to 1 on our path. In particular one real-linear
generator acts on all the initial values. The eigenvalues are
1/2 ± sqrt(X²+Y²+Z²)/20. We solve for u,v,z and a common squared radius q.

At the four specified times the residual F is (X²+Y²+Z²-q)_i. Fix an
invertible rational matrix B. On the closed infinity-norm ball of radius r
about p, bound eta >= ||B F(p)|| and rho >= sup ||I - B DF||. If rho < 1
and eta + rho*r < r then x -> x - B F(x) is a contraction of the ball into
itself. Its fixed point is a zero because B is invertible. Every operation
in the checks below rounds outwards or is exact.
"""

from fractions import Fraction as F
from math import factorial

if not __debug__:
    raise RuntimeError("Run without -O so that all interval checks are enabled.")


class Interval:
    """Closed interval with exact endpoints, rounded outwards after multiplication."""

    grid = 10**32

    def __init__(self, lo, hi=None):
        self.lo = F(lo)
        self.hi = self.lo if hi is None else F(hi)
        assert self.lo <= self.hi

    @staticmethod
    def lift(x):
        return x if isinstance(x, Interval) else Interval(x)

    def __add__(self, other):
        b = self.lift(other)
        return Interval(self.lo + b.lo, self.hi + b.hi)

    __radd__ = __add__

    def __neg__(self):
        return Interval(-self.hi, -self.lo)

    def __sub__(self, other):
        return self + (-other)

    def __rsub__(self, other):
        return (-self) + other

    def __mul__(self, other):
        b = self.lift(other)
        vals = [a * c for a in (self.lo, self.hi) for c in (b.lo, b.hi)]
        d = self.grid
        # floor on the left and negative floor of the negative on the right
        return Interval(F((min(vals) * d) // 1, d), F(-((-max(vals) * d) // 1), d))

    __rmul__ = __mul__

    def mag(self):
        return max(abs(self.lo), abs(self.hi))

    def mid(self):
        return (self.lo + self.hi) / 2


def reciprocal_atan(n):
    # Bound atan(1/n) by two consecutive partial sums of its alternating series.
    assert n > 1
    a = F(0)
    for j in range(26):
        a += F((-1)**j, (2*j+1) * n**(2*j+1))
    return Interval(a, a + F(1, 53*n**53))


# Machin's identity. tan(4 atan(1/5))=120/119, and subtraction of
# atan(1/239) gives tangent 1 with the difference in (0,pi/2).
PI = 16 * reciprocal_atan(5) - 4 * reciprocal_atan(239)
assert F(314, 100) < PI.lo <= PI.hi < F(22, 7)


def small_angle(d):
    """Enclose cos(pi*d), sin(pi*d) using polynomials through degree 14."""
    x = PI * d
    assert x.mag() < F(1, 20)
    co, si, power = Interval(0), Interval(0), Interval(1)
    for j in range(15):
        term = F((-1)**(j//2), factorial(j)) * power
        if j % 2 == 0:
            co = co + term
        else:
            si = si + term
        power = power * x
    # Both 15th derivatives have absolute value at most 1.
    r = x.mag()**15 / factorial(15)
    return co + Interval(-r, r), si + Interval(-r, r)


def two_power(s):
    """Enclose 2**s by integer powers on a dyadic grid."""
    assert 0 <= s <= 2
    n, d = s.numerator, s.denominator
    step = 2**84
    target = (2**n) * step**d
    lo, hi = 0, 4*step + 1
    while hi-lo > 1:
        m = (hi+lo)//2
        if m**d <= target:
            lo = m
        else:
            hi = m
    assert lo**d <= target < hi**d
    return Interval(F(lo, step), F(hi, step))


def phase(count, offset):
    """Time is pi*(count/2 + offset/320)."""
    s = F(count, 2) + F(offset, 320)
    assert 0 < s < F(9, 4)
    co, si = small_angle(F(offset, 320))
    for _ in range(count):
        co, si = -si, co
    return co, si, two_power(s/2)


def row(data, p):
    co, si, k = data
    u, v, z, q = p
    Z = k*z
    X = 4*(co*u - si*v) + Z
    Y = 3 + 2*(si*u + co*v)
    value = X*X + Y*Y + Z*Z - q
    deriv = [8*X*co + 4*Y*si, -8*X*si + 4*Y*co, 2*(X+Z)*k, Interval(-1)]
    return value, deriv


def differences(data, p):
    """Recompute derivatives from values only, independently of the hand Jacobian.

    In the four parameters each residual has degree at most two. The centred
    difference with step one is therefore the exact derivative, with no Taylor
    error. With interval inputs it encloses the derivative throughout the box.
    """
    jac = []
    for j, analytic in enumerate(row(data, p)[1]):
        plus, minus = list(p), list(p)
        plus[j] = plus[j] + 1
        minus[j] = minus[j] - 1
        entry = F(1, 2)*(row(data, plus)[0] - row(data, minus)[0])
        assert max(analytic.lo, entry.lo) <= min(analytic.hi, entry.hi)
        jac.append(entry)
    return jac


def inverse(a):
    """Exact Gauss-Jordan elimination. Certify the inverse by multiplication."""
    n = len(a)
    ii = range(n)
    m = [a[i][:] + [F(i == j) for j in ii] for i in ii]
    for i in ii:
        k = max(range(i, n), key=lambda j: abs(m[j][i]))
        m[i], m[k] = m[k], m[i]
        pivot = m[i][i]
        assert pivot != 0
        m[i] = [v/pivot for v in m[i]]
        for j in ii:
            if j != i:
                coeff = m[j][i]
                m[j] = [x - coeff*y for x, y in zip(m[j], m[i])]
    b = [r[n:] for r in m]
    assert all(sum(b[i][k]*a[k][j] for k in ii) == (i == j) for i in ii for j in ii)
    return b


def check():
    hits = [phase(n, d) for n, d in [(0, 1), (1, -2), (2, 3), (4, -4)]]
    p = list(map(F, ("1.035611817731644", "-0.089737364574130",
                     "0.085350449271002", "25.981006414326416")))
    r = F(1, 10**10)
    box = [Interval(x-r, x+r) for x in p]
    centre = [row(h, p) for h in hits]
    B = inverse([[x.mid() for x in jac] for _, jac in centre])
    for h in hits:
        differences(h, p)
    # Use the independent value-only differences for the contraction bound.
    J = [differences(h, box) for h in hits]
    ii = range(4)
    eta = max(sum(B[i][j]*centre[j][0] for j in ii).mag() for i in ii)
    rho = max(sum((int(i == j) - sum(B[i][k]*J[k][j] for k in ii)).mag()
                  for j in ii) for i in ii)
    assert eta < F(1, 10**12) and rho < F(1, 10**6)
    assert rho < 1 and eta+rho*r < r
    u, v, z, q = box
    assert z.lo > 0 and 25 < q.lo <= q.hi < 26
    # For 0 <= s <= 9/4 the growth is at most 2**(9/8) < 9/4.
    assert 2**9 < F(9, 4)**8
    a = F(21, 20)
    assert u.mag()**2 + v.mag()**2 < a**2
    b = F(9, 4)*z.mag()
    # Both planar coordinates after rotation have magnitude at most a.
    upper = (4*a+b)**2 + (3+2*a)**2 + b**2
    assert upper < 49  # both eigenvalues are strictly greater than 3/20
    # The level changes at 3*pi/2. This is inside the window.
    val, _ = row(phase(3, 0), box)
    trough = val+q
    assert 0 < trough.lo <= trough.hi < 2
    print("PASS  shifted times in units of pi/320: 1, 158, 323, 636")
    print("eta < 1e-12, rho < 1e-6, box radius 1e-10, common q in (25,26)")
    print("On [0, 9*pi/4] both eigenvalues > 3/20. At 3*pi/2 radius^2 < 2.")
    print("Numerical bounds for eta, rho, radius^2:", float(eta), float(rho), float(upper))


if __name__ == "__main__":
    check()
