import SymmetryOrder.Gravity.MetricCurvature
import SymmetryOrder.Gravity.ConservationTheorem

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Radial

/-!
# Starting with metric functions and the local Einstein equations

One chart is evaluated at one time. The parameter q is dr/dξ expressed
as a function of r³. The two frame equations are imposed on the Einstein
tensor calculated by differentiating the metric. The inverse radial
coordinate, an energy density on r³, and the data for the recovery
theorem are constructed. No spatial integral occurs in the input.
-/

open Real Frame Frame.Axis

structure EinsteinInput (G : ℝ) where
  grav : 0 < G
  g : MetricChart
  t : ℝ
  proper : g.L = 1
  center : g.r 0 = 0
  continuous : ContinuousOn g.r (Ici 0)
  regular : ∀ ξ > 0, g.Regular t ξ (π/2)
  q : ℝ → ℝ
  flat : q 0 = 1
  qcont : ContinuousOn q (Ici 0)
  dqcont : ContinuousOn (deriv q) (Ioi 0)
  qdiff : ∀ z > 0, DifferentiableAt ℝ q z
  speed : ∀ ξ > 0, HasDerivAt g.r (q (g.r ξ ^ 3)) ξ
  increasing : ∀ z > 0, 0 < q z
  weak : ∀ z > 0, 2/3 < q z ^ 2
  ρ : ℝ → ℝ
  matter : ∀ ξ > 0, 0 ≤ ρ ξ
  normal : ∀ ξ > 0, g.einstein t ξ (π/2) time time = 8*π*G*ρ ξ
  radial : ∀ ξ > 0, g.einstein t ξ (π/2) ray ray = 0

namespace EinsteinInput

variable {G : ℝ} (S : EinsteinInput G)
def X (ξ : ℝ) := (S.g.r ξ)^3

theorem xpos {ξ : ℝ} (h : 0 < ξ) : 0 < S.X ξ :=
  pow_pos (S.regular ξ h).radius 3

theorem separation {a b : ℝ} (ha : 0 ≤ a) (hb : a < b) :
    (b-a)/2 < S.g.r b-S.g.r a := by
  obtain ⟨c,hc,he⟩ := exists_hasDerivAt_eq_slope S.g.r (fun ξ => S.q (S.X ξ)) hb
    (S.continuous.mono (Icc_subset_Ici_self.trans (Ici_subset_Ici.mpr ha)))
    (fun ξ h => S.speed ξ (ha.trans_lt h.1))
  have hz := S.xpos (ha.trans_lt hc.1)
  have h : 1/2 < S.q (S.X c) := by nlinarith [S.weak _ hz,S.increasing _ hz]
  rw [he,lt_div_iff₀ (sub_pos.mpr hb)] at h
  linarith

theorem covers {z : ℝ} (hz : 0 < z) : ∃ ξ > 0, S.X ξ = z := by
  have hr := radius_pos hz
  have hu : radius z ≤ S.g.r (2*radius z) := by
    have h := S.separation le_rfl (show 0 < 2*radius z by positivity)
    rw [S.center] at h
    linarith
  obtain ⟨ξ,hξ,h⟩ := intermediate_value_Icc (show 0 ≤ 2*radius z by positivity)
    (S.continuous.mono Icc_subset_Ici_self)
    (show radius z ∈ Icc (S.g.r 0) (S.g.r (2*radius z)) from
      ⟨by rw [S.center]; exact hr.le,hu⟩)
  refine ⟨ξ,lt_of_le_of_ne hξ.1 ?_,by rw [X,h,radius_cube hz.le]⟩
  intro he
  rw [← he,S.center] at h
  exact hr.ne h

def ξ (z : ℝ) : ℝ := if hz : 0 < z then (S.covers hz).choose else 0

theorem index_spec {z : ℝ} (hz : 0 < z) : 0 < S.ξ z ∧ S.X (S.ξ z) = z := by
  rw [ξ,dif_pos hz]
  exact (S.covers hz).choose_spec

theorem index_left {x : ℝ} (hx : 0 < x) : S.ξ (S.X x) = x := by
  obtain ⟨hξ,he⟩ := S.index_spec (S.xpos hx)
  have hh := (show Odd 3 from by decide).pow_injective he
  rcases lt_trichotomy (S.ξ (S.X x)) x with h | h | h
  · have := S.separation hξ.le h
    linarith
  · exact h
  have := S.separation hx.le h
  linarith

theorem position {z : ℝ} (hz : 0 < z) : S.g.r (S.ξ z) = radius z :=
  (show Odd 3 from by decide).pow_injective
    ((S.index_spec hz).2.trans (radius_cube hz.le).symm)

theorem q_eq {x : ℝ} (hx : 0 < x) : S.g.q x = S.q (S.X x) := by
  rw [MetricChart.q,(S.speed x hx).deriv,S.proper,div_one]
  rfl

theorem q_rate {x : ℝ} (hx : 0 < x) :
    deriv S.g.q x = deriv S.q (S.X x)*(3*S.g.r x^2*S.q (S.X x)) := by
  have he : S.g.q =ᶠ[𝓝 x] S.q ∘ S.X := (lt_mem_nhds hx).mono (fun _ h => S.q_eq h)
  have hd : HasDerivAt S.X (3*S.g.r x^2*S.q (S.X x)) x := by
    simpa only [Nat.cast_ofNat,Nat.reduceSub,X] using (S.speed x hx).pow 3
  exact (((S.qdiff _ (S.xpos hx)).hasDerivAt.comp x hd).congr_of_eventuallyEq he).deriv

end EinsteinInput

end Radial

end SymmetryOrder

end
