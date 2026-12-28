import SymmetryOrder.Intrinsic.Infinity
import SymmetryOrder.Intrinsic.Similarity
import SymmetryOrder.Intrinsic.Tidal

noncomputable section

open Real MeasureTheory Set

namespace SymmetryOrder.Intrinsic.Star.Body

open Spherical Tidal

/-!
# A scale-covariant reference on a vacuum exterior

Use the recovered inverse squared radius. No asymptotic subtraction
or length in external units is required. The comparison is made on
the exact exterior of the same regular star as in the fixed-bias test.
-/

def pivot (d : ℝ) (p : Jet) := d * inverseArea p.round p.dT p.dX

theorem covariance {b : ℝ} (h : 0 < b) (d P t x m v : ℝ) :
    response (d*inverseArea (b^2*P) (b^3*t) (b^3*x)) (b^2*m) ((b^2)^2*v) =
      b^2 * response (d*inverseArea P t x) m v := by
  rw [weights h,mul_left_comm d (b^2),similarity (by positivity : 0 < b^2)]

variable (B : Body) {G d r : ℝ}

theorem reference (h : B.R ≤ r) (d c : ℝ) :
    pivot d (B.outsideJet r c) = d/r^2 := by
  have p := (B.outside h).1
  have w := B.mpos
  have n : (B.outsideJet r c).round ≠ 0 := by
    rw [(B.outside_curvature h c).1,tide]
    positivity
  rw [pivot,recovers (vacuum _ (B.exterior h c).1) n]
  change d*(1/r^2) = _
  ring

def adaptive (G d r : ℝ) := B.vacuumCost G (d/r^2) r

theorem observable (hg : 0 < G) (h : B.R ≤ r) (c d : ℝ) :
    let j := B.outsideJet r c
    (4*π*r^2/B.outer r)*density G (pivot d j) (gauss j.spatial j.speeds) =
      B.adaptive G d r := by
  dsimp only
  rw [B.reference h d c,B.exterior_price hg h,adaptive]

theorem measurable_adaptive (G d : ℝ) : Measurable (B.adaptive G d) := by
  unfold adaptive vacuumCost response outer variance
  fun_prop

variable (hg : 0 < G) (hd : 0 < d)
include hg hd

theorem quadratic (h : B.R ≤ r) :
    0 ≤ B.adaptive G d r ∧ B.adaptive G d r ≤ (36*B.m^2/(5*G*d)) * (r^2)⁻¹ := by
  have p := (B.outside h).1
  refine ⟨B.price_nn hg _ h, (B.upper_tail hg (by positivity : 0 < d/r^2) h).trans_eq ?_⟩
  field_simp

theorem finite : IntegrableOn (B.adaptive G d) (Ioi B.R) := by
  have g : IntegrableOn (fun x : ℝ => (x^2)⁻¹) (Ioi B.R) := by
    have a := integrableOn_Ioi_rpow_of_lt (by norm_num : -(2:ℝ) < -1) B.radius
    have e : EqOn (fun x : ℝ => x ^ (-(2:ℝ))) (fun x : ℝ => (x^2)⁻¹) (Ioi B.R) := by
      intro x hx
      have p := B.radius.trans (mem_Ioi.mp hx)
      dsimp only
      rw [Real.rpow_neg p.le,show (2:ℝ) = (↑(2:ℕ):ℝ) by norm_num,Real.rpow_natCast]
    exact a.congr_fun e measurableSet_Ioi
  apply (g.const_mul (36*B.m^2/(5*G*d))).mono' (B.measurable_adaptive G d).aestronglyMeasurable
  filter_upwards [ae_restrict_mem measurableSet_Ioi] with x hx
  obtain ⟨a,b⟩ := B.quadratic hg hd (mem_Ioi.mp hx).le
  rw [Real.norm_eq_abs,abs_of_nonneg a]
  exact b

end SymmetryOrder.Intrinsic.Star.Body
