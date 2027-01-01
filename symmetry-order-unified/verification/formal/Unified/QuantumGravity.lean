import Unified.FieldConservation
import Unified.GravitySystem

/-! Conservation on the physical test space for flat linearized gravity. -/
noncomputable section
namespace Unified.Einstein
open Cauchy Cosmos Set

variable {M V W A E : Type*} [TopologicalSpace M] [AddCommGroup V] [Module ℝ V]
  [AddCommGroup W] [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]
  [AddCommGroup E] [Module ℝ E] {d : Axis → E →ₗ[ℝ] E}

theorem quantum_gravity [TopologicalSpace A] (F : Realization M V W E d)
    (gen : (M → V) → A) (C : Set A) (ω η : Input A)
    (cm : Continuous (quantum ω η).miss) (ca : Continuous (quantum ω η).alarm)
    (comm : PartialCommutes d) {b : Band M}
    (cut : ∀ u ∈ regular F, ∀ v ∈ regular F, splice b.switch u v ∈ regular F)
    (waves : ∀ f ∈ regular F, HasCompactSupport f →
      WaveData F (1-b.switch) f ∧ WaveData F b.switch f)
    (eq : OnShell (linearGravity F comm) gen)
    (generates : Dense (↑(StarAlgebra.adjoin ℝ
      (C ∪ gen '' test (linearGravity F comm))) : Set A)) :
    (∀ w, einstein d (gauge d w) = 0) ∧
      CompletePair ω η (observables (linearGravity F comm) gen C b.region) :=
  ⟨pure_gauge d comm,field_costs _ gen C ω η cm ca eq (gravity_band F comm cut waves) generates⟩

end Unified.Einstein
