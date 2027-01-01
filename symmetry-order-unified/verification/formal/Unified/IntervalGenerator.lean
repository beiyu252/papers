import Unified.LinearConsistency
import Unified.HermitianSpace

/-! Eliminate the existential quantifier on the observed generator.
Only interior data are used in the consistency test. -/
noncomputable section
namespace Unified.Relations

open Set Module SymmetryOrderLaw Window Contact
open scoped Matrix.Norms.Operator

variable {V W : Type} [AddCommGroup V] [Module ℝ V] [AddCommGroup W] [Module ℝ W]
  {T : Type} {X : T → V} {Y : T → W} {r : ℕ}

open Incidence

variable {I : Type} [Fintype I] {A : ℝ → Mat I} {J : Set ℝ}

def Check (A : ℝ → Mat I) (J : Set ℝ) (r : ℕ) : Prop :=
  Consistent r (fun t : interior J => A t) (fun t => deriv A t)

def Regular (A : ℝ → Mat I) (J : Set ℝ) : Prop :=
  ContinuousOn A J ∧ ∀ t ∈ interior J, DifferentiableAt ℝ A t

theorem on_graph (hj : J.OrdConnected) (reg : Regular A J)
    {L : End ℝ (Mat I)} (e : ∀ t : interior J, L (A t) = deriv A t) :
    Solves L A J := by
  refine ⟨hj,reg.1,fun t ht => ?_⟩
  rw [show L (A t) = deriv A t from e ⟨t,ht⟩]
  exact (reg.2 t ht).hasDerivAt

theorem forced {L : End ℝ (Mat I)} (d : Solves L A J) (r : ℕ) :
    Regular A J ∧ Check A J r :=
  ⟨⟨d.continuous,fun t ht => (d.equation t ht).differentiableAt⟩,
    necessary L fun t => (d.equation t t.2).deriv.symm⟩

theorem general (hj : J.OrdConnected) :
    (∃ L, Solves L A J) ↔ Regular A J ∧ Check A J (2 * Fintype.card I ^ 2) := by
  refine ⟨fun ⟨_,d⟩ => forced d _,?_⟩
  rintro ⟨reg,h⟩
  have e : 2 * Fintype.card I ^ 2 = finrank ℝ (Mat I) := by
    unfold Mat
    rw [finrank_matrix,Complex.finrank_real_complex]
    ring
  rw [e] at h
  obtain ⟨L,g⟩ := sufficient h
  exact ⟨L,on_graph hj reg g⟩

theorem hermitian (hj : J.OrdConnected) (hh : ∀ t ∈ interior J, (A t).IsHermitian) :
    (∃ L, Solves L A J) ↔ Regular A J ∧ Check A J (Fintype.card I ^ 2) := by
  refine ⟨fun ⟨_,d⟩ => forced d _,?_⟩
  rintro ⟨reg,h⟩
  let x (t : interior J) := hermPart I (A t)
  have e (t : interior J) : (Herm I).subtype (x t) = A t := hermPart_eq (hh _ t.2)
  have test : Consistent (finrank ℝ (Herm I)) x (fun t => deriv A t) := by
    rw [herm_dimension]
    intro K _ le s a t y
    apply h K le s a t
    have q := congrArg (Herm I).subtype y
    simpa only [map_sum,map_smul,e] using q
  obtain ⟨L,g⟩ := sufficient test
  exact ⟨_,on_graph (L := L.comp (hermPart I)) hj reg g⟩

end Unified.Relations
