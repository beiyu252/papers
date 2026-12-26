import SymmetryOrder.Quantum.Preparation

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Kraus

/-! # Removing either of the two nonuniform probes, §6.2 -/

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

def dephase (X : Mat ι) := Matrix.diagonal X.diag

lemma dephase_cptp : CPTP (dephase (ι := ι)) := by
  let K : ι → Mat ι := fun i => Matrix.single i i 1
  have he : dephase = channel K := by
    funext X
    simp only [channel,K,conjTranspose_single,star_one,Matrix.single_mul_mul_single,
      one_mul,mul_one]
    ext a b
    rw [Matrix.sum_apply,Finset.sum_eq_single a]
    · by_cases h : a = b <;> simp [dephase,Matrix.single,h]
    · intro i _ hi
      simp [Matrix.single,hi]
    · simp
  rw [he]
  apply cptp_of_tp
  apply trace_tp
  intro X
  rw [← he,dephase,trace_diagonal]
  rfl

omit [Fintype ι] in
lemma dephase_not_inj [Nontrivial ι] : ¬ Function.Injective (dephase (ι := ι)) := by
  obtain ⟨i,j,h⟩ := exists_pair_ne ι
  have he : dephase (Matrix.single i j 1) = dephase (0 : Mat ι) := by
    apply congrArg Matrix.diagonal
    funext k
    by_cases e : i = k
    · subst k
      simp [Matrix.single,h.symm]
    · simp [Matrix.single,e]
  intro hi
  have h' := congrArg (fun A : Mat ι => A i j) (hi he)
  simp at h'

omit [DecidableEq ι] in
lemma CPTP.comp {E F : Mat ι → Mat ι} (he : CPTP E) (hf : CPTP F) : CPTP (E ∘ F) := by
  refine ⟨fun X Y => by simp only [Function.comp_apply,hf.1,he.1],
    fun z X => by simp only [Function.comp_apply,hf.2.1,he.2.1],?_,
    fun X => by simp only [Function.comp_apply,hf.2.2.2,he.2.2.2]⟩
  intro β _ X hx
  exact he.2.2.1 β _ (hf.2.2.1 β _ hx)

lemma rotate_cptp {V : Mat ι} (hv : Vᴴ*V = 1) : CPTP (rotate V) := by
  have h : TP (fun _ : Unit => V) := by simp [TP,hv]
  simpa [show channel (fun _ : Unit => V) = rotate V by
    funext X; simp [channel,rotate]] using cptp_of_tp h

lemma conjugation_inj {E : Mat ι → Mat ι} (he : conjugation E) :
    Function.Injective E := by
  obtain ⟨V,hv,_,h⟩ := he
  have he' : E = rotate V := funext h
  rw [he']
  exact rotate_inj hv

lemma rotate_mixed {V : Mat ι} (hv : Vᴴ*V = 1) : rotate V (mixed ι) = mixed ι := by
  simp [rotate,mixed,Matrix.mul_eq_one_comm.mp hv]

lemma conjugation_mixed {E : Mat ι → Mat ι} (he : conjugation E) :
    E (mixed ι) = mixed ι := by
  obtain ⟨V,hv,_,h⟩ := he
  rw [h]
  exact rotate_mixed hv

lemma dephase_mixed : dephase (mixed ι) = mixed ι := by
  ext i j
  by_cases h : i = j <;> simp [dephase,mixed,h]

theorem omit_plus [Nontrivial ι] (p : ι → ℝ) :
    ∃ E : Mat ι → Mat ι, CPTP E ∧ E (mixed ι) = mixed ι ∧ E (diag p) = diag p ∧
      ¬ conjugation E :=
  ⟨dephase,dephase_cptp,dephase_mixed,by rw [dephase,diag,Matrix.diag_diagonal],
    fun h => dephase_not_inj (conjugation_inj h)⟩

theorem omit_diagonal [Nontrivial ι] :
    ∃ E : Mat ι → Mat ι, CPTP E ∧ E (mixed ι) = mixed ι ∧ E (plus ι) = plus ι ∧
      ¬ conjugation E := by
  obtain ⟨x,_,U,hu,hu',he⟩ := spectral (plus_state (ι := ι))
  have hu'' : Uᴴᴴ*Uᴴ = 1 := by rw [conjTranspose_conjTranspose,hu']
  have inv (X : Mat ι) : rotate Uᴴ (rotate U X) = X := by
    rw [rotate,rotate,conjTranspose_conjTranspose,← Matrix.mul_assoc,← Matrix.mul_assoc,hu,
      Matrix.one_mul,Matrix.mul_assoc,hu,Matrix.mul_one]
  let E := rotate U ∘ dephase ∘ rotate Uᴴ
  refine ⟨E,(rotate_cptp hu).comp (dephase_cptp.comp (rotate_cptp hu'')),?_,?_,?_⟩
  · simp only [E,Function.comp_apply,rotate_mixed hu'',dephase_mixed,rotate_mixed hu]
  · change plus ι = rotate U (diag x) at he
    rw [he]
    simp only [E,Function.comp_apply,inv,dephase,diag,Matrix.diag_diagonal]
  · intro h
    apply dephase_not_inj (ι := ι)
    intro X Y hxy
    apply rotate_inj hu
    apply conjugation_inj h
    simp only [E,Function.comp_apply,inv,hxy]

end Kraus

end SymmetryOrder

end
