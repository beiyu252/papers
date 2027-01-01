import Unified.SpectralKernel

/-! A dominated pair on an arbitrary measurable space. There is no uniform
lower bound on the reference density. Every bounded real score is allowed. -/
noncomputable section
namespace Unified.Divergence
open Set MeasureTheory Cosmos

structure Pair {X : Type*} [MeasurableSpace X] (μ : Measure X) where
  p : X → ℝ
  q : X → ℝ
  mp : Measurable p
  mq : Measurable q
  np : ∀ x, 0 ≤ p x
  nq : ∀ x, 0 ≤ q x
  ip : Integrable p μ
  iq : Integrable q μ
  onep : ∫ x, p x ∂μ = 1
  oneq : ∫ x, q x ∂μ = 1

variable {X : Type*} [MeasurableSpace X] {μ : Measure X} {t : ℝ}

def rules (X : Type*) [MeasurableSpace X] : Set (X → ℝ) :=
  {z | Measurable z ∧ ∃ M, ∀ x, |z x| ≤ M}

def costs (P : Pair μ) : Errors (X → ℝ) where
  miss z := ∫ x, (1-z x)^2 * P.p x ∂μ
  alarm z := ∫ x, z x ^ 2 * P.q x ∂μ
  left _ := integral_nonneg fun x => mul_nonneg (sq_nonneg _) (P.np x)
  right _ := integral_nonneg fun x => mul_nonneg (sq_nonneg _) (P.nq x)

theorem constants (P : Pair μ) : Calibrated (costs P) (rules X) := by
  intro r
  refine ⟨fun _ => r,⟨measurable_const,|r|,fun _ => le_rfl⟩,?_⟩
  simp only [costs,integral_const_mul,P.onep,P.oneq,mul_one,and_self]

theorem integrable_parts (P : Pair μ) {z : X → ℝ} (hz : z ∈ rules X) :
    Integrable (fun x => (1-z x)^2 * P.p x) μ ∧
    Integrable (fun x => z x ^ 2 * P.q x) μ := by
  rcases hz with ⟨h,M,b⟩
  constructor
  · refine P.ip.bdd_mul (Measurable.aestronglyMeasurable (by fun_prop)) ⟨(1+M)^2,?_⟩
    intro x
    rw [Real.norm_eq_abs,abs_of_nonneg (sq_nonneg _),← sq_abs]
    gcongr
    apply (abs_sub _ _).trans
    rw [abs_one]
    exact add_le_add le_rfl (b x)
  · refine P.iq.bdd_mul (Measurable.aestronglyMeasurable (by fun_prop)) ⟨M^2,?_⟩
    intro x
    rw [Real.norm_eq_abs,abs_of_nonneg (sq_nonneg _),← sq_abs]
    exact pow_le_pow_left₀ (abs_nonneg _) (b x) _

theorem risk_formula (P : Pair μ) {z : X → ℝ} (hz : z ∈ rules X) (t : ℝ) :
    Integrable (fun x => errorAt (P.p x) (P.q x) t (z x)) μ ∧
    risk (costs P) t z = ∫ x, errorAt (P.p x) (P.q x) t (z x) ∂μ := by
  obtain ⟨h,g⟩ := integrable_parts P hz
  refine ⟨(h.const_mul t).add (g.const_mul (1-t)),?_⟩
  unfold errorAt
  rw [integral_add (h.const_mul t) (g.const_mul (1-t)),integral_const_mul,integral_const_mul]
  rfl

theorem optimal_rule (P : Pair μ) (ht : t ∈ Ioo (0:ℝ) 1) :
    (fun x => fraction (P.p x) (P.q x) t) ∈ rules X := by
  refine ⟨?_,1,fun x => ?_⟩
  · unfold fraction
    have := P.mp
    have := P.mq
    fun_prop
  · obtain ⟨h,g⟩ := fraction_bounds (P.np x) (P.nq x) ht
    rw [abs_of_nonneg h]
    exact g

theorem bayes_formula (P : Pair μ) (ht : t ∈ Ioo (0:ℝ) 1) :
    bayes (costs P) (rules X) t =
      ∫ x, errorAt (P.p x) (P.q x) t (fraction (P.p x) (P.q x) t) ∂μ := by
  obtain ⟨hi,eq⟩ := risk_formula P (optimal_rule P ht) t
  refine le_antisymm ((bayes_le _ ht (optimal_rule P ht)).trans_eq eq)
    (le_bayes (constants P) fun z hz => ?_)
  obtain ⟨hj,ez⟩ := risk_formula P hz t
  rw [ez]
  exact integral_mono hi hj fun x => (scalar_min (P.np x) (P.nq x) ht).2 (z x)

end Unified.Divergence
