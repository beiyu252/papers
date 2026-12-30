import SymmetryOrder.Core
import Mathlib.Analysis.Matrix.Order

noncomputable section

open Filter Set Matrix
open scoped Topology BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Kraus

/-! # Spectral witnesses from positivity and trace, and their alignment -/

open Probe
variable {ι α : Type*} [Fintype ι] [DecidableEq ι] [Fintype α]

omit [DecidableEq ι] in
/-- Ordering two spectra needs no assumptions on their multiplicities. -/
theorem align (x y : ι → ℝ) : ∃ σ : Equiv.Perm ι, Monovary (y ∘ σ) x := by
  classical
  let F := fun σ : Equiv.Perm ι => ∑ k, x k * y (σ k)
  obtain ⟨σ,_,hσ⟩ := Finset.exists_max_image Finset.univ F Finset.univ_nonempty
  refine ⟨σ,?_⟩
  intro i j hij
  have hne : i ≠ j := ne_of_apply_ne x hij.ne
  let τ := (Equiv.swap i j).trans σ
  have he (k : ι) :
      x k*y (τ k) = x k*y (σ k) +
        (if k = i then x i*(y (σ j)-y (σ i)) else 0) +
        (if k = j then x j*(y (σ i)-y (σ j)) else 0) := by
    by_cases hi : k = i
    · subst k; simp [τ,hne]; ring
    by_cases hj : k = j
    · subst k; simp [τ,hne.symm]; ring
    simp [τ,Equiv.swap_apply_of_ne_of_ne hi hj,hi,hj]
  have hm : F τ ≤ F σ := hσ τ (Finset.mem_univ _)
  unfold F at hm
  simp_rw [he,Finset.sum_add_distrib] at hm
  simp at hm
  change y (σ i) ≤ y (σ j)
  by_contra! h
  linarith [mul_pos (sub_pos.mpr hij) (sub_pos.mpr h)]

def State (X : Mat ι) := X.PosSemidef ∧ X.trace = 1

lemma trace_rotate (V : Mat ι) (hv : Vᴴ * V = 1) (X : Mat ι) :
    trace (V*X*Vᴴ) = trace X := by rw [trace_mul_cycle,hv,Matrix.one_mul]

lemma trace_diag (p : ι → ℝ) : (diag p).trace = ((∑ i, p i : ℝ) : ℂ) := by
  simp [diag]

lemma diag_pos {p : ι → ℝ} (h : ∀ i, 0 ≤ p i) : (diag p).PosSemidef :=
  PosSemidef.diagonal (fun i => Complex.nonneg_iff.mpr ⟨h i,rfl⟩)

omit [DecidableEq ι] in
lemma channel_pos (K : α → Mat ι) {X : Mat ι} (hx : X.PosSemidef) :
    (channel K X).PosSemidef := by
  classical
  unfold channel
  induction (Finset.univ : Finset α) using Finset.induction with
  | empty => rw [Finset.sum_empty]; exact PosSemidef.zero
  | insert a s ha ih =>
    rw [Finset.sum_insert ha]
    exact (hx.mul_mul_conjTranspose_same _).add ih

lemma channel_state (K : α → Mat ι) (tp : TP K) {X : Mat ι} (hx : State X) :
    State (channel K X) :=
  ⟨channel_pos K hx.1,(tr_eq K tp X).trans hx.2⟩

lemma Spectrum.state {X : Mat ι} {x : ι → ℝ} (h : Spectrum X x) : State X := by
  obtain ⟨hp,U,hU,_,rfl⟩ := h
  exact ⟨(diag_pos hp.1).mul_mul_conjTranspose_same U,by
    rw [trace_rotate U hU,trace_diag,hp.2,Complex.ofReal_one]⟩

lemma spectral {X : Mat ι} (h : State X) : ∃ x, Spectrum X x := by
  let V : Mat ι := h.1.1.eigenvectorUnitary
  let x := h.1.1.eigenvalues
  have hV : Vᴴ * V = 1 := h.1.1.eigenvectorUnitary.property.1
  have he : X = V * diag x * Vᴴ := h.1.1.spectral_theorem
  have ht : ∑ i, x i = 1 := by
    apply Complex.ofReal_injective
    rw [← trace_diag,← trace_rotate V hV,← he,h.2,Complex.ofReal_one]
  exact ⟨x,⟨h.1.eigenvalues_nonneg,ht⟩,V,hV,Matrix.mul_eq_one_comm.mp hV,he⟩

lemma Spectrum.permute {X : Mat ι} {x : ι → ℝ} (h : Spectrum X x) (σ : Equiv.Perm ι) :
    Spectrum X (x ∘ σ) := by
  obtain ⟨hp,U,hU,hh,rfl⟩ := h
  have hu : U.submatrix id σ * (U.submatrix id σ)ᴴ = 1 := by
    rw [conjTranspose_submatrix,submatrix_mul_equiv,hh,submatrix_id_id]
  refine ⟨⟨fun i => hp.1 _,(Equiv.sum_comp σ x).trans hp.2⟩,U.submatrix id σ,
    Matrix.mul_eq_one_comm.mpr hu,hu,?_⟩
  rw [show diag (x ∘ σ) = (diag x).submatrix σ σ by
    rw [diag,diag,submatrix_diagonal_equiv];rfl,conjTranspose_submatrix,
    submatrix_mul_equiv,submatrix_mul_equiv,submatrix_id_id]

lemma spectrum_diagonal {x : ι → ℝ} (hx : Prob x) : Spectrum (diag x) x :=
  ⟨hx,1,by simp,by simp,by simp⟩

lemma mixed_spectrum [Nonempty ι] :
    Spectrum (mixed ι) (fun _ => (Fintype.card ι : ℝ)⁻¹) := by
  have hn : 0 < (Fintype.card ι : ℝ) := by exact_mod_cast Fintype.card_pos
  have he : mixed ι = diag (fun _ => (Fintype.card ι : ℝ)⁻¹) := by
    ext i j
    by_cases h : i = j <;> simp [mixed,diag,h]
  rw [he]
  refine spectrum_diagonal ⟨fun _ => by positivity,?_⟩
  simp [hn.ne']

def plus (ι : Type*) [Fintype ι] := (Fintype.card ι : ℂ)⁻¹ • flat ι

omit [DecidableEq ι] in
lemma plus_state [Nonempty ι] : State (plus ι) := by
  have hn : (Fintype.card ι : ℂ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  have hp : (flat ι).PosSemidef :=
    by simpa [vecMulVec,flat] using posSemidef_vecMulVec_self_star (fun _ : ι => (1:ℂ))
  have h0 : (0:ℂ) ≤ (Fintype.card ι : ℂ)⁻¹ := by
    rw [← Complex.ofReal_natCast,← Complex.ofReal_inv,Complex.nonneg_iff]
    simp
  refine ⟨hp.smul h0,?_⟩
  simp [plus,Matrix.trace,Matrix.diag,flat,hn]

end Kraus

end SymmetryOrder

end
