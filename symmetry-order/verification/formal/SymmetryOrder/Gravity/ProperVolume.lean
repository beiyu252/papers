import SymmetryOrder.Gravity.Distance

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Radial.Data

/-!
# The field constraint and the measured integrals in proper distance ξ

The factor 4π r² is the area of the symmetry sphere. The local
gravitational weight dr/dξ is kept separate from this area.
-/

open Real Frame Frame.Axis
variable {G : ℝ} (D : Data G)

def sphereIntegral (f : ℝ → ℝ) : ℝ≥0∞ :=
  ∫⁻ ξ in Ioi (0:ℝ), ENNReal.ofReal (4*π*D.r ξ^2*f (D.x ξ))

def angularRecord (X : ℝ → Spatial.M → ℝ) (s : ℝ) :=
  D.sphereIntegral (fun z => X s (JetPlanes (localFrame D.q D.dq D.J z))/s^3)

def totalRecord (s : ℝ) :=
  D.angularRecord Spatial.symmetric s + D.angularRecord Spatial.ordered s

def energy := D.sphereIntegral (fun z => D.q z*D.ρ z)
def inertia := D.sphereIntegral D.ρ
def correction := D.sphereIntegral (fun z => (1-D.q z)*D.ρ z)

theorem change_variables (f : ℝ → ℝ) :
    D.sphereIntegral f = integralPlus (fun z => D.spatial.properVolume z*f z) := by
  have h := lintegral_image_eq_lintegral_abs_deriv_mul
    (s := Ioi 0) (f := D.x) (f' := fun ξ => 3*D.r ξ^2*D.q (D.x ξ))
    measurableSet_Ioi (fun ξ hξ => (D.x_deriv (show 0 < ξ from hξ).le).hasDerivWithinAt)
    D.coordinate.2 (fun z => ENNReal.ofReal (D.spatial.properVolume z*f z))
  rw [D.coordinate.1] at h
  rw [sphereIntegral,integralPlus,h]
  apply lintegral_congr_ae
  filter_upwards [ae_restrict_mem measurableSet_Ioi] with ξ hξ
  have hq := D.increasing _ (D.x_pos hξ)
  rw [← ENNReal.ofReal_mul (abs_nonneg _),abs_of_nonneg (by positivity)]
  congr 1
  change _ = _ * ((4*π/3)*(D.q (D.x ξ))⁻¹*f _)
  field_simp

theorem channels (s : ℝ) :
    D.angularRecord Spatial.symmetric s = D.spatial.symmetry D.J s ∧
    D.angularRecord Spatial.ordered s = D.spatial.order D.J s := by
  constructor <;> rw [angularRecord,change_variables] <;> apply integralPlus_congr <;>
    intro z _ <;> simp only [Slice.properVolume,Slice.frameAt,spatial,localFrame] <;> ring

theorem record_eq : D.totalRecord = D.reading := by
  funext s
  exact congrArg₂ (· + ·) (D.channels s).1 (D.channels s).2

theorem energy_eq : D.energy = D.massEnergy := by
  rw [energy,D.change_variables]
  exact integralPlus_congr (fun _ _ => by ring)

theorem inertia_eq : D.inertia = D.localEnergy := D.change_variables _

theorem correction_eq : D.correction = D.binding := by
  rw [correction,D.change_variables]
  exact integralPlus_congr (fun _ _ => by ring)

theorem balance : D.energy + D.correction = D.inertia := by
  rw [energy_eq,inertia_eq,correction_eq,D.accounting]

theorem eq20 {ξ : ℝ} (hξ : 0 < ξ) :
    let z := D.x ξ
    let j := localFrame D.q D.dq D.J z
    j.kt = (1-D.q z^2)/D.r ξ^2 ∧
    j.kr = -deriv (D.q ∘ D.x) ξ / D.r ξ ∧
    j.kt+2*j.kr = 8*π*G*D.ρ z ∧
    D.spatial.enclosed z = D.r ξ^3*j.kt/(2*G) ∧
    HasDerivAt (D.spatial.enclosed ∘ D.x)
      (4*π*D.r ξ^2*D.q z*D.ρ z) ξ := by
  have hx := D.x_pos hξ
  have hr := D.r_pos hξ
  have he : radius (D.x ξ) = D.r ξ := radius_of_cube hr.le
  let K := localFrame D.q D.dq D.J (D.x ξ)
  have h₁ : K.kt = (1-D.q (D.x ξ)^2)/D.r ξ^2 := by
    simp only [K,Jet.kt,localFrame,he,div_pow,sub_div]
  have h₂ : K.kr = -deriv (D.q ∘ D.x) ξ / D.r ξ := by
    rw [(D.radial_second hξ).deriv]
    simp only [K,Jet.kr,localFrame,he]
    field_simp
  have h₃ := D.normal _ hx
  rw [Jet.einstein] at h₃
  refine ⟨h₁,h₂,h₃,?_,?_⟩
  · rw [Slice.enclosed,he]
    change D.r ξ * (1-D.q (D.x ξ)^2) / (2*G) = D.r ξ^3 * K.kt / (2*G)
    rw [h₁]
    field_simp
  · have h := (D.spatial.enclosed_rate hx).comp ξ (D.x_deriv hξ.le)
    refine h.congr_deriv ?_
    have hq := D.increasing _ hx
    change D.spatial.cluster.p (D.x ξ) * _ = _
    rw [← D.rate_eq hx]
    unfold properRate Slice.properVolume
    change D.q _ * (4*π/3*(D.q _)⁻¹*D.ρ _) * _ = _
    field_simp

theorem proper_ball {u : ℝ} (hu : 0 ≤ u) :
    (∫⁻ ξ in Ioc (0:ℝ) u, ENNReal.ofReal (4*π*D.r ξ^2*D.q (D.x ξ)*D.ρ (D.x ξ))) =
    ENNReal.ofReal (D.spatial.enclosed (D.x u)) := by
  have hh : Monotone D.x :=
    ((show Odd 3 from by decide).strictMono_pow.comp D.chart.symm.strictMono).monotone
  have hz : D.x 0 = 0 := by simp [x,D.radius_center]
  have hc : Continuous D.x := D.chart.symm.continuous.pow 3
  have hm : ContinuousOn (D.spatial.enclosed ∘ D.x) (Icc (0:ℝ) u) :=
    D.spatial.cluster.cm.comp hc.continuousOn
      (fun _ h => hz.symm.le.trans (hh h.1))
  let f := fun ξ => 4*π*D.r ξ^2*D.q (D.x ξ)*D.ρ (D.x ξ)
  have hd : ∀ ξ ∈ Ioo (0:ℝ) u, HasDerivAt (D.spatial.enclosed ∘ D.x) (f ξ) ξ :=
    fun ξ h => (D.eq20 h.1).2.2.2.2
  have hp {ξ : ℝ} (h : 0 < ξ) : 0 ≤ f ξ := by
    have := D.increasing _ (D.x_pos h)
    have := D.matter _ (D.x_pos h)
    unfold f
    positivity
  have hi := intervalIntegral.integrableOn_deriv_of_nonneg hm hd (fun _ h => hp h.1)
  have hn : 0 ≤ᵐ[volume.restrict (Ioc (0:ℝ) u)] f :=
    (ae_restrict_mem measurableSet_Ioc).mono (fun _ h => hp h.1)
  change (∫⁻ ξ in Ioc (0:ℝ) u, ENNReal.ofReal (f ξ)) = _
  rw [← ofReal_integral_eq_lintegral_ofReal hi hn,← intervalIntegral.integral_of_le hu,
    intervalIntegral.integral_eq_sub_of_hasDerivAt_of_le hu hm hd
      ((intervalIntegrable_iff_integrableOn_Ioc_of_le hu).mpr hi),
    Function.comp_apply,Function.comp_apply,hz]
  change ENNReal.ofReal (_ - D.spatial.cluster.m 0) = _
  rw [D.spatial.cluster.center,sub_zero]

end Radial.Data

end SymmetryOrder

end
