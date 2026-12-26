import SymmetryOrder.Quantum.Countable

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Levels.State

/-! # Logarithmic differentiation under the infinite spectral sum -/

open Real
variable (ρ : State)

lemma summable_moment (s : ℝ) {n : ℕ} (hn : n ≠ 0) :
    Summable (fun j => signal (ρ.p j) s ^ n) := by
  simpa using ρ.terms s hn 0

lemma integrates {f : ℕ → ℝ} (h : Summable f) : Integrable f Measure.count :=
  integrable_count_iff.mpr h.norm

lemma integral_is_sum {f : ℕ → ℝ} (h : Summable f) :
    ∫ i, f i ∂Measure.count = ∑' i, f i := by
  rw [integral_countable' (integrates h)]
  simp [measureReal_def]

theorem equation (t : ℝ) {n : ℕ} (hn : n ≠ 0) :
    HasDerivAt (fun u => ρ.moment (exp u) n)
      (4*n*(ρ.moment (exp t) n-ρ.moment (exp t) (n+1))) t := by
  let F := fun u : ℝ => fun i => signal (ρ.p i) (exp u)^n
  let d := fun u : ℝ => fun i => 4*n*(F u i-signal (ρ.p i) (exp u)^(n+1))
  let B := fun i => (4*(n:ℝ)*exp (t+1)^4)*ρ.p i^2
  have hs : ∀ u, Summable (F u) := fun u => ρ.summable_moment (exp u) hn
  have hd : ∀ u, Summable (d u) :=
    fun u => ((hs u).sub (ρ.summable_moment (exp u) (Nat.succ_ne_zero n))).mul_left _
  have bound : ∀ᵐ i ∂Measure.count, ∀ u ∈ Metric.ball t (1:ℝ), ‖d u i‖ ≤ B i := by
    refine Eventually.of_forall (fun i u hu => ?_)
    have he : exp u ≤ exp (t+1) := by
      rw [Real.exp_le_exp]
      rw [Metric.mem_ball, Real.dist_eq] at hu
      linarith [(abs_lt.mp hu).2]
    have h1 := signal_nn (ρ.p i) (exp u)
    have h2 := signal_le (ρ.p i) (exp u)
    have h3 : signal (ρ.p i) (exp u)^(n+1) ≤ F u i := by
      rw [pow_succ]
      exact mul_le_of_le_one_right (pow_nonneg h1 _) h2
    dsimp only [d,B]
    rw [Real.norm_of_nonneg (mul_nonneg (by positivity) (sub_nonneg.mpr h3)),mul_assoc (4*(n:ℝ))]
    apply mul_le_mul_of_nonneg_left _ (by positivity)
    exact ((sub_le_self _ (pow_nonneg h1 _)).trans (ρ.pow_bound _ hn _)).trans
      (mul_le_mul_of_nonneg_right (pow_le_pow_left₀ (exp_pos _).le he _) (sq_nonneg _))
  have h := (hasDerivAt_integral_of_dominated_loc_of_deriv_le
    (μ := Measure.count) (F := F) (F' := d) (x₀ := t) zero_lt_one
    (Eventually.of_forall (fun u => (integrates (hs u)).aestronglyMeasurable))
    (integrates (hs t)) (integrates (hd t)).aestronglyMeasurable bound
    (integrates (ρ.square_sum.mul_left _))
    (Eventually.of_forall (fun i u _ => pow_d (ρ.p i) u n))).2
  simp_rw [fun u => integral_is_sum (hs u),integral_is_sum (hd t)] at h
  unfold d at h
  rw [tsum_mul_left,(hs t).tsum_sub (ρ.summable_moment (exp t) (Nat.succ_ne_zero n))] at h
  exact h

end Levels.State

end SymmetryOrder

end
