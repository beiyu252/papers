import Unified.SolutionGravity

/-! Only a test against a smooth field needs an integral. An algebraic
projection extends these pairings for convenience. The values on tests
are independent of every such extension. -/
noncomputable section
namespace Unified.Einstein
open Finset

variable {E : Type*} [AddCommGroup E] [Module ℝ E] {d : Axis → E →ₗ[ℝ] E}

theorem extend_tests (C : Submodule ℝ E) (stable : ∀ i, ∀ f ∈ C, d i f ∈ C)
    (p : C →ₗ[ℝ] E →ₗ[ℝ] ℝ)
    (sym : ∀ f g : C, p f g = p g f)
    (parts : ∀ i, ∀ f : C, ∀ h, p ⟨d i f,stable i _ f.property⟩ h = -p f (d i h)) :
    ∃ B : Testing d, B.tests = C ∧ ∀ f : C, ∀ h, B.pair f h = p f h := by
  obtain ⟨K,hK⟩ := C.exists_isCompl
  let P := C.linearProjOfIsCompl K hK
  let R := C.subtype.comp P
  let A := p.comp P
  let q := A + A.flip - (A.flip.comp R).flip
  have ev : ∀ x y, q x y = p (P x) y + p (P y) x - p (P x) (P y) := fun _ _ => rfl
  have agree : ∀ f : C, ∀ y, q f y = p f y := by
    intro f y
    rw [ev,show P f = f from Submodule.linearProjOfIsCompl_apply_left hK f,sym (P y) f]
    ring
  have sq : ∀ x y, q x y = q y x := by
    intro x y
    rw [ev,ev,sym (P x) (P y),add_comm]
  have sp : ∀ i, ∀ f ∈ C, ∀ h, q (d i f) h = -q f (d i h) := by
    intro i f hf h
    exact (agree ⟨d i f,stable i _ hf⟩ h).trans
      ((parts i ⟨f,hf⟩ h).trans (congrArg Neg.neg (agree ⟨f,hf⟩ (d i h))).symm)
  exact ⟨⟨C,stable,q,sq,sp⟩,rfl,agree⟩

theorem same_test_probe (B D : Testing d) (agree : ∀ x ∈ B.tests, ∀ y, B.pair x y = D.pair x y)
    {f : TensorField E} (hf : TestTensor B f) (h : TensorField E) :
    probe B f h = probe D f h := by
  have c : contraction f ∈ B.tests :=
    B.tests.sum_mem fun i _ => B.tests.smul_mem _ (hf i i)
  rw [probe,probe,agree _ c]
  congr 1
  refine sum_congr rfl fun i _ => sum_congr rfl fun j _ => ?_
  rw [agree _ (hf i j)]

end Unified.Einstein
