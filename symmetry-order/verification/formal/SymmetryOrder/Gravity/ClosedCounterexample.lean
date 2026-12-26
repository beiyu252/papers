import SymmetryOrder.Gravity.PolarMetric
import SymmetryOrder.Gravity.CalibrationFreedom
import SymmetryOrder.Gravity.Stress

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Radial.Closed

/-!
# A single closed countermodel to uniqueness, §§18–19

The same world supplies the manifold, local geometry, matter components,
Killing obstruction, invariant readings and two competing extensions.
The parameter family is nonempty for every positive radius and G.
-/

open Real Chart Frame Frame.Axis
open scoped Manifold ContDiff

namespace World

variable (W : World)

/-- The three necessary Killing components already preclude a globally
timelike solution, allowing arbitrary angular components at a fixed angle. -/
def obstructionToTimeSymmetry :=
  ∀ F L : Component, W.KillingEntries F L → ∀ U V : Component,
    ¬ ∀ t χ, χ ∈ Ioo (0:ℝ) π →
      W.gtt t χ * F (t,χ)^2 + W.a^2*L (t,χ)^2 + U (t,χ)^2 + V (t,χ)^2 < 0

def fieldModel :=
  ∀ t χ c d, sin χ ≠ 0 →
    let J := W.jet t χ c d
    J.ein time time = 8*π*W.G*W.density ∧
    J.ein ray ray = 8*π*W.G*W.pressure t χ ∧
    J.ein pol pol = 8*π*W.G*W.pressure t χ ∧
    J.ein azi azi = 8*π*W.G*W.pressure t χ ∧
    J.ein time ray = 0 ∧ |W.pressure t χ| < W.density

def model :=
  (IsManifold (𝓡 3) ω Round.Sky ∧ (𝓡 3).boundary Round.Sky = ∅) ∧
  @CompactSpace Round.Sky (Round.intrinsic 4 W.size).toPseudoMetricSpace.toUniformSpace.toTopologicalSpace ∧
  (∀ t, ContMDiff (𝓡 3) 𝓘(ℝ,ℝ) ∞ (W.globalLapse t) ∧
    ∀ y, 3/4 ≤ W.globalLapse t y ∧ W.globalLapse t y ≤ 5/4) ∧
  W.fieldModel ∧ W.obstructionToTimeSymmetry ∧
  (∀ t t' c d f g s, W.record t c d s Spatial.symmetric + W.record t c d s Spatial.ordered =
    W.record t' f g s Spatial.symmetric + W.record t' f g s Spatial.ordered) ∧
  (logIntegral W.S = ENNReal.ofReal (π^3/√2) ∧ logIntegral W.O = 0) ∧
  (∃ m n : ℝ, 0 < m ∧ m < n ∧ W.extendsTo m ∧ W.extendsTo n) ∧
  ¬ ∃! m : ℝ, 0 < m ∧ W.extendsTo m

theorem countermodel : W.model := by
  obtain ⟨hM,hb,hc,_⟩ := Round.closed_space W.size
  refine ⟨⟨hM,hb⟩,hc,fun t => ⟨W.smooth_global t,W.global_bounds t⟩,?_,
    fun _ _ h => h.not_timelike,W.conservation,W.logs,W.separated,W.not_unique⟩
  intro t χ c d hχ
  obtain ⟨e,p,q,r,f,_⟩ := W.field_equations t χ c d hχ
  exact ⟨e,p,q,r,f,W.dominant t χ⟩

/-- The constant-lapse variant has the same spatial counts. At unit
lapse its ordinary sigma-model stress matches all Einstein components. -/
theorem constant_variant (χ c : ℝ) (hχ : sin χ ≠ 0) :
    let J := W.jet 0 χ c 0
    J.a = 0 ∧ J.nxx = 0 ∧
    J.ein time time = 8*π*W.G*(3*W.C) ∧
    J.ein ray ray = 8*π*W.G*(-W.C) ∧
    J.ein pol pol = 8*π*W.G*(-W.C) ∧
    J.ein azi azi = 8*π*W.G*(-W.C) ∧
    Variation.stress (Variation.sphere W.a) (fun X => -W.a^2*W.C*X)
      ![3*W.C,-W.C,-W.C,-W.C] := by
  obtain ⟨e,p,q,r,_⟩ := W.field_equations 0 χ c 0 hχ
  have hp : W.pressure 0 χ = -W.C := by rw [pressure,lapse_zero];ring
  rw [hp] at p q r
  exact ⟨by simp [jet,slope,b],by simp [jet,hessian,b],e,p,q,r,
    Variation.round_stress W.size W.C⟩

end World

theorem counterexample {a G : ℝ} (ha : 0 < a) (hg : 0 < G) :
    ∃ W : World, W.a = a ∧ W.G = G ∧ W.model :=
  let W : World := ⟨a,G,1/4,ha,hg,by norm_num,le_rfl⟩
  ⟨W,rfl,rfl,W.countermodel⟩

end Radial.Closed

end SymmetryOrder

end
