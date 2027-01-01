import Unified.NewtonRoots
import Unified.IntervalSplitting

/-! From d analytic power sums to analytic moments of every order.
No regularity of an ordering of the eigenvalues is assumed. -/
noncomputable section
namespace Unified.SpectralTest

open Set Filter Topology SymmetryOrderLaw Contact Germs
open scoped Matrix.Norms.Operator

variable {I : Type} [Fintype I] {a c : ℝ} {J : Set ℝ}
  {p : ℝ → I → ℝ} {f : I → ℝ → ℝ}

open Finset

theorem high {x : I → ℝ} {k : ℕ} (h : Fintype.card I < k) : elementary x k = 0 := by
  rw [elementary,esymm_map_val]
  simp [powersetCard_eq_empty.mpr (show (univ : Finset I).card < k by simpa using h)]

theorem recurrence (x : I → ℝ) (k : ℕ) (h : 0 < k) :
    ∑ i, x i ^ k = (-1) ^ (k+1) * k * elementary x k -
      ∑ a ∈ antidiagonal k with a.1 ∈ Set.Ioo 0 k,
        (-1)^a.1 * elementary x a.1 * ∑ i, x i ^ a.2 := by
  have u := congrArg (MvPolynomial.aeval (R := ℝ) x) (MvPolynomial.psum_eq_mul_esymm_sub_sum I ℝ k h)
  simpa only [map_mul,map_pow,map_sub,map_natCast,map_neg,map_one,map_sum,
    MvPolynomial.aeval_esymm_eq_multiset_esymm,MvPolynomial.psum,MvPolynomial.aeval_X,
    elementary] using u

def Moments (p : ℝ → I → ℝ) (J : Set ℝ) : Prop :=
  ∀ k : ℕ, 1 ≤ k → k ≤ Fintype.card I → AnalyticOnNhd ℝ (moment p k) J

theorem Moments.elementary_at (m : Moments p J) (ha : a ∈ J) (k : ℕ) :
    AnalyticAt ℝ (fun t => elementary (p t) k) a := by
  induction k using Nat.strong_induction_on with
  | h k ih =>
    rcases le_or_gt k (Fintype.card I) with le|gt
    · by_cases z : k = 0
      · simp only [z,es_zero]
        exact analyticAt_const
      have pos : 0 < k := Nat.pos_of_ne_zero z
      have e (t) : elementary (p t) k = ((-1 : ℝ) ^ (k+1) *
          ∑ b ∈ antidiagonal k with b.1 < k, (-1)^b.1 * elementary (p t) b.1 *
            moment p b.2 t) / k := by
        rw [eq_div_iff (by exact_mod_cast z),mul_comm]
        exact newton _ _
      simp_rw [e]
      refine AnalyticAt.fun_div (analyticAt_const.fun_mul ?_) analyticAt_const (by exact_mod_cast z)
      apply Finset.analyticAt_fun_sum
      intro b hb
      obtain ⟨u,lt⟩ := mem_filter.mp hb
      have e1 := mem_antidiagonal.mp u
      exact (analyticAt_const.fun_mul (ih _ lt)).fun_mul (m b.2 (by omega) (by omega) _ ha)
    · simp only [high gt]
      exact analyticAt_const

theorem Moments.all (m : Moments p J) (k : ℕ) : AnalyticOnNhd ℝ (moment p k) J := by
  intro a ha
  induction k using Nat.strong_induction_on with
  | h k ih =>
    change AnalyticAt ℝ (fun t => ∑ i, p t i ^ k) a
    rcases k.eq_zero_or_pos with z|pos
    · simp only [z,pow_zero]
      exact analyticAt_const
    simp_rw [recurrence _ k pos]
    refine (analyticAt_const.fun_mul (m.elementary_at ha k)).fun_sub ?_
    apply Finset.analyticAt_fun_sum
    intro b hb
    obtain ⟨u,lt⟩ := mem_filter.mp hb
    have e1 := mem_antidiagonal.mp u
    have l : 0 < b.1 := lt.1
    exact (analyticAt_const.fun_mul (m.elementary_at ha _)).fun_mul (ih b.2 (by omega))

end Unified.SpectralTest
