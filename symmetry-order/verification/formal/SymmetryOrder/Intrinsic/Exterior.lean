import SymmetryOrder.Intrinsic.StarField
import SymmetryOrder.Intrinsic.Tail
import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals

noncomputable section

open Real Set MeasureTheory Filter

namespace SymmetryOrder.Intrinsic.Star.Body

/-!
# A convergent and a divergent exterior on the same geometry

r is areal radius. The proper measure of a shell is 4πr² dr/q.
All comparisons use the exact exterior curvature, including its
trace-free part, and the same value of the gravitational constant.
-/

variable (B : Body)

def variance (r : ℝ) := (36/5) * (B.m/r^3)^2

def vacuumCost (G k r : ℝ) :=
  (r^2/(2*G*B.outer r)) * response k 0 (B.variance r)

theorem signal (r : ℝ) :
    let V := diagonal (2*B.tide r) (-B.tide r) (-B.tide r)
    trace3 V = 0 ∧ spread V = B.variance r := by
  dsimp only
  rw [diagonal,pairwise]
  simp [trace3,variance,tide]
  constructor <;> ring

variable {G k r : ℝ} (hg : 0 < G)
include hg

theorem exterior_price (h : B.R ≤ r) (k c : ℝ) :
    let j := B.outsideJet r c
    (4*π*r^2/B.outer r)*density G k (gauss j.spatial j.speeds) = B.vacuumCost G k r := by
  obtain ⟨_,d,_,_⟩ := B.outside h
  have q : 0 < B.outer r := by linarith
  dsimp only
  rw [(B.exterior h c).2,density,(B.signal r).1,(B.signal r).2,charge,vacuumCost]
  field_simp
  ring

theorem price_nn (k : ℝ) (h : B.R ≤ r) : 0 ≤ B.vacuumCost G k r := by
  obtain ⟨_,d,_,_⟩ := B.outside h
  have q : 0 < B.outer r := by linarith
  exact mul_nonneg (by positivity) (response_nn _ _ (by unfold variance; positivity))

theorem flat_tail (h : B.R ≤ r) :
    B.m/G * r⁻¹ ≤ B.vacuumCost G 0 r := by
  obtain ⟨p,d,u,_⟩ := B.outside h
  have q : 0 < B.outer r := by linarith
  have m := B.mpos
  have a : 2*B.m/r^3 ≤ √(B.variance r) := by
    apply Real.le_sqrt_of_sq_le
    unfold variance
    rw [div_pow,mul_pow,div_pow]
    field_simp
    nlinarith
  rw [vacuumCost,response,abs_zero,zero_add,zero_pow (by decide : 2 ≠ 0),zero_add,sub_zero]
  apply le_trans _ (mul_le_mul_of_nonneg_left a (by positivity))
  field_simp
  linarith

theorem upper_tail (hk : 0 < k) (h : B.R ≤ r) :
    B.vacuumCost G k r ≤ (36*B.m^2/(5*G*k)) * (r^4)⁻¹ := by
  obtain ⟨p,d,_,_⟩ := B.outside h
  have q : 0 < B.outer r := by linarith
  have a : 0 ≤ B.variance r := by unfold variance; positivity
  have b := (Tails.estimate hk.le a 0).2
  rw [abs_zero,zero_add,Tails.excess] at b
  have c := div_le_div_of_nonneg_left a hk (le_add_of_nonneg_right (sqrt_nonneg (B.variance r)))
  rw [vacuumCost]
  apply le_trans (mul_le_mul_of_nonneg_left (b.trans c) (by positivity))
  unfold variance
  field_simp
  nlinarith [mul_le_mul_of_nonneg_left d (sq_nonneg B.m)]

end SymmetryOrder.Intrinsic.Star.Body
