import Unified.TranslateSpace

/-! Extract a single constant-coefficient system for all basis
sections, independent of the shift. Zero rank is included. -/
noncomputable section
namespace Unified.Realization

open Set Filter Topology Module MeasureTheory
open scoped Interval

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  {A : ℝ → E} {U H J : Set ℝ} {a b t : ℝ}

variable {n : ℕ}

def row (y : Fin n → ℝ) : (Fin n → E) →ₗ[ℝ] E :=
  ∑ i, y i • LinearMap.proj i

def basisValues (p : ℝ → (Fin n → ℝ) →ₗ[ℝ] E) (t : ℝ) (i : Fin n) :=
  p t (Pi.basisFun ℝ (Fin n) i)

omit [FiniteDimensional ℝ E] in
theorem reconstruct (p : ℝ → (Fin n → ℝ) →ₗ[ℝ] E) (t : ℝ) (y : Fin n → ℝ) :
    row y (basisValues p t) = p t y := by
  have h := congrArg (p t) ((Pi.basisFun ℝ (Fin n)).sum_repr y)
  simpa only [row,basisValues,LinearMap.sum_apply,LinearMap.smul_apply,LinearMap.proj_apply,
    map_sum,map_smul,Pi.basisFun_repr] using h

omit [FiniteDimensional ℝ E] in
theorem derive_system {p : ℝ → (Fin n → ℝ) →ₗ[ℝ] E}
    (all : ∀ y, y ∈ good p U) :
    ∃ M : End ℝ (Fin n → E), ∀ t ∈ U,
      HasDerivAt (basisValues p) (M (basisValues p t)) t := by
  have hi (i : Fin n) := all (Pi.basisFun ℝ (Fin n) i)
  change ∀ i, ∃ z, ∀ t ∈ U, HasDerivAt (fun s => basisValues p s i) (p t z) t at hi
  choose z hz using hi
  refine ⟨LinearMap.pi (fun i => row (z i)),fun t ht => hasDerivAt_pi.mpr fun i => ?_⟩
  rw [LinearMap.pi_apply,reconstruct]
  exact hz i t ht

theorem local_system (oj : IsOpen J) (ou : IsOpen U) (oh : IsOpen H)
    (ch : H.OrdConnected) (h0 : 0 ∈ H) (ca : ContinuousOn A J)
    (inc : ∀ t ∈ U, ∀ h ∈ H, t+h ∈ J) (fd : FiniteDimensional ℝ (translates A U H)) :
    ∃ (k : ℕ) (M : End ℝ (Fin k → E)) (x : ℝ → Fin k → E) (b : (Fin k → E) →ₗ[ℝ] E),
      (∀ t ∈ U, HasDerivAt x (M (x t)) t) ∧ EqOn A (b ∘ x) U := by
  let k := finrank ℝ (translates A U H)
  let e : (Fin k → ℝ) ≃L[ℝ] translates A U H :=
    ContinuousLinearEquiv.ofFinrankEq (finrank_fin_fun ℝ)
  obtain ⟨p,q,cq,eq,sp⟩ := factor ca inc e
  have all := sp (good p U) fun a ha =>
    good_of_average oh ch cq ha fun _ hb => averaged oj ou ca inc eq cq (ch.uIcc_subset ha hb)
  obtain ⟨M,d⟩ := derive_system all
  refine ⟨k,M,basisValues p,row (q 0),d,fun t ht => ?_⟩
  rw [Function.comp_apply,reconstruct,eq t ht _ h0,add_zero]

end Unified.Realization
