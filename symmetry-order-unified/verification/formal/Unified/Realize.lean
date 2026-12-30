import Unified.Selective
import Unified.Sharp

/-! Diagonal realization by genuine full-rank density matrices. -/
noncomputable section
namespace Unified.Settings
open Finset Matrix SymmetryOrderLaw
open SymmetryOrder.Kraus (mixed spectrum_diagonal)
open scoped ComplexOrder Matrix.Norms.Operator ContDiff

variable {I : Type} [Fintype I] [DecidableEq I]

def diagonalMap : (I → ℝ) →ₗ[ℝ] Mat I where
  toFun := SymmetryOrder.Kraus.diag
  map_add' p q := by
    ext i j
    by_cases h : i = j <;> simp [h,SymmetryOrder.Kraus.diag]
  map_smul' r p := by
    ext i j
    by_cases h : i = j <;> simp [h,SymmetryOrder.Kraus.diag,Complex.real_smul]

def testPath (ρ : ℝ → Mat I) (r : ℝ) : ℝ → Mat I := fun t => blend (ρ t) r

variable [Nonempty I]

def fixed (ρ : ℝ → Mat I) (l : Label) : Prop :=
  Conserved {testPath ρ l.2} (Cuts.source l.1)

def isDiagonal (ρ : ℝ → Mat I) : Prop := ∀ t, ∃ p : I → ℝ, ρ t = diagonalMap p

variable {p : I → ℝ}

omit [Nonempty I] in
theorem diag_state (hp : ∀ i, 0 < p i) (mp : ∑ i, p i = 1) :
    State (diagonalMap p) := by
  have hs := (SymmetryOrder.Kraus.spectrum_diagonal (x:=p) ⟨fun i => (hp i).le,mp⟩).state
  exact ⟨hs.1,by change (SymmetryOrder.Kraus.diag p).trace.re = 1; rw [hs.2,Complex.one_re]⟩

theorem diag_sample (hp : ∀ i, 0 < p i) (mp : ∑ i, p i = 1) (l : Label) (h : valid l) :
    Cuts.source l.1 _ (blend_state (diag_state hp mp) h) = sample p l := by
  have eq : blend (diagonalMap p) l.2 = SymmetryOrder.Kraus.diag (dilute p l.2) := by
    change blend (SymmetryOrder.Kraus.diag p) _ = _
    ext i j
    by_cases a : i = j <;> simp [a,SymmetryOrder.Kraus.diag,blend,mixed,dilute,weight,
      Complex.real_smul]
  have n (i : I) : 0 ≤ dilute p l.2 i :=
    add_nonneg (mul_pos h.1 (hp i)).le
      (mul_nonneg (sub_nonneg.mpr h.2) (weight_pos _).le)
  have hs : SymmetryOrder.Kraus.Spectrum (blend (diagonalMap p) l.2) (dilute p l.2) := by
    rw [eq]
    exact spectrum_diagonal ⟨n,dilute_mass mp _⟩
  unfold Cuts.source sample
  split
  · exact (gain_stat hs).symm
  · exact (spectrum_deficit (blend_state (diag_state hp mp) h) hs).trans (bits_deficit _).symm

omit [Nonempty I] in
theorem diag_regular {q : ℝ → I → ℝ} (hq : smoothLaw I q) :
    regularPath (diagonalMap ∘ q) := by
  refine ⟨fun t => diag_state (hq.2.2.1 t) (hq.2.2.2 t),?_,
    diagonalMap.toContinuousLinearMap.contDiff.comp hq.1,fun t => congrArg diagonalMap (hq.2.1 t)⟩
  intro t
  apply Matrix.PosDef.diagonal
  intro i
  simpa using hq.2.2.1 t i

theorem fixed_iff {q : ℝ → I → ℝ} (hq : smoothLaw I q) (l : Label) (h : valid l) :
    fixed (diagonalMap ∘ q) l ↔ ∀ s t, sample (q s) l = sample (q t) l := by
  unfold fixed testPath
  rw [singleton_conserved _ (fun t => blend_state ((diag_regular hq).1 t) h)]
  have one (t : ℝ) : Cuts.source l.1 _ (blend_state ((diag_regular hq).1 t) h) =
      sample (q t) l := diag_sample (hq.2.2.1 t) (hq.2.2.2 t) l h
  simp only [one]

theorem selective_matrix {T : Finset Label} {k : Label}
    (size : T.card + 1 ≤ Fintype.card I)
    (inside : ∀ l ∈ T, valid l) (entropy : ∃ l ∈ T, l.1 = false) (hk : k ∈ T) :
    ∃ ρ : ℝ → Mat I, regularPath ρ ∧ isDiagonal ρ ∧ ∀ l ∈ T, fixed ρ l ↔ l ≠ k := by
  obtain ⟨q,hq,e⟩ := selective I size inside entropy hk
  refine ⟨diagonalMap ∘ q,diag_regular hq,fun t => ⟨q t,rfl⟩,?_⟩
  intro l hl
  rw [fixed_iff hq l (inside _ hl)]
  constructor
  · intro c
    simpa using (e _ hl 0 (Real.pi/2)).mp (c _ _)
  · exact fun u s t => (e _ hl s t).mpr (.inl u)

end Unified.Settings
