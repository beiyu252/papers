import Unified.FinitePowers

/-! Real analytic equations for a nonnegative number and its
logarithm with log 0 defined as 0. The zero branch is isolated from
the exponential graph at every finite auxiliary value. -/
noncomputable section
namespace Unified.Incidence

open Set Filter Topology Metric MeasureTheory Module
open scoped ENNReal ContDiff

variable {P E : Type} [NormedAddCommGroup P] [NormedSpace ℝ P]
  [NormedAddCommGroup E] [NormedSpace ℝ E]

def both (x y : ℝ) := x^2 + y^2

theorem both_zero {x y : ℝ} : both x y = 0 ↔ x = 0 ∧ y = 0 := by
  unfold both
  rw [add_eq_zero_iff_of_nonneg (sq_nonneg _) (sq_nonneg _)]
  simp

def combine {I : Type} [Fintype I] (z : I → ℝ) : ℝ := ∑ i, (z i)^2

theorem combine_zero {I : Type} [Fintype I] {z : I → ℝ} :
    combine z = 0 ↔ ∀ i, z i = 0 := by
  unfold combine
  rw [Finset.sum_eq_zero_iff_of_nonneg (fun i _ => sq_nonneg _)]
  simp

def logEq (x w : ℝ) := both x w * (x - Real.exp w)

theorem log_zero {x w : ℝ} : logEq x w = 0 ↔ 0 ≤ x ∧ w = Real.log x := by
  rw [logEq,mul_eq_zero,both_zero,sub_eq_zero]
  constructor
  · rintro (⟨rfl,rfl⟩|rfl)
    · simp
    · exact ⟨(Real.exp_pos _).le,(Real.log_exp _).symm⟩
  · rintro ⟨h,rfl⟩
    rcases h.eq_or_lt with e|p
    · exact Or.inl ⟨e.symm,by rw [← e,Real.log_zero]⟩
    · exact Or.inr (Real.exp_log p).symm

variable {p : P} {x w : P → ℝ}

theorem both_analytic (hx : AnalyticAt ℝ x p) (hw : AnalyticAt ℝ w p) :
    AnalyticAt ℝ (fun z => both (x z) (w z)) p :=
  (hx.fun_pow 2).fun_add (hw.fun_pow 2)

theorem combine_analytic {I : Type} [Fintype I] {u : P → I → ℝ}
    (h : ∀ i, AnalyticAt ℝ (fun z => u z i) p) :
    AnalyticAt ℝ (fun z => combine (u z)) p :=
  Finset.univ.analyticAt_fun_sum fun i _ => (h i).fun_pow 2

theorem log_analytic (hx : AnalyticAt ℝ x p) (hw : AnalyticAt ℝ w p) :
    AnalyticAt ℝ (fun z => logEq (x z) (w z)) p :=
  (both_analytic hx hw).fun_mul (hx.fun_sub hw.rexp)

end Unified.Incidence
