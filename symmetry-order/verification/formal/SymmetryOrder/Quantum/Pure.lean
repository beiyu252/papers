import SymmetryOrder.Quantum.Excitation
import Mathlib.Analysis.InnerProductSpace.l2Space
import Mathlib.Analysis.InnerProductSpace.Positive

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Excitation

/-!
# Realization by vectors in complex ℓ² and positive rank-one density operators

Every sum defining the trace or the Hilbert–Schmidt norm is a genuine
`HasSum`, with the same value in every Hilbert basis.
-/

abbrev Mode := lp (fun _ : ℕ => ℂ) 2
def prob (x : Mode) (n : ℕ) : ℝ := ‖x n‖^2

lemma prob_sum (x : Mode) : HasSum (prob x) (‖x‖^2) := by
  have h : 0 < (2:ℝ≥0∞).toReal := by norm_num
  have hs := (memℓp_gen_iff h).mp (lp.memℓp x)
  have he := lp.norm_rpow_eq_tsum h x
  norm_num at hs he
  rw [he]
  exact hs.hasSum

lemma realize {p : ℕ → ℝ} (hn : ∀ i, 0 ≤ p i) (hs : HasSum p 1) :
    ∃ x : Mode, ‖x‖ = 1 ∧ prob x = p := by
  let f := fun n => (Real.sqrt (p n) : ℂ)
  have he (i : ℕ) : ‖f i‖^2 = p i := by
    rw [show f i = _ from rfl,Complex.norm_real,Real.norm_eq_abs,sq_abs,Real.sq_sqrt (hn i)]
  have hp : (fun i => ‖f i‖^2) = p := funext he
  have hf : Memℓp f 2 := by
    rw [memℓp_gen_iff (by norm_num)]
    simpa [hp,he] using hs.summable
  let x : Mode := ⟨f,hf⟩
  refine ⟨x,?_,hp⟩
  have h : ‖x‖^2 = 1 := (prob_sum x).unique (show HasSum (prob x) 1 by
    change HasSum (fun i => ‖f i‖^2) 1
    rwa [hp])
  nlinarith [norm_nonneg x]

section
variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
  {ι : Type*}

def projector (x : H) : H →L[ℂ] H := (innerSL ℂ x).smulRight x

omit [CompleteSpace H] in
lemma apply_projector (x y : H) : projector x y = inner ℂ x y • x := rfl

lemma positive (x : H) : (projector x).IsPositive := by
  rw [ContinuousLinearMap.isPositive_iff_complex]
  intro y
  rw [apply_projector,inner_smul_left,mul_comm,Complex.mul_conj]
  simpa using Complex.normSq_nonneg (inner ℂ x y)

omit [CompleteSpace H] in
lemma project {x : H} (h : ‖x‖ = 1) : projector x * projector x = projector x := by
  apply ContinuousLinearMap.ext
  intro y
  simp [ContinuousLinearMap.mul_apply,apply_projector,
    inner_self_eq_norm_sq_to_K,h]

omit [CompleteSpace H] in
theorem trace_one {x : H} (h : ‖x‖ = 1) (b : HilbertBasis ι ℂ H) :
    HasSum (fun i => inner ℂ (b i) (projector x (b i))) 1 := by
  simpa only [apply_projector,inner_smul_right,inner_self_eq_norm_sq_to_K,h,
    RCLike.ofReal_one,one_pow] using b.hasSum_inner_mul_inner x x

omit [CompleteSpace H] in
lemma parseval (x : H) (b : HilbertBasis ι ℂ H) :
    HasSum (fun i => ‖inner ℂ x (b i)‖^2) (‖x‖^2) := by
  have hh := (b.hasSum_inner_mul_inner x x).map Complex.reCLM Complex.reCLM.continuous
  have he (i : ι) : inner ℂ x (b i)*inner ℂ (b i) x = ↑(‖inner ℂ x (b i)‖^2) := by
    rw [← inner_conj_symm (b i) x,Complex.mul_conj,Complex.normSq_eq_norm_sq]
  have h : inner ℂ x x = ↑(‖x‖^2) := by
    rw [Complex.ofReal_pow]
    exact inner_self_eq_norm_sq_to_K _
  simpa only [Function.comp_def,he,Complex.reCLM_apply,Complex.ofReal_re,h] using hh

def pureSignal (c : ℝ) (x : H) :=
  (Levels.response c 1 : ℂ) • projector x

omit [CompleteSpace H] in
theorem pure_total {x : H} (h : ‖x‖ = 1) (b : HilbertBasis ι ℂ H) {c : ℝ} (hc : 0 ≤ c) :
    HasSum (fun i => ‖pureSignal c x (b i)‖^2) (1/(1+c)) := by
  have hf : Levels.response c 1 ^ 2 = 1/(1+c) := by
    rw [Levels.response_sq hc]
    simp [Probe.f]
  have he := (parseval x b).mul_left (Levels.response c 1 ^ 2)
  simpa only [pureSignal,ContinuousLinearMap.smul_apply,apply_projector,norm_smul,h,
    mul_one,mul_pow,Complex.norm_real,Real.norm_eq_abs,sq_abs,hf,one_pow] using he
end

def pureWitness (p : ℕ → ℝ) (E : ℝ≥0∞) :=
  ∃ x : Mode, ‖x‖ = 1 ∧ prob x = p ∧ mean (prob x) = E ∧ (projector x).IsPositive ∧
    projector x * projector x = projector x ∧
    ∀ b : HilbertBasis ℕ ℂ Mode,
      HasSum (fun i => inner ℂ (b i) (projector x (b i))) 1 ∧
      ∀ c : ℝ, 0 ≤ c → HasSum (fun i => ‖pureSignal c x (b i)‖^2) (1/(1+c))

theorem witness {p : ℕ → ℝ} {E : ℝ≥0∞} (hn : ∀ i, 0 ≤ p i) (hs : HasSum p 1)
    (he : mean p = E) : pureWitness p E := by
  obtain ⟨x,hx,hp⟩ := realize hn hs
  exact ⟨x,hx,hp,by rw [hp,he],positive x,project hx,fun b =>
    ⟨trace_one hx b, fun _ hc => pure_total hx b hc⟩⟩

theorem unbounded_pure :
    (∀ N : ℕ, 0 < N →
      pureWitness (law (cut N)) (ENNReal.ofReal (N/normalizer N))) ∧
    Tendsto (fun N : ℕ => (N:ℝ)/normalizer N) atTop atTop ∧
    pureWitness (law weight) ⊤ :=
  ⟨fun _ hn => witness (law_nn (cut_nn hn)) (sum_law (sum_cut hn)) (finite_mean hn),
    mean_diverges,witness (law_nn (fun i => (weight_pos i).le)) (sum_law sum_weight) infinite_mean⟩

end Excitation

end SymmetryOrder

end
