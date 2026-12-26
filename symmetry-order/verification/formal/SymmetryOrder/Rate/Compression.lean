import SymmetryOrder.Rate.Bounds

noncomputable section

open Real Set MeasureTheory
open scoped ENNReal

namespace SymmetryOrder.Rate.Shape
namespace Lens

/-!
# A comparison map for the two sheared events

The four numbers are the components of the fixed polar vector in the
orthonormal frame (position, two tangents, surface normal) in ℝ⁴.
At both events the spatial metric is the unit round metric.
The comparison map contracts the polar coordinate in ℝ⁴ and projects
back to the unit sphere. The estimates below do not use a mass bound.
-/

structure Frame where
  x : ℝ
  u : ℝ
  v : ℝ
  n : ℝ
  unit : x^2 + u^2 + v^2 + n^2 = 1

theorem Frame.bounds (b : Frame) : b.x^2 ≤ 1 ∧ b.n^2 ≤ 1 := by
  constructor <;> nlinarith [b.unit,sq_nonneg b.x,sq_nonneg b.u,sq_nonneg b.v,sq_nonneg b.n]

def shrink (ε : ℝ) := 13/5*ε^2
def weight (d x : ℝ) := √(1-d)/(1-d*x^2)^2
def jac (d : ℝ) (b : Frame) := √(1-d+d*b.n^2) / (√(1-d*b.x^2))^3

/-- k is +1 for the first visit and -1 for the second. -/
def principal (k : ℝ) (b : Frame) := 2+k*(1-b.x^2)

def D (k : ℝ) (b : Frame) :=
  principal k b * (principal k b - 3*k*(b.u^2+b.v^2))

def K (ε k : ℝ) (b : Frame) := 1 + ε^2*D k b

theorem small_d {ε : ℝ} (h : small ε) :
    0 ≤ shrink ε ∧ shrink ε ≤ 1/1000 ∧ shrink ε ^ 2 ≤ ε^2/20 := by
  have t : ε^2 ≤ 1/40000 := by nlinarith [h.1,h.2]
  unfold shrink
  exact ⟨by positivity,by linarith,by nlinarith [mul_le_mul_of_nonneg_right t (sq_nonneg ε)]⟩

theorem visit_bounds (b : Frame) :
    4*b.x^2+6*b.n^2 ≤ D 1 b ∧ 1 ≤ D (-1) b := by
  have q : b.u^2 + b.v^2 = 1-b.x^2-b.n^2 := by linarith [b.unit]
  have ux := b.bounds.1
  unfold D principal
  constructor
  · rw [q]
    nlinarith [mul_nonneg (sub_nonneg.mpr ux) (sq_nonneg b.x),
      mul_nonneg (sub_nonneg.mpr ux) (sq_nonneg b.n)]
  · apply one_le_mul_of_one_le_of_one_le
    · nlinarith [sq_nonneg b.x]
    · nlinarith [sq_nonneg b.x,sq_nonneg b.u,sq_nonneg b.v]

theorem density {d x : ℝ} (a : 0 ≤ d) (b : d ≤ 1/1000) (hx : x^2 ≤ 1) :
    1-d ≤ weight d x := by
  have h : 0 < 1-d*x^2 := by nlinarith
  have k : 0 ≤ 1-d := by linarith
  have e : (1-d*x^2)^2 ≤ 1 := by
    have u : 1-d*x^2 ≤ 1 := by nlinarith [mul_nonneg a (sq_nonneg x)]
    nlinarith
  rw [weight,le_div_iff₀ (by positivity)]
  apply le_trans (mul_le_of_le_one_right k e)
  nlinarith [Real.sq_sqrt k,Real.sqrt_nonneg (1-d)]

theorem stretch {z : ℝ} (a : 0 ≤ z) (b : z ≤ 1/1000) :
    1 ≤ (1+20/13*z)*(√(1-z))^3 := by
  have e : 0 < 1-z := by linarith
  have h : 1-3*z ≤ (1-z)^3 := by nlinarith [mul_nonneg (sq_nonneg z) (show 0 ≤ 3-z by linarith)]
  have p : 1+40/13*z ≤ (1+20/13*z)^2 := by nlinarith
  have f := mul_le_mul p h (by linarith) (sq_nonneg _)
  have g : 1 ≤ (1+20/13*z)^2 * (1-z)^3 := by nlinarith
  have eq : (1-z)^3 = ((√(1-z))^3)^2 := by
    rw [← pow_mul,show (3:ℕ)*2 = 2*3 by decide,pow_mul,Real.sq_sqrt e.le]
  rw [eq,← mul_pow] at g
  have pos : 0 ≤ (1+20/13*z)*(√(1-z))^3 := by positivity
  nlinarith

theorem area_change {d : ℝ} (a : 0 ≤ d) (b : d ≤ 1/1000) (f : Frame) :
    jac d f ≤ 1-d/2+d*f.n^2/2+20/13*d*f.x^2 := by
  have e : d*f.x^2 ≤ 1/1000 := by nlinarith [f.bounds.1]
  have t : 0 < 1-d*f.x^2 := by linarith
  have k : 0 ≤ 1-d+d*f.n^2 := by nlinarith [mul_nonneg a (sq_nonneg f.n)]
  have u : 1-d+d*f.n^2 ≤ 1 := by nlinarith [f.bounds.2]
  have less : √(1-d+d*f.n^2) ≤ 1 := by
    simpa using Real.sqrt_le_sqrt u
  have sub : √(1-d+d*f.n^2) ≤ 1-d/2+d*f.n^2/2 := by
    nlinarith [Real.sq_sqrt k, sq_nonneg (1-√(1-d+d*f.n^2))]
  calc
    jac d f ≤ √(1-d+d*f.n^2) * (1+20/13*(d*f.x^2)) := by
      rw [jac,div_le_iff₀ (by positivity),mul_assoc]
      exact le_mul_of_one_le_right (by positivity) (stretch (by positivity) e)
    _ ≤ 1-d/2+d*f.n^2/2+20/13*d*f.x^2 := by
      nlinarith [mul_le_mul_of_nonneg_right less (show 0 ≤ 20/13*(d*f.x^2) by positivity)]

theorem comparison {ε : ℝ} (h : small ε) (b : Frame) :
    jac (shrink ε) b + 13/10*ε^2 ≤ K ε 1 b ∧ 1 + ε^2 ≤ K ε (-1) b := by
  obtain ⟨a,c,_⟩ := small_d h
  have e := area_change a c b
  unfold K
  unfold shrink at e ⊢
  constructor
  · nlinarith [mul_le_mul_of_nonneg_left (visit_bounds b).1 (sq_nonneg ε),
      mul_nonneg (sq_nonneg ε) (sq_nonneg b.n)]
  · nlinarith [mul_le_mul_of_nonneg_left (visit_bounds b).2 (sq_nonneg ε)]

end Lens
end SymmetryOrder.Rate.Shape
