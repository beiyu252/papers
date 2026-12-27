import SymmetryOrder.Directional.QuantumTotal

noncomputable section

namespace SymmetryOrder.Directional.Filtered

open Prediction Rate
open Axes (Six)

open Survey Rate.Tomography

/-!
# From isolation to the quantum survey with independently filtered copies
-/

variable {A B D I X J : Type*} [CStarAlgebra A] [po : PartialOrder A] [so : StarOrderedRing A]
    [Ring B] [StarRing B] [Algebra ℝ B] [StarModule ℝ B]
    [Ring D] [StarRing D] [Algebra ℝ D] [StarModule ℝ D]
    [NormedAddCommGroup X] [NormedSpace ℝ X]
    {j : ℝ → B →⋆ₐ[ℝ] A} (p q : State A)
    (ω : State D) {ι W : Type*} [LinearOrder ι] (C : W → ι → Option (Instrument D X J))
    (G r : ℝ) (H c : Six ℝ) (S₀ : Set ι)
    (sep : distinguish p q) (pos : ∀ w l g, C w l = some g → ∀ t, 0 < weight ω (g.face t).B)

include po so sep

omit [Algebra ℝ D] [StarModule ℝ D] in
theorem control (law : ∀ t, Universal (j t)) (t : ℝ)
    (B₀ : D) (Y : Six (selfAdjoint D)) :
    let i := saved p q j r H c
    0 < i ∧ S ω B₀ (detector p q j t) Y + O ω B₀ (detector p q j t) Y = i := by
  have h := transfer p q j law r H c t 0 0
  rw [(Axes.formula _ _ _).2.2] at h
  exact ⟨lit p q j cstar sep law r H c,((settings _ _ _ _).2.2).trans h⟩

include pos

theorem chain (M : Response.Network j I) (iso : M.isolated) (t u : ℝ) :
    let i := saved p q j r H c
    (∀ s, Universal (j s)) ∧ 0 < i ∧
    (∀ s B₀ Y, S ω B₀ (detector p q j s) Y + O ω B₀ (detector p q j s) Y = i) ∧
    Result ω (detector p q j) C G i S₀ t u := by
  have h := isolate M iso
  have hp := lit p q j cstar sep h r H c
  have hc (s : ℝ) : (detector p q j s).I = saved p q j r H c :=
    (Axes.formula _ 0 0).2.2.symm.trans (transfer p q j h r H c s 0 0)
  exact ⟨h,hp,fun s B₀ Y => (control p q ω r H c sep h s B₀ Y).2,
    both ω (detector p q j) C G _ S₀ hp hc pos t u⟩

end SymmetryOrder.Directional.Filtered
