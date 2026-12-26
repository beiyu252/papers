import SymmetryOrder.Quantum.Dephasing

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Kraus

/-! # A channel which passes both nonuniform tests while moving the mixed state -/

open Probe
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

lemma detector_project {P : Mat ι} (h : State P) (hs : P*P = P)
    {c : ℝ} (hc : 0 ≤ c) : detector c P = f c 1 := by
  obtain ⟨x,hx⟩ := spectral h
  rw [detector_spectrum hc hx,score]
  have he (i : ι) : f c (x i) = f c 1 * x i := by
    rcases proj_spectrum hs hx i with hi|hi <;> simp [hi,f]
  simp only [he,← Finset.mul_sum,hx.1.2,mul_one]

def point (i j : ι) : ℝ := if j = i then 1 else 0

lemma point_proj (i : ι) : diag (point i) * diag (point i) = diag (point i) := by
  rw [diag_mul]
  congr 1
  funext j
  by_cases he : j = i <;> simp [point,he]

lemma point_prob (i : ι) : Prob (point i) :=
  ⟨by intro j; unfold point; split <;> simp,by simp [point]⟩

lemma plus_complement [Nonempty ι] :
    (1-plus ι)ᴴ = 1-plus ι ∧ (1-plus ι)*(1-plus ι) = 1-plus ι :=
  compl_project plus_state.1.1 (plus_proj ι)

lemma plus_prepare [Nonempty ι] {S T : Mat ι} (hs : State S) (ht : State T) :
    CPTP (prepare (plus ι) S T) :=
  prepare_cptp plus_state.1 (project_pos plus_complement.1 plus_complement.2) hs ht

lemma prepare_plus [Nonempty ι] (S T : Mat ι) : prepare (plus ι) S T (plus ι) = S := by
  rw [prepare,Matrix.sub_mul,Matrix.one_mul,plus_proj,sub_self,plus_state.2,trace_zero,
    one_smul,zero_smul,add_zero]

lemma mixed_diag : mixed ι = diag (uniform ι) := by
  ext i j
  by_cases h : i = j <;> simp [mixed,diag,uniform,dim,h]

lemma plus_trace {p : ι → ℝ} (hp : Prob p) :
    trace (plus ι * diag p) = ↑((dim ι)⁻¹) := by
  simp only [Matrix.trace,Matrix.diag_apply,diag,Matrix.mul_diagonal,plus,flat,Matrix.smul_apply,
    Matrix.of_apply,smul_eq_mul,mul_one,← Finset.mul_sum,← Complex.ofReal_sum,hp.2,
    Complex.ofReal_one,dim,Complex.ofReal_inv,Complex.ofReal_natCast]

lemma prepare_diag {p : ι → ℝ} (hp : Prob p) (S T : Mat ι) :
    prepare (plus ι) S T (diag p) =
      (((dim ι)⁻¹:ℝ):ℂ) • S + ((1 - (dim ι)⁻¹:ℝ):ℂ) • T := by
  rw [prepare,Matrix.sub_mul,Matrix.one_mul,trace_sub,plus_trace hp,trace_diag,hp.2,
    Complex.ofReal_sub]

omit [DecidableEq ι] in
lemma heavier [Nontrivial ι] {p : ι → ℝ} (hp : Prob p) (hi : Function.Injective p) :
    ∃ i, (dim ι)⁻¹ < p i := by
  by_contra! h
  have hh (i : ι) : p i = uniform ι i := by
    refine (h i).eq_or_lt.resolve_right fun hh => ?_
    have hs := Finset.sum_lt_sum (s := Finset.univ) (f := p) (g := uniform ι)
      (fun j _ => h j) ⟨i,Finset.mem_univ _,hh⟩
    rw [hp.2,(uniform_prob ι).2] at hs
    exact (lt_irrefl _ hs)
  obtain ⟨i,j,he⟩ := exists_pair_ne ι
  exact he (hi ((hh i).trans (hh j).symm))

theorem omit_mixed [Nontrivial ι] {p : ι → ℝ} (hp : Prob p) (hi : Function.Injective p) :
    ∃ E : Mat ι → Mat ι, CPTP E ∧ E (diag p) = diag p ∧
      (∀ c : ℝ, 0 ≤ c → detector c (E (plus ι)) = detector c (plus ι)) ∧
      E (mixed ι) = diag p ∧ ¬ conjugation E := by
  obtain ⟨i,hi⟩ := heavier hp hi
  let u := (dim ι)⁻¹
  have hu : u < 1 := hi.trans_le (hp.le_one _)
  let q := fun j => (p j-u*point i j)/(1-u)
  have hq : Prob q := by
    refine ⟨fun j => div_nonneg (sub_nonneg.mpr ?_) (by linarith),?_⟩
    · by_cases e : j = i
      · subst j
        simpa [point] using hi.le
      · simpa [point,e] using hp.1 j
    · simp only [q,← Finset.sum_div,Finset.sum_sub_distrib,← Finset.mul_sum,
        hp.2,(point_prob i).2,mul_one,div_self (sub_ne_zero.mpr hu.ne')]
  have he (j : ι) : u * point i j + (1-u)*q j = p j := by
    unfold q
    rw [mul_div_cancel₀ _ (sub_ne_zero.mpr hu.ne')]
    ring
  let E := prepare (plus ι) (diag (point i)) (diag q)
  have ha := (spectrum_diagonal (point_prob i)).state
  have hed {z : ι → ℝ} (hz : Prob z) : E (diag z) = diag p := by
    unfold E
    rw [prepare_diag hz]
    ext j k
    by_cases h : j = k
    · subst k
      simpa [diag,u] using congrArg Complex.ofReal (he j)
    · simp [diag,h]
  have hem : E (mixed ι) = diag p := by rw [mixed_diag,hed (uniform_prob ι)]
  refine ⟨E,plus_prepare ha (spectrum_diagonal hq).state,hed hp,?_,hem,?_⟩
  · intro c hc
    unfold E
    rw [prepare_plus,detector_project ha (point_proj i) hc,
      detector_project plus_state (plus_proj _) hc]
  · intro h
    have hh := congrArg (fun A : Mat ι => A i i)
      (hem.symm.trans ((conjugation_mixed h).trans mixed_diag))
    have h' : p i = u := Complex.ofReal_injective (by simpa [diag,uniform,u] using hh)
    exact hi.ne h'.symm

end Kraus

end SymmetryOrder

end
