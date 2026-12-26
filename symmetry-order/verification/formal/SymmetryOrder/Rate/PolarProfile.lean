import SymmetryOrder.Rate.TwoRates

noncomputable section

open Real Set MeasureTheory Filter Topology
open scoped ENNReal

namespace SymmetryOrder.Rate.Shape.Sharp

/-!
# The odd height map equidistributes the meridional response

Stretching in an azimuthal direction has square B. The product of
radial and azimuthal stretches is the height derivative a.
-/

namespace Rates

variable (w : Rates)

def h (z : ℝ) := w.p-w.q*z
def y (x : ℝ) := x * (1-(1-x^2)*w.h (x^2))
def a (z : ℝ) := 1-w.p + 3*(w.p+w.q)*z - 5*w.q*z^2
def B (z : ℝ) := 1 + 2*z*w.h z - z*(1-z)*(w.h z)^2
def remainder (z : ℝ) := w.h z - 2*z*w.q - z*(w.h z)^2
def volumeJac (z : ℝ) := w.a z * √(w.B z)
def u (z : ℝ) := 4*(√(w.B z)-1)

theorem derivative (x : ℝ) : HasDerivAt w.y (w.a (x^2)) x := by
  unfold y a h
  convert (hasDerivAt_id' x).mul ((hasDerivAt_const x (1:ℝ)).sub
    (((hasDerivAt_const x (1:ℝ)).sub ((hasDerivAt_id' x).pow 2)).mul
      ((hasDerivAt_const x w.p).sub (((hasDerivAt_id' x).pow 2).const_mul w.q)))) using 1
  norm_num
  ring

theorem endpoints : w.y (-1) = -1 ∧ w.y 1 = 1 ∧ ∀ x, w.y (-x) = -w.y x := by
  simp [y]

theorem angular_ratio (x : ℝ) :
    1-w.y x ^ 2 = (1-x^2)*w.B (x^2) := by
  unfold y B
  ring

theorem residual (z : ℝ) :
    w.B z - w.a z = (1-z)*w.remainder z := by
  unfold B a remainder h
  ring

theorem normal (z : ℝ) :
    w.target*w.a z = w.base+w.linear*z-w.quartic*z^2 := by
  have l : 0 < w.target := by linarith [w.sizes.1]
  have hp : w.target*w.p = w.linear/3-w.quartic/5 := by
    rw [p,mul_div_cancel₀ _ l.ne']
  have hq : w.target*w.q = w.quartic/5 := by rw [q,mul_div_cancel₀ _ l.ne']
  have t : w.target = w.base+w.linear/3-w.quartic/5 := rfl
  unfold a
  linear_combination (3*z-1)*hp+(3*z-5*z^2)*hq+t

theorem interval {z : ℝ} (hz : z ∈ Icc (0:ℝ) 1) :
    0 ≤ w.h z ∧ w.h z ≤ w.p ∧
    1/2 ≤ w.a z ∧ w.a z ≤ 2 ∧ 1 ≤ w.B z ∧ w.B z ≤ 5/4 ∧
    w.remainder z ≤ w.p := by
  obtain ⟨q,p,b,_⟩ := w.coeff
  obtain ⟨u,v⟩ := hz
  have l : 0 ≤ w.h z := by
    unfold h
    nlinarith
  have r : w.h z ≤ w.p := by unfold h; nlinarith
  have a' : 1/2 ≤ w.a z ∧ w.a z ≤ 2 := by
    have bz : z^2 ≤ 1 := by nlinarith
    have k := mul_nonneg (add_nonneg (q.trans p) q) u
    have m := mul_le_of_le_one_right (add_nonneg (q.trans p) q) v
    have t := mul_le_of_le_one_right q bz
    unfold a
    constructor <;> nlinarith [mul_nonneg q (sq_nonneg z)]
  have k : z*w.h z ≤ 1/1000 := (mul_le_of_le_one_left l v).trans (r.trans b)
  have c : (1-z)*w.h z ≤ 1 := by nlinarith
  have t := mul_le_of_le_one_right (mul_nonneg u l) c
  have m := mul_nonneg (mul_nonneg u (sub_nonneg.mpr v)) (sq_nonneg (w.h z))
  refine ⟨l,r,a'.1,a'.2,?_,?_,?_⟩
  · unfold B
    nlinarith [mul_nonneg u l]
  · unfold B
    linarith
  · unfold remainder
    nlinarith [mul_nonneg u (sq_nonneg (w.h z))]

theorem improve {z : ℝ} (hz : z ∈ Icc (0:ℝ) 1) : |w.u z| ≤ 1 := by
  have h := (w.interval hz).2.2.2.2
  have l : 1 ≤ √(w.B z) := by simpa using sqrt_le_sqrt h.1
  unfold u
  rw [abs_of_nonneg (by linarith)]
  nlinarith [sq_sqrt (by linarith [h.1] : 0 ≤ w.B z),h.2.1]

end Rates

end SymmetryOrder.Rate.Shape.Sharp
