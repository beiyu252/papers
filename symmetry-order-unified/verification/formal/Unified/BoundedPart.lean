import Unified.HiddenFlow

/-! The bounded part of the observation space is invariant under
translations and closed under pointwise limits. This supplies a
bounded differentiation-invariant space without bounding the system. -/
noncomputable section
namespace Unified.Realization

open Set Filter Topology Module SymmetryOrderLaw Contact
open scoped Matrix.Norms.Operator

variable {V : Type} [NormedAddCommGroup V] [NormedSpace ℝ V] [FiniteDimensional ℝ V]

open Observations BoundedChain

def boundedFunctions : Submodule ℂ (ℝ → ℂ) where
  carrier := {f | Bounded f}
  zero_mem' := ⟨0,fun _ => le_of_eq (norm_zero)⟩
  add_mem' := by
    rintro f g ⟨r,hr⟩ ⟨s,hs⟩
    exact ⟨r+s,fun t => (norm_add_le _ _).trans (add_le_add (hr t) (hs t))⟩
  smul_mem' := by
    rintro c f ⟨r,hr⟩
    refine ⟨‖c‖*r,fun t => ?_⟩
    rw [Pi.smul_apply,norm_smul]
    exact mul_le_mul_of_nonneg_left (hr t) (norm_nonneg _)

def part (M : V →ₗ[ℝ] V) (v : V) :=
  Space (fun t => run M t v) ⊓ boundedFunctions

variable {M : V →ₗ[ℝ] V} {v : V}

instance partFinite (M : V →ₗ[ℝ] V) (v : V) : FiniteDimensional ℂ (part M v) := by
  haveI := finite (fun t => run M t v)
  exact Submodule.finiteDimensional_of_le (show part M v ≤ Space (fun t => run M t v)
    from inf_le_left)

theorem translate (f : part M v) (h : ℝ) : (fun t => f.val (t+h)) ∈ part M v := by
  constructor
  · obtain ⟨b,hb⟩ := f.2.1
    refine ⟨b.comp (run M h).toLinearMap,?_⟩
    rw [← hb]
    funext t
    change b (run M h (run M t v)) = b (run M (t+h) v)
    rw [add_comm,compose]
  · obtain ⟨r,hr⟩ := f.2.2
    exact ⟨r,fun t => hr (t+h)⟩

theorem derivative (f : part M v) :
    ∃ g : part M v, ∀ t, HasDerivAt f.val (g.val t) t := by
  obtain ⟨g,hg⟩ := invariant (ρ := fun t => run M t v) (differential M v)
    ⟨f.val,f.2.1⟩
  let q (h : ℝ) := (↑(h⁻¹) : ℂ) • ((fun t => f.val (t+h)) - f.val)
  have t : Tendsto q (𝓝[≠] 0) (𝓝 g.val) := by
    apply tendsto_pi_nhds.mpr
    intro x
    simp only [q,Pi.smul_apply,Pi.sub_apply,Complex.coe_smul]
    exact hasDerivAt_iff_tendsto_slope_zero.mp (hg x)
  have mem := (part M v).closed_of_finiteDimensional.mem_of_tendsto t
    (Eventually.of_forall fun h => (part M v).smul_mem _
      ((part M v).sub_mem (translate f h) f.2))
  exact ⟨⟨_,mem⟩,hg⟩

end Unified.Realization
