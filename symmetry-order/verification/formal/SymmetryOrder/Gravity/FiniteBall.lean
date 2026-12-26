import SymmetryOrder.Gravity.Experiment

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Radial

/-!
# Finite spheres, with the exact volume and binding terms in (20)

No smoothness at the coordinate endpoint is lost by using x = r³.
Only continuity of the mass at the center is needed for the integral.
-/

open Real
variable {G : ℝ} {X : ℝ}

theorem Cluster.mass_ball (C : Cluster G) (hX : 0 ≤ X) :
    (∫⁻ x in Ioc (0:ℝ) X, ENNReal.ofReal (C.p x)) = ENNReal.ofReal (C.m X) := by
  have hc : ContinuousOn C.m (Icc 0 X) := C.cm.mono Icc_subset_Ici_self
  have hd : ∀ x ∈ Ioo (0:ℝ) X, HasDerivAt C.m (C.p x) x :=
    fun x hx => C.deriv x hx.1
  have hi := intervalIntegral.integrableOn_deriv_of_nonneg hc hd
    (fun x hx => C.density x hx.1)
  have hn : 0 ≤ᵐ[volume.restrict (Ioc (0:ℝ) X)] C.p :=
    (ae_restrict_mem measurableSet_Ioc).mono (fun x hx => C.density x hx.1)
  rw [← ofReal_integral_eq_lintegral_ofReal hi hn,
    ← intervalIntegral.integral_of_le hX,intervalIntegral.integral_eq_sub_of_hasDerivAt_of_le
      hX hc hd ((intervalIntegrable_iff_integrableOn_Ioc_of_le hX).mpr hi),
    C.center,sub_zero]

namespace Data
variable (D : Data G)

def properRate (x : ℝ) := D.spatial.properVolume x*D.ρ x
def properBall (X : ℝ) := ∫⁻ x in Ioc (0:ℝ) X, ENNReal.ofReal (D.properRate x)
def boundBall (X : ℝ) := ∫⁻ x in Ioc (0:ℝ) X, ENNReal.ofReal ((1-D.q x)*D.properRate x)
def massBall (X : ℝ) := ∫⁻ x in Ioc (0:ℝ) X, ENNReal.ofReal (D.q x*D.properRate x)

lemma rate_eq {x : ℝ} (hx : 0 < x) :
    D.q x * D.properRate x = D.spatial.cluster.p x := by
  rw [properRate,← D.density_eq hx]
  exact D.spatial.density_identity hx

lemma local_positive {x : ℝ} (hx : 0 < x) : 0 ≤ D.properRate x :=
  nonneg_of_mul_nonneg_right ((D.rate_eq hx).symm ▸ D.spatial.cluster.density x hx)
    (D.increasing x hx)

theorem ball_value (hX : 0 ≤ X) :
    D.massBall X = ENNReal.ofReal (D.spatial.enclosed X) := by
  refine Eq.trans ?_ (D.spatial.cluster.mass_ball hX)
  apply lintegral_congr_ae
  filter_upwards [ae_restrict_mem measurableSet_Ioc] with x hx
  rw [D.rate_eq hx.1]

theorem ball_accounting (X : ℝ) : D.massBall X + D.boundBall X = D.properBall X := by
  have hm : ContinuousOn (fun x => D.q x * D.properRate x) (Ioc 0 X) :=
    (D.spatial.cluster.cp.mono Ioc_subset_Ioi_self).congr (fun _ hx => D.rate_eq hx.1)
  rw [massBall,boundBall,properBall,← lintegral_add_left'
    (f := fun x => ENNReal.ofReal (D.q x*D.properRate x))
    ((ENNReal.continuous_ofReal.comp_continuousOn hm).aemeasurable measurableSet_Ioc)]
  apply lintegral_congr_ae
  filter_upwards [ae_restrict_mem measurableSet_Ioc] with x hx
  have hp := D.local_positive hx.1
  have hq : D.q x ≤ 1 := (D.spatial.q_eq hx.1).symm.le.trans (D.spatial.cluster.q_le hx.1)
  rw [← ENNReal.ofReal_add (mul_nonneg (D.increasing _ hx.1).le hp)
    (mul_nonneg (sub_nonneg.mpr hq) hp)]
  congr 1
  ring

theorem ball_finite (hX : 0 ≤ X) :
    D.properBall X ≤ ENNReal.ofReal 2 * D.massBall X ∧ D.properBall X < ∞ := by
  have h : D.properBall X ≤ ENNReal.ofReal 2 * D.massBall X := by
    rw [properBall,massBall,← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
    apply lintegral_mono_ae
    filter_upwards [ae_restrict_mem measurableSet_Ioc] with x hx
    rw [← ENNReal.ofReal_mul (by norm_num),← mul_assoc]
    have hp : 1 ≤ 2 * D.q x := by
      have hq := D.weak _ hx.1
      nlinarith [D.increasing _ hx.1]
    exact ENNReal.ofReal_le_ofReal (le_mul_of_one_le_left (D.local_positive hx.1) hp)
  refine ⟨h,h.trans_lt ?_⟩
  rw [D.ball_value hX]
  exact lt_top_iff_ne_top.mpr (ENNReal.mul_ne_top ENNReal.ofReal_ne_top ENNReal.ofReal_ne_top)

theorem calibrated_ball (P : Apparatus G) (hX : 0 < X) :
    D.massBall X = ENNReal.ofReal (P.F (radius X) (D.spatial.cluster.spinSq X)) ∧
    D.massBall X + D.boundBall X = D.properBall X ∧ D.properBall X < ∞ :=
  ⟨by rw [P.measured hX,D.ball_value hX.le];rfl,
    D.ball_accounting X,(D.ball_finite hX.le).2⟩

end Data

end Radial

end SymmetryOrder

end
