import SymmetryOrder.Gravity.MomentBounds

noncomputable section

open Filter Set MeasureTheory Real
open scoped Topology ENNReal NNReal

namespace SymmetryOrder.Radial

/-! # The binary family of §20.3. Index j in the code is j+1 on paper. -/

namespace Shell.Stream
abbrev Bits := ℕ → Bool

def R (j : ℕ) := (16:ℝ)^(j+1)
def bit (e : Bits) (j : ℕ) : ℝ := if e j then 1 else 0
def transition (j : ℕ) (r : ℝ) :=
  if 0 < r then smoothTransition (log (r/R j) / log 8) else 0

lemma big (j : ℕ) : 16 ≤ R j := le_self_pow₀ (by norm_num) (by omega)
lemma positive (j : ℕ) : 0 < R j := by linarith [big j]
lemma log8 : 0 < log 8 := log_pos (by norm_num)
lemma bit_range (e : Bits) (j : ℕ) : bit e j ∈ Icc (0:ℝ) 1 := by
  unfold bit
  split <;> simp

lemma left {j : ℕ} {r : ℝ} (h : r ≤ R j) : transition j r = 0 := by
  unfold transition
  split
  · rename_i hr
    exact smoothTransition.zero_of_nonpos (div_nonpos_of_nonpos_of_nonneg
      (Real.log_nonpos (div_pos hr (positive j)).le
        ((div_le_one (positive j)).mpr h)) log8.le)
  · rfl

lemma right {j : ℕ} {r : ℝ} (h : 8*R j ≤ r) : transition j r = 1 := by
  have hr : 0 < r := by linarith [big j]
  rw [transition,if_pos hr]
  apply smoothTransition.one_of_one_le
  exact (one_le_div log8).mpr (Real.log_le_log (by norm_num) ((le_div_iff₀ (positive j)).mpr h))

lemma between (j : ℕ) (r : ℝ) : transition j r ∈ Icc (0:ℝ) 1 := by
  unfold transition
  split
  · exact ⟨smoothTransition.nonneg _,smoothTransition.le_one _⟩
  · simp

lemma increasing (j : ℕ) : Monotone (transition j) := by
  intro r t h
  by_cases hr : 0 < r
  · rw [transition,transition,if_pos hr,if_pos (hr.trans_le h)]
    exact smoothTransition.monotone (div_le_div_of_nonneg_right
      (Real.log_le_log (div_pos hr (positive j))
        (div_le_div_of_nonneg_right h (positive j).le)) log8.le)
  · rw [left ((le_of_not_gt hr).trans (positive j).le)]
    exact (between _ _).1

lemma agree (j : ℕ) {r : ℝ} (hr : 0 < r) :
    transition j =ᶠ[𝓝 r] fun t => smoothTransition (log (t/R j)/log 8) := by
  filter_upwards [lt_mem_nhds hr] with t ht using if_pos ht

lemma regular (j : ℕ) : ContDiff ℝ smooth (transition j) := by
  apply contDiff_iff_contDiffAt.mpr
  intro r
  by_cases hr : 0 < r
  · have h1 : ContDiffAt ℝ smooth (fun x => x / R j) r := contDiffAt_id.div_const _
    exact (step_smooth.contDiffAt.comp r ((h1.log
      (div_pos hr (positive j)).ne').div_const _)).congr_of_eventuallyEq (agree j hr)
  · have h : transition j =ᶠ[𝓝 r] (fun _ => 0) :=
      (gt_mem_nhds ((le_of_not_gt hr).trans_lt (positive j))).mono (fun _ h => left h.le)
    exact contDiffAt_const.congr_of_eventuallyEq h

theorem rate (j : ℕ) {r : ℝ} (hr : 0 < r) :
    HasDerivAt (transition j)
      (deriv smoothTransition (log (r/R j)/log 8)/(r*log 8)) r := by
  have hp := positive j
  have h := ((((hasDerivAt_id' r).div_const (R j)).log (div_pos hr hp).ne').div_const (log 8))
  have hd := ((step_smooth.differentiable smooth_one _).hasDerivAt.comp r h).congr_of_eventuallyEq
    (agree j hr)
  apply hd.congr_deriv
  have := log8
  field_simp

def family (e : Bits) : Tower where
  R := R
  initial := big _
  gap := fun j => le_of_eq (by unfold R;rw [pow_succ _ (j+1),mul_comm])
  layer := fun j r => bit e j * transition j r
  cd := fun j => contDiff_const.mul (regular j)
  mono := fun j _ _ h => mul_le_mul_of_nonneg_left (increasing j h) (bit_range e j).1
  lo := fun _ _ h => by rw [left h,mul_zero]
  hi := fun _ _ _ hr ht => by rw [right hr,right ht]
  range := fun j r => ⟨mul_nonneg (bit_range _ _).1 (between _ _).1,
    mul_le_one₀ (bit_range _ _).2 (between _ _).1 (between _ _).2⟩

lemma log_growth (e : Bits) {r : ℝ} (hr : 1 ≤ r) :
    (family e).f r ≤ 1+log r/log 16 := by
  let n := ⌊log r/log 16⌋₊
  have h16 := Real.log_pos (by norm_num : (1:ℝ) < 16)
  have h1 : log r < ((n:ℝ)+1)*log 16 := (div_lt_iff₀ h16).mp (Nat.lt_floor_add_one _)
  have h : r < R n := by
    apply (Real.log_lt_log_iff (zero_lt_one.trans_le hr) (positive n)).mp
    rw [R,Real.log_pow]
    push_cast
    exact h1
  rw [(family e).finite_at (j := n) h.le]
  refine add_le_add (step_between _ _ _).2 ?_
  have hsum := Finset.sum_le_sum (s := Finset.range n)
    (fun i _ => ((family e).range i r).2)
  exact hsum.trans (by simpa [n] using Nat.floor_le (div_nonneg (Real.log_nonneg hr) h16.le))

lemma radial_rate (e : Bits) :
    ∃ K : ℝ, 0 ≤ K ∧ ∀ r > 0, deriv (family e).f r * r ≤ K := by
  obtain ⟨K,hK,h⟩ := step_bound
  have hl := log8
  refine ⟨max (8*K) (K/log 8),le_max_of_le_left (by positivity),?_⟩
  intro r hr
  rcases (family e).slope_cases r with he|⟨j,_,he⟩
  · rw [he]
    apply le_max_of_le_left
    by_cases h0 : 8 < r
    · rw [step_d0 one_pos (.inr (by linarith)),zero_mul]
      positivity
    rw [(step_d _ _ _).deriv,div_one,mul_comm]
    exact mul_le_mul (le_of_not_gt h0) (h _).2 (h _).1 (by norm_num)
  · rw [he]
    apply le_max_of_le_right
    change deriv (fun t => bit e j * transition j t) r * r ≤ _
    rw [((rate j hr).const_mul (bit e j)).deriv]
    field_simp
    exact (mul_le_of_le_one_left (h _).1 (bit_range e j).2).trans (h _).2

theorem information (e : Bits) :
    logIntegral (family e).cluster.DS ≠ ∞ ∧ logIntegral (family e).cluster.DO ≠ ∞ := by
  obtain ⟨K,hK,h⟩ := radial_rate e
  apply (family e).finite_logs
  refine FiniteMoment.decay (family e).cluster.cp ?_ hK ?_
  · intro x hx
    change (family e).p x = _
    rw [Tower.p,(family e).zero_slope (by linarith [Tower.small_radius hx]),zero_div]
  · intro x hx
    have hp := zero_lt_one.trans hx
    have hr := radius_pos hp
    have hs := Real.sqrt_le_sqrt (Tower.large_radius hx).le
    rw [Real.sqrt_one] at hs
    rw [abs_of_nonneg ((family e).cluster.density _ hp)]
    change deriv (family e).f (radius x)/(48*radius x^2) ≤ _
    have ht := h (radius x) hr
    field_simp
    have h1 := mul_le_mul_of_nonneg_right
      (ht.trans (le_mul_of_one_le_right hK hs)) (sq_nonneg (radius x))
    have h2 := mul_nonneg (mul_nonneg hK (Real.sqrt_nonneg (radius x))) (sq_nonneg (radius x))
    nlinarith [congrArg (fun y => deriv (family e).f (radius x)*y) (radius_cube hp.le)]

end Shell.Stream

end SymmetryOrder.Radial

end
