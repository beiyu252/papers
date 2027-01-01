import Unified.MinorantPolynomial

/-! On a bounded schedule one may replace all the local power
tests by exclusion of a single nonzero polynomial minorant. -/
noncomputable section
namespace Unified.Nearby

open Set Filter Topology Matrix SymmetryOrderLaw Contact Tolerance
open scoped ComplexOrder Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I]
  {L : Mat I →ₗ[ℝ] Mat I} {A : ℝ → Mat I} {X Y : Mat I}
  {a c δ : ℝ} {f g ε : ℝ → ℝ} {J S : Set ℝ}

open Polynomial

def Determines (S : Set ℝ) (ε : ℝ → ℝ) : Prop :=
  ∀ p : ℝ[X], (∀ t ∈ S, |p.eval t| ≤ ε t) → p = 0

theorem analytic_eval (p : ℝ[X]) (a : ℝ) : AnalyticAt ℝ (fun t => p.eval t) a := by
  simp only [eval_eq_sum_range]
  exact Finset.analyticAt_fun_sum _ (fun i _ => analyticAt_const.fun_mul (analyticAt_id.pow _))

theorem polynomial_test (bd : Bornology.IsBounded S) (p : ∀ t ∈ S, 0 ≤ ε t) :
    Determines S ε ↔ ∃ a, SmallAt S ε a := by
  constructor
  · intro h
    by_contra ne
    obtain ⟨T,_,N,f⟩ := power_cover bd ne
    obtain ⟨R,w,e⟩ := common_scale T bd
    apply pow_ne_zero (N+1) (poly_nonzero T (zero_lt_one.trans_le w))
    apply h
    intro t ht
    rw [eval_pow,abs_pow]
    obtain ⟨a,m,b⟩ := f t ht
    obtain ⟨u,l⟩ := poly_bound w (e t ht) m
    rcases b with rfl|⟨k,hk,r⟩
    · rw [sub_self,abs_zero] at l
      rw [le_antisymm l (abs_nonneg _),zero_pow (by omega)]
      exact p t ht
    exact (pow_le_pow_of_le_one (abs_nonneg _) u (show k ≤ N+1 by omega)).trans
      ((pow_le_pow_left₀ (abs_nonneg _) l k).trans r)
  rintro ⟨a,h⟩ q b
  apply Polynomial.funext
  intro t
  rw [eval_zero]
  exact dominated h (analytic_eval q) b t

theorem analytic_test (bd : Bornology.IsBounded S) (p : ∀ t ∈ S, 0 ≤ ε t) :
    Determines S ε ↔ ∀ f : ℝ → ℝ, (∀ t, AnalyticAt ℝ f t) →
      (∀ t ∈ S, |f t| ≤ ε t) → ∀ t, f t = 0 := by
  constructor
  · intro h g an b
    obtain ⟨_,s⟩ := (polynomial_test bd p).mp h
    exact dominated s an b
  intro h q b
  apply Polynomial.funext
  intro t
  rw [eval_zero]
  exact h _ (analytic_eval q) b t

end Unified.Nearby
