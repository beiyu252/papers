import SymmetryOrder.Gravity.Universe

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Radial

/-! # Polar chart, velocities, and a global lapse smooth through both poles -/
open Real
namespace Round

lemma join_d {s : ℝ → ℝ} {f : ℝ → E 3} {t b : ℝ} {v : E 3}
    (hs : HasDerivAt s b t) (hf : HasDerivAt f v t) :
    HasDerivAt (fun z => join (s z) (f z)) (join b v) t := by
  let C := PiLp.continuousLinearEquiv 2 ℝ (fun _ : Fin 4 => ℝ)
  have h : HasDerivAt (fun z => C (join (s z) (f z))) (C (join b v)) t := by
    rw [hasDerivAt_pi]
    intro i
    refine Fin.cases ?_ (fun j => ?_) i
    · exact hs
    · change HasDerivAt (fun z => join (s z) (f z) j.succ) (join b v j.succ) t
      simp only [rest]
      exact (PiLp.proj 2 (𝕜 := ℝ) (fun _ : Fin 3 => ℝ) j).hasFDerivAt.comp_hasDerivAt t hf
  exact C.symm.hasFDerivAt.comp_hasDerivAt t h

theorem motion {χ : ℝ → ℝ} {u : ℝ → Unit 3} {t b : ℝ} {v : E 3}
    (hχ : HasDerivAt χ b t) (hu : HasDerivAt (fun z => (u z).val) v t) (a : ℝ) :
    let y := fun z => (polar (χ z) (u z)).val
    DifferentiableAt ℝ y t ∧
    ‖a • deriv y t‖^2 = a^2 * (b^2 + sin (χ t)^2*‖v‖^2) := by
  have hn := hu.norm_sq
  simp only [unit,one_pow] at hn
  have hv : inner ℝ (u t).val v = 0 := by
    have h := hn.unique (hasDerivAt_const t (1:ℝ))
    linarith
  have h := join_d hχ.cos (hχ.sin.smul hu)
  refine ⟨h.differentiableAt,?_⟩
  change ‖a • deriv (fun z => join (cos (χ z)) (sin (χ z) • (u z).val)) t‖ ^ 2 = _
  have he : deriv (fun z => join (cos (χ z)) (sin (χ z) • (u z).val)) t =
      join (-sin (χ t)*b) (sin (χ t) • v + (cos (χ t)*b) • (u t).val) := h.deriv
  rw [he,add_comm (sin (χ t) • v),line_element _ _ _ _ _ hv]

end Round

namespace Closed.World

variable (W : World)

def globalLapse (t : ℝ) (y : Round.Sky) := 1 + W.b t * y.val 0

theorem global_polar (t χ : ℝ) (u : Round.Unit 3) :
    W.globalLapse t (Round.polar χ u) = W.lapse t χ := rfl

theorem global_bounds (t : ℝ) (y : Round.Sky) :
    3/4 ≤ W.globalLapse t y ∧ W.globalLapse t y ≤ 5/4 := by
  obtain ⟨χ,_,u,rfl⟩ := Round.cover y
  exact W.lapse_bounds t χ

open scoped Manifold ContDiff
theorem smooth_global (t : ℝ) : ContMDiff (𝓡 3) 𝓘(ℝ,ℝ) ∞ (W.globalLapse t) := by
  have he : ContMDiff (𝓡 3) 𝓘(ℝ,Round.E 4) ∞ (fun x : Round.Sky => x.val) := by
    haveI : Fact (Module.finrank ℝ (Round.E 4) = 3 + 1) := ⟨by simp [Round.E]⟩
    exact contMDiff_coe_sphere
  let p := PiLp.proj 2 (𝕜 := ℝ) (fun _ : Fin 4 => ℝ) 0
  exact contMDiff_const.add ((W.b t • p).contMDiff.comp he)

end Closed.World

end Radial

end SymmetryOrder

end
