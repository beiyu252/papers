import Unified.BoundedChain
import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
import Mathlib.Analysis.Complex.Polynomial.Basic

/-!
The operator here acts on scalar observations of one trajectory. It need
not be semisimple on the full matrix space.
-/
noncomputable section
namespace Unified.BoundedChain

open Module

variable {S : Submodule ℂ (ℝ → ℂ)}

theorem no_chain (T : End ℂ S) (bd : ∀ f : S, Bounded f.val)
    (dt : ∀ (f : S) t, HasDerivAt f.val ((T f).val t) t)
    (w : ℂ) (f : S) (h : (T - w • 1) ((T - w • 1) f) = 0) : (T - w • 1) f = 0 := by
  let g := (T - w • 1) f
  have eg : T g = w • g := sub_eq_zero.mp h
  apply Subtype.ext
  refine reflection (w := w) (bd f) (bd g) ?_ ?_
  · intro t
    have e : w * f.val t + g.val t = (T f).val t :=
      add_sub_cancel _ _
    rw [e]
    exact dt f t
  · intro t
    have e := dt g t
    rw [eg] at e
    exact e

theorem kernel_stable (A : End ℂ S) (hs : ∀ f, A (A f) = 0 → A f = 0)
    (k : ℕ) (f : S) (he : (A^k) f = 0) : A f = 0 := by
  induction k generalizing f with
  | zero =>
    rw [pow_zero, End.one_apply] at he
    rw [he,map_zero]
  | succ n ih =>
    rw [pow_succ, End.mul_apply] at he
    exact hs _ (ih _ he)

theorem finite_modes [FiniteDimensional ℂ S] (T : End ℂ S) (bd : ∀ f : S, Bounded f.val)
    (dt : ∀ (f : S) t, HasDerivAt f.val ((T f).val t) t) :
    ∃ m : Finset S, (∀ f ∈ m, ∃ w : ℂ, T f = w • f) ∧ Submodule.span ℂ (m : Set S) = ⊤ := by
  let U : Set S := {f | ∃ w : ℂ, T f = w • f}
  have ht : Submodule.span ℂ U = ⊤ := by
    apply top_unique
    rw [← T.iSup_maxGenEigenspace_eq_top]
    apply iSup_le
    intro w f hf
    obtain ⟨k,hk⟩ := (T.mem_maxGenEigenspace w f).mp hf
    exact Submodule.subset_span (show f ∈ U from
      ⟨w,sub_eq_zero.mp (kernel_stable _ (no_chain T bd dt w) k f hk)⟩)
  obtain ⟨m,ms,_,hm,_⟩ := Submodule.exists_finset_span_eq_linearIndepOn ℂ U
  exact ⟨m,fun _ e => ms e,hm.trans ht⟩

end Unified.BoundedChain
