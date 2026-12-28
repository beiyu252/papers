import SymmetryOrder.Intrinsic.Sky

noncomputable section

open Set MeasureTheory Filter Topology Real Metric
open scoped RealInnerProductSpace ENNReal

namespace SymmetryOrder.Intrinsic.Balls.Cone

/-!
# Localized mass bound

Restrict the competitor to an open set, then average caps with
centres in a compact subset. No differentiation theorem or density
for the competitor is needed.
-/

variable {K U : Set Sky} {δ : ℝ} (μ : Measure Sky) [IsFiniteMeasure μ]

theorem shrink (hK : IsCompact K) (hU : IsOpen U) (h : K ⊆ U) :
    ∀ᶠ a : ℝ in 𝓝[>] 0, ∀ x ∈ K, roundSpace.patch x a ⊆ U := by
  obtain ⟨ε,hε,hsub⟩ := hK.exists_thickening_subset_open hU h
  have lim : Tendsto (fun a => 2-2*cos a) (𝓝[>] (0:ℝ)) (𝓝 0) := by
    simpa [ContinuousWithinAt] using (show Continuous (fun a => 2-2*cos a) by fun_prop).continuousWithinAt
      (x := (0:ℝ)) (s := Ioi 0)
  filter_upwards [lim.eventually (gt_mem_nhds (show (0:ℝ) < ε^2 by positivity))]
    with a ha x hx y hy
  change cos a ≤ ⟪x.val,y.val⟫ at hy
  apply hsub
  rw [mem_thickening_iff]
  refine ⟨x,hx,?_⟩
  rw [dist_comm,Subtype.dist_eq,dist_eq_norm]
  apply lt_of_pow_lt_pow_left₀ 2 hε.le
  rw [norm_sub_sq_real,x.property,y.property]
  linarith

theorem bound (b : roundSpace.error μ δ) (hK : IsCompact K)
    (hU : IsOpen U) {a : ℝ} (ha : a ∈ Balls.range)
    (s : ∀ x ∈ K, roundSpace.patch x a ⊆ U) :
    roundSpace.reference.real K * ((1-δ)*target a) ≤ μ.real U * fraction a := by
  letI := roundSpace.probability
  obtain ⟨i,e⟩ := roundSpace.average (μ.restrict U) ha
  have j := (integrable_const (μ := roundSpace.reference) ((1-δ)*target a)).indicator
    hK.measurableSet
  have p := integral_mono j i (by
    intro x
    by_cases hx : x ∈ K
    · rw [indicator_of_mem hx]
      change (1-δ)*target a ≤ ((μ.restrict U) _).toReal
      rw [Measure.restrict_apply' hU.measurableSet,inter_eq_self_of_subset_left (s x hx)]
      exact (b a ha x).1
    rw [indicator_of_notMem hx]
    exact measureReal_nonneg)
  rw [integral_indicator_const _ hK.measurableSet,smul_eq_mul,e,
    measureReal_def (μ := μ.restrict U),Measure.restrict_apply_univ] at p
  exact p

def floorMass (δ : ℝ) := (3*π/2)*(1-δ)

theorem interior (b : roundSpace.error μ δ) (hK : IsCompact K)
    (hU : IsOpen U) (h : K ⊆ U) :
    floorMass δ * roundSpace.reference.real K ≤ μ.real U := by
  have near0 : ∀ᶠ x : ℝ in 𝓝[>] 0, x ∈ Balls.range :=
    Ioc_mem_nhdsGT (by positivity : (0:ℝ) < π/2)
  set c := roundSpace.reference.real K * (1-δ)
  have w : ∀ᶠ x : ℝ in 𝓝[>] 0, c*cos x ≤ μ.real U*(2/(3*π)) := by
    filter_upwards [near0,shrink hK hU h] with x hx r
    have y := mul_le_mul_of_nonneg_left (bound μ b hK hU hx r)
      (cos_nonneg_of_mem_Icc (show x ∈ Icc (-(π/2)) (π/2) by
        exact ⟨le_trans (by linarith [pi_pos]) hx.1.le,hx.2⟩))
    have z := mul_le_mul_of_nonneg_left (sandwich hx).1
      (show 0 ≤ μ.real U from measureReal_nonneg)
    apply le_of_mul_le_mul_right _ (pos hx)
    unfold c
    linarith only [y,z]
  have lim : Tendsto (fun x => c*cos x) (𝓝[>] 0) (𝓝 (c*cos 0)) :=
    (show Continuous (fun x => c*cos x) by fun_prop).continuousWithinAt
  have w' := le_of_tendsto lim w
  rw [cos_zero,mul_one,← mul_div_assoc,le_div_iff₀ (by positivity)] at w'
  unfold floorMass
  unfold c at w'
  linarith only [w']

end SymmetryOrder.Intrinsic.Balls.Cone
