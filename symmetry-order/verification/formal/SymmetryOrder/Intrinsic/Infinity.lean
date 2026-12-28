import SymmetryOrder.Intrinsic.Exterior
import SymmetryOrder.Intrinsic.Convergence

noncomputable section

open Real Set MeasureTheory Filter
open scoped ENNReal

namespace SymmetryOrder.Intrinsic.Star.Body

/-!
# Finiteness of the proper-volume exterior

This is a Lebesgue integral on the entire unbounded exterior.
The proof has no large-radius cutoff.
-/

variable (B : Body) {G k : ℝ} (hg : 0 < G)

theorem measurable (G k : ℝ) : Measurable (B.vacuumCost G k) := by
  unfold vacuumCost response outer variance
  fun_prop

include hg

theorem divergent : ¬ IntegrableOn (B.vacuumCost G 0) (Ioi B.R) := by
  intro h
  have p := B.mpos
  have a : IntegrableOn (fun x : ℝ => x⁻¹) (Ioi B.R) := by
    apply (h.const_mul (G/B.m)).mono' measurable_inv.aestronglyMeasurable
    filter_upwards [ae_restrict_mem measurableSet_Ioi] with x hx
    have r := B.radius.trans (mem_Ioi.mp hx)
    rw [Real.norm_eq_abs,abs_of_pos (by positivity : 0 < x⁻¹)]
    have b := B.flat_tail hg (mem_Ioi.mp hx).le
    change x⁻¹ ≤ G/B.m * B.vacuumCost G 0 x
    apply le_trans _ (mul_le_mul_of_nonneg_left b (by positivity : 0 ≤ G/B.m))
    field_simp
    exact le_rfl
  exact not_IntegrableOn_Ioi_inv a

theorem integrable (hk : 0 < k) : IntegrableOn (B.vacuumCost G k) (Ioi B.R) := by
  have g : IntegrableOn (fun x : ℝ => (x^4)⁻¹) (Ioi B.R) := by
    have a := integrableOn_Ioi_rpow_of_lt (by norm_num : -(4:ℝ) < -1) B.radius
    have e : EqOn (fun x : ℝ => x ^ (-(4:ℝ))) (fun x : ℝ => (x^4)⁻¹) (Ioi B.R) := by
      intro x hx
      have p := B.radius.trans (mem_Ioi.mp hx)
      dsimp only
      rw [Real.rpow_neg p.le,show (4:ℝ) = (↑(4:ℕ):ℝ) by norm_num,Real.rpow_natCast]
    exact a.congr_fun e measurableSet_Ioi
  apply (g.const_mul (36*B.m^2/(5*G*k))).mono' (B.measurable G k).aestronglyMeasurable
  filter_upwards [ae_restrict_mem measurableSet_Ioi] with x hx
  have e := (mem_Ioi.mp hx).le
  rw [Real.norm_eq_abs,abs_of_nonneg (B.price_nn hg k e)]
  exact B.upper_tail hg hk e

theorem precise (hk : 0 ≤ k) :
    Tails.finite (volume.restrict (Ioi B.R)) (B.vacuumCost G k) ↔ 0 < k := by
  have n : 0 ≤ᵐ[volume.restrict (Ioi B.R)] B.vacuumCost G k := by
    filter_upwards [ae_restrict_mem measurableSet_Ioi] with x hx
    exact B.price_nn hg k (mem_Ioi.mp hx).le
  have e := hasFiniteIntegral_iff_ofReal n
  unfold Tails.finite bulk
  rw [← e]
  constructor
  · intro f
    refine hk.lt_of_ne ?_
    intro a
    subst k
    exact B.divergent hg ⟨(B.measurable G 0).aestronglyMeasurable,f⟩
  exact fun h => (B.integrable hg h).hasFiniteIntegral

end SymmetryOrder.Intrinsic.Star.Body
