import Unified.ClosedTorus

/-! A direct checklist for the von Neumann algebra extension. -/
noncomputable section
namespace Unified.Paper
open Set Slab Radiation Torus Coherent FLRW Cosmos Amplify MeasureTheory

section
variable {I J H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]

theorem T95 (S : StarSubalgebra ℂ (H →L[ℂ] H))
    {ω η : Input (H →L[ℂ] H)} {x : Pile I H} {y : Pile J H}
    (hx : Implements ω x) (hy : Implements η y) :
    let E := quantum ω η
    let M := generated S
    (S : Set (H →L[ℂ] H)) ⊆ (M : Set (H →L[ℂ] H)) ∧
    (∀ N : VonNeumannAlgebra H,
      (S : Set (H →L[ℂ] H)) ⊆ (N : Set (H →L[ℂ] H)) →
      (M : Set (H →L[ℂ] H)) ⊆ (N : Set (H →L[ℂ] H))) ∧
    Emulates E M E S ∧ EqOn (profile E S) (profile E M) (Ioo 0 1) ∧
    (∀ ν, total E S ν = total E M ν) ∧ kosaki E S = kosaki E M :=
  ⟨sub_generated S,smallest S,normal_recovery S hx hy,same_information S hx hy⟩

end

theorem T96 :
    ∃ (H : Type) (_ : NormedAddCommGroup H) (_ : InnerProductSpace ℂ H) (_ : CompleteSpace H)
      (F : Modes freq) (G : Family width H), Demonstrates F G ∧ ClosedResult F G ∧
        ¬FiniteDimensional ℂ H ∧
        ∀ (t : ℝ) (x : Phase ModeIndex) (v : H), Continuous fun r : ℝ => readout F G t (r • x) v := by
  obtain ⟨H,n,h,c,F,G,D,dim,reg⟩ := regular_infinite
  exact ⟨H,n,h,c,F,G,D,closed_signal F G,dim,reg⟩

end Unified.Paper
