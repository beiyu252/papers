import SymmetryOrder.Quantum.Choi

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Kraus

/-! # Physical realization of the measurement and preparation channels -/

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

omit [DecidableEq ι] in
lemma project_pos {P : Mat ι} (hp : Pᴴ = P) (hs : P*P = P) : P.PosSemidef := by
  simpa only [hp,hs] using posSemidef_conjTranspose_mul_self P

lemma compl_project {P : Mat ι} (hp : Pᴴ = P) (hs : P*P = P) :
    (1-P)ᴴ = 1-P ∧ (1-P)*(1-P) = 1-P := by
  rw [conjTranspose_sub,conjTranspose_one,hp,Matrix.sub_mul,Matrix.one_mul,Matrix.mul_sub,
    Matrix.mul_one,hs,sub_self,sub_zero]
  exact ⟨rfl,rfl⟩

lemma sum_singles (X : Mat ι) :
    ∑ i, ∑ j, Matrix.single i j (1:ℂ) * X * Matrix.single j i (1:ℂ) =
      trace X • (1 : Mat ι) := by
  have h (i j a b : ι) :
      (Matrix.single i j (1:ℂ) * X * Matrix.single j i (1:ℂ)) a b =
        if a = i then (if b = i then X j j else 0) else 0 := by
    by_cases hb : b = i
    · subst b
      rw [Matrix.mul_single_apply_same,mul_one]
      by_cases ha : a = i
      · subst a
        simp [Matrix.single_mul_apply_same]
      · rw [Matrix.single_mul_apply_of_ne _ _ _ _ _ ha]
        simp [ha]
    rw [Matrix.mul_single_apply_of_ne _ _ _ _ _ hb]
    simp [hb]
  ext a b
  rw [Finset.sum_comm]
  simp only [Matrix.sum_apply,h,Matrix.smul_apply,smul_eq_mul,Matrix.one_apply]
  by_cases he : a = b <;> simp [he,Matrix.trace,eq_comm]

omit [DecidableEq ι] in
lemma factor {P : Mat ι} (hp : P.PosSemidef) : ∃ B : Mat ι, P = Bᴴ*B := by
  classical
  obtain ⟨x,V,hx,_,hv⟩ := psd_decompose hp
  let D := diag (fun j => Real.sqrt (x j))
  have hd : Dᴴ*D = diag x := by
    unfold D
    rw [diag_adj,diag_mul]
    exact congrArg diag (funext fun i => Real.mul_self_sqrt (hx i))
  refine ⟨D * Vᴴ,?_⟩
  rw [hv,rotate,conjTranspose_mul,conjTranspose_conjTranspose,← Matrix.mul_assoc,
    Matrix.mul_assoc V Dᴴ D,hd]

lemma prep_family {P S : Mat ι} (hp : P.PosSemidef) (hs : S.PosSemidef) :
    ∃ K : ι × ι → Mat ι, ∀ X, channel K X = trace (P*X) • S := by
  obtain ⟨B,rfl⟩ := factor hp
  obtain ⟨A,rfl⟩ := factor hs
  refine ⟨fun ij => Aᴴ * Matrix.single ij.1 ij.2 (1:ℂ) * B,fun X => ?_⟩
  have h (M : Mat ι) :
      Aᴴ * M * B * X * (Aᴴ * M * B)ᴴ = Aᴴ * (M * (B * X * Bᴴ) * Mᴴ) * A := by
    simp only [conjTranspose_mul,conjTranspose_conjTranspose,Matrix.mul_assoc]
  rw [channel,Fintype.sum_prod_type]
  simp only [h,conjTranspose_single,star_one,← Matrix.sum_mul,← Matrix.mul_sum]
  rw [sum_singles,Matrix.mul_smul,Matrix.mul_one,Matrix.smul_mul,trace_mul_cycle B X Bᴴ]

def prepare (P S T X : Mat ι) := trace (P*X) • S + trace ((1-P)*X) • T

theorem prepare_cptp {P S T : Mat ι} (hp : P.PosSemidef) (hq : (1-P).PosSemidef)
    (hs : State S) (ht : State T) : CPTP (prepare P S T) := by
  obtain ⟨K,hk⟩ := prep_family hp hs.1
  obtain ⟨L,hl⟩ := prep_family hq ht.1
  have h : prepare P S T = channel (Sum.elim K L) := by
    funext X
    rw [prepare,← hk,← hl]
    simp [channel,Fintype.sum_sum_type]
  have he (X : Mat ι) : trace (channel (Sum.elim K L) X) = trace X := by
    rw [← h,prepare,trace_add,trace_smul,trace_smul,hs.2,ht.2,smul_eq_mul,smul_eq_mul,
      mul_one,mul_one,← trace_add,← Matrix.add_mul,add_sub_cancel,Matrix.one_mul]
  rw [h]
  exact cptp_of_tp (trace_tp _ he)

omit [DecidableEq ι] in
lemma cptp_id : CPTP (id : Mat ι → Mat ι) := by
  refine ⟨fun _ _ => rfl,fun _ _ => rfl,?_,fun _ => rfl⟩
  intro β _ X hx
  exact hx

def mix (t : ℝ) (A B : Mat ι) := ((1-t:ℝ) : ℂ) • A + (t:ℂ) • B

omit [DecidableEq ι] in
lemma mix_state {t : ℝ} (ht : t ∈ Icc (0:ℝ) 1) {S T : Mat ι} (hs : State S) (hu : State T) :
    State (mix t S T) := by
  refine ⟨(hs.1.smul ((RCLike.ofReal_nonneg (K := ℂ)).mpr (sub_nonneg.mpr ht.2))).add
    (hu.1.smul ((RCLike.ofReal_nonneg (K := ℂ)).mpr ht.1)),?_⟩
  simp [mix,hs.2,hu.2]

omit [DecidableEq ι] in
theorem mix_cptp {t : ℝ} (ht : t ∈ Icc (0:ℝ) 1) {E F : Mat ι → Mat ι}
    (he : CPTP E) (hf : CPTP F) : CPTP (fun X => mix t (E X) (F X)) := by
  refine ⟨?_,?_,?_,?_⟩
  · intro X Y
    simp only [he.1,hf.1,mix,smul_add]
    abel
  · intro z X
    simp only [he.2.1,hf.2.1,mix,smul_add,smul_smul,mul_comm]
  · intro β _ X hx
    have h : amplify (fun X => mix t (E X) (F X)) X = mix t (amplify E X) (amplify F X) := by
      ext i j
      rfl
    rw [h]
    exact ((he.2.2.1 β X hx).smul ((RCLike.ofReal_nonneg (K := ℂ)).mpr (sub_nonneg.mpr ht.2))).add
      ((hf.2.2.1 β X hx).smul ((RCLike.ofReal_nonneg (K := ℂ)).mpr ht.1))
  · intro X
    simp only [mix,trace_add,trace_smul,he.2.2.2,hf.2.2.2,smul_eq_mul,Complex.ofReal_sub,
      Complex.ofReal_one]
    ring

end Kraus

end SymmetryOrder

end
