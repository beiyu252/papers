import Unified.StateModulus

/-! A constant factor, a square root, a finite power restriction,
and restriction to a punctured neighborhood preserve the time test. -/
noncomputable section
namespace Unified.Nearby

open Set Filter Topology Matrix SymmetryOrderLaw Contact Tolerance
open scoped ComplexOrder Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I]
  {L : Mat I →ₗ[ℝ] Mat I} {A : ℝ → Mat I} {X Y : Mat I}
  {a c δ : ℝ} {f g ε : ℝ → ℝ} {J S : Set ℝ}

theorem unit_distance (a : ℝ) : ∀ᶠ t in 𝓝[≠] a, |t-a| ≤ 1 := by
  filter_upwards [mem_nhdsWithin_of_mem_nhds (Metric.ball_mem_nhds a zero_lt_one)] with t ht
  exact (Real.dist_eq t a ▸ Metric.mem_ball.mp ht : |t-a| < 1).le

theorem scaled (s : SmallAt S ε a) {K : ℝ} (p : 0 ≤ K) :
    SmallAt S (fun t => K * ε t) a := by
  intro n
  have w : ∀ᶠ t in 𝓝 a, K*|t-a| < 1 :=
    (continuousAt_const.mul (continuousAt_id.sub continuousAt_const).abs).eventually
      (gt_mem_nhds (by simp))
  apply ((s (n+1)).and_eventually (w.filter_mono nhdsWithin_le_nhds)).mono
  rintro t ⟨⟨m,h⟩,u⟩
  refine ⟨m,(mul_le_mul_of_nonneg_left h p).trans ?_⟩
  rw [pow_succ',← mul_assoc]
  exact mul_le_of_le_one_left (pow_nonneg (abs_nonneg _) _) u.le

theorem shrink (s : SmallAt S ε a) {P : ℝ → Prop} (k : ℕ)
    (w : ∀ᶠ t in 𝓝[≠] a, t ∈ S → ε t ≤ |t-a|^k → P t) :
    SmallAt {t | t ∈ S ∧ P t} ε a := by
  intro n
  apply ((s (max k n)).and_eventually ((unit_distance a).and w)).mono
  rintro t ⟨⟨m,h⟩,u,g⟩
  have b {i : ℕ} (e : i ≤ max k n) := pow_le_pow_of_le_one (abs_nonneg (t-a)) u e
  exact ⟨⟨m,g m (h.trans (b (le_max_left _ _)))⟩,h.trans (b (le_max_right _ _))⟩

theorem enlarged (s : SmallAt S ε a) (p : ∀ t ∈ S, 0 ≤ ε t) (K : ℝ) :
    SmallAt S (fun t => K * Real.sqrt (ε t) + ε t) a := by
  have sq : SmallAt S (fun t => Real.sqrt (ε t)) a := by
    intro n
    apply (s (n*2)).mono
    rintro t ⟨m,h⟩
    rw [pow_mul] at h
    exact ⟨m,Real.sqrt_le_iff.mpr ⟨pow_nonneg (abs_nonneg _) _,h⟩⟩
  have w := scaled sq (K := |K|+1) (by positivity)
  intro n
  apply ((w n).and_eventually (unit_distance a)).mono
  rintro t ⟨⟨m,h⟩,u⟩
  have q := pow_le_one₀ (abs_nonneg _) u (n := n)
  have r := Real.sqrt_nonneg (ε t)
  have v : Real.sqrt (ε t) ≤ 1 := by
    exact le_trans (le_mul_of_one_le_left r (le_add_of_nonneg_left (abs_nonneg K))) (h.trans q)
  have j : ε t ≤ Real.sqrt (ε t) := by
    nlinarith [Real.sq_sqrt (p t m)]
  refine ⟨m,le_trans ?_ h⟩
  dsimp only
  rw [add_mul,one_mul]
  exact add_le_add (mul_le_mul_of_nonneg_right (le_abs_self K) r) j

end Unified.Nearby
