import SymmetryOrder.Quantum.ThreeHalves

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Density

/-!
# From a positive operator and one normalized diagonal to Eqs. (2) and (4)

One and the same set of coordinates works at every scale, in every
unitary orientation, also for finite rank with an arbitrary kernel.
Neither an eigenbasis nor compactness is an input.
-/

open Levels Levels.State Radial

variable {H J : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
    (A : H →L[ℂ] H) (b : HilbertBasis J ℂ H)

def InverseRoot (c : ℝ) (B : H →L[ℂ] H) :=
  B.IsPositive ∧ B^2 * (1 + (c:ℂ) • A^2) = 1

def PowerThreeHalves (C : H →L[ℂ] H) := C.IsPositive ∧ C^2 = A^3

theorem density_theorem (ha : A.IsPositive)
    (tr : HasSum (fun j => inner ℂ (b j) (A (b j))) 1) :
    ∃ d : Coordinates H, A = d.T ∧ IsCompactOperator A ∧
      HasSum (fun j => ‖A (b j)‖^2) d.ρ.purity ∧
      (∃! C, PowerThreeHalves A C) ∧ PowerThreeHalves A d.threeHalves ∧
      HasSum (fun j => inner ℂ (b j) (d.threeHalves (b j))) (d.traceValue:ℂ) ∧
      logIntegral d.ρ.D = ENNReal.ofReal (kappa*d.traceValue) ∧
      logIntegral d.ρ.D ≤ ENNReal.ofReal kappa ∧
      (∀ s : ℝ, 0 < s → d.ρ.D s = ENNReal.ofReal (s*d.ρ.F (s^4))) ∧
      ∀ (c : ℝ) (hc : 0 ≤ c),
        (∃! B, InverseRoot A c B) ∧
        (∀ B, InverseRoot A c B → d.Y c = A * B) ∧
        (d.Y c).IsPositive ∧ HasSum (fun j => ‖d.Y c (b j)‖^2) (d.ρ.F c) ∧
        d.ρ.F c ≤ d.ρ.purity ∧ d.ρ.purity ≤ 1 ∧
        ∀ (U : H ≃ₗᵢ[ℂ] H) (P Q : Columns J H → Columns J H),
          (∀ v, inner ℂ (P v) (v-P v) = 0) → (∀ v, inner ℂ (Q v) (v-Q v) = 0) →
          (∀ x, (d.rotate U).T (U x) = U (A x) ∧ (d.rotate U).Y c (U x) = U (d.Y c x)) ∧
          let x := d.columnSignal b hc
          let y := (d.rotate U).columnSignal b hc
          ‖P x‖^2 + ‖x-P x‖^2 = d.ρ.F c ∧
          ‖Q y‖^2 + ‖y-Q y‖^2 = ‖P x‖^2 + ‖x-P x‖^2 := by
  obtain ⟨d,rfl⟩ := Coordinates.exists_of_normalized b ha tr
  have ht : PowerThreeHalves d.T d.threeHalves :=
    ⟨d.threeHalves_pos,d.threeHalves_square⟩
  obtain ⟨hts,hl,hu⟩ := d.eq4 b
  refine ⟨d,rfl,compact_of_trace _ b ha tr.summable,d.purity b,
    ⟨_,ht,fun _ h => d.threeHalves_unique h.1 h.2⟩,ht,hts,hl,hu,fun _ hs => d.ρ.density hs,?_⟩
  intro c hc
  obtain ⟨hp,hs,hf,hr⟩ := d.eq2 hc b
  refine ⟨⟨d.root c,⟨d.root_positive hc,d.root_identity hc⟩,
    fun _ h => d.root_unique hc h.1 h.2⟩,?_,hp,hs,hf,hr,?_⟩
  · intro B h
    rw [d.root_unique hc h.1 h.2]
    exact d.response_formula hc
  intro U P Q hP hQ
  exact ⟨d.covariance hc U,d.split hc b P hP,
    ((d.rotate U).split hc b Q hQ).trans (d.split hc b P hP).symm⟩

end Density

end SymmetryOrder

end
