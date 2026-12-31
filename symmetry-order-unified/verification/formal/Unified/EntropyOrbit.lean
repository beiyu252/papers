import Unified.TimeContinuation
import Unified.Comparison

/-!
Entropy rigidity of one complete real-linear orbit and its pointwise
consequence for arbitrary families. There need not be one common generator.
-/
noncomputable section
namespace Unified.EntropyOrbit

open SymmetryOrderLaw
open scoped Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I] {M : Mat I →ₗ[ℝ] Mat I} {A : ℝ → Mat I}

theorem uncountable (hv : ∀ t, State (A t)) (ode : Follows M A)
    {s : Set ℝ} (hs : ¬ s.Countable) {c : ℝ} (he : ∀ t ∈ s, entropyRead _ (hv t) = c) :
    SpectrallyConstant A (fun t => (hv t).1.1) := by
  apply TimeContinuation.natural_entropy hv ode hs
    (c := c * Real.log 2 - Real.log (Fintype.card I))
  intro t ht
  have h := (bits_deficit (hv t).1.1.eigenvalues).trans (he t ht)
  unfold bits at h
  have e := (div_eq_iff (Real.log_pos (by norm_num : (1:ℝ) < 2)).ne').mp h
  exact eq_sub_of_add_eq (by rw [add_comm]; exact e)

theorem rigidity (hv : ∀ t, State (A t)) (ode : Follows M A)
    (he : ∀ u v, entropyRead _ (hv u) = entropyRead _ (hv v)) :
    SpectrallyConstant A (fun t => (hv t).1.1) :=
  uncountable hv ode Set.not_countable_univ (fun t _ => he t 0)

theorem fibers (hv : ∀ t, State (A t)) (ode : Follows M A)
    (hn : ¬ SpectrallyConstant A (fun t => (hv t).1.1)) (c : ℝ) :
    {t | entropyRead _ (hv t) = c}.Countable := by
  by_contra h
  exact hn (uncountable hv ode h (c := c) (fun _ he => he))

theorem equivalence (hv : ∀ t, State (A t)) (ode : Follows M A) :
    ((∀ u v, entropyRead _ (hv u) = entropyRead _ (hv v)) ↔
      SpectrallyConstant A (fun t => (hv t).1.1)) ∧
    (SpectrallyConstant A (fun t => (hv t).1.1) ↔ DriftFree A (fun t => (hv t).1.1)) := by
  refine ⟨⟨rigidity hv ode,?_⟩,(drift_iff_spectrum _
    (show Differentiable ℝ A from fun t => (ode t).differentiableAt)).symm⟩
  intro h u v
  have e := all_statistics (powers_of_multiplicity _ _ (h u v)) (fun z => -(z * Real.log z) / Real.log 2)
  exact congrArg (Real.log (Fintype.card I) / Real.log 2 - ·) e

theorem family [Nonempty I] {Γ : Paths I} (hv : ∀ A ∈ Γ, ∀ t, State (A t))
    (ode : ∀ A ∈ Γ, ∃ L : Mat I →ₗ[ℝ] Mat I, Follows L A) :
    (Conserved Γ entropyRead ↔ familyIso Γ) ∧
      (Conserved Γ entropyRead → Conserved Γ predictionRead) := by
  have fwd (he : Conserved Γ entropyRead) : familyIso Γ := by
    apply (family_spectra hv).mpr
    intro A hA
    obtain ⟨L,d⟩ := ode A hA
    exact rigidity (hv A hA) d (fun s t => he A hA s t _ _)
  exact ⟨⟨fwd,fun h => (iso_conserves h).2⟩,fun h => (iso_conserves (fwd h)).1⟩

theorem prediction [Nonempty I] (hv : ∀ t, State (A t)) (ode : Follows M A)
    (he : ∀ u v, entropyRead _ (hv u) = entropyRead _ (hv v)) :
    ∀ u v, predictionRead _ (hv u) = predictionRead _ (hv v) :=
  fun u v => (same_values (X := ⟨_,hv u⟩) (Y := ⟨_,hv v⟩) (rigidity hv ode he u v)).1

end Unified.EntropyOrbit
