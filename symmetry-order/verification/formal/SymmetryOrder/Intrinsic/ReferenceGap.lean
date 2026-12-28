import SymmetryOrder.Intrinsic.Distortion

noncomputable section

open Real

namespace SymmetryOrder.Intrinsic.Transfer

open Directional.Axes (Six)
open Rate

/-!
# The independently calibrated comparator versus a remote reading

The reference is supplied by a full preparation pair. The current
reader can have a strictly smaller optimum. No energy appears in
the criterion of a readable signal.
-/

def magnitude (k : ℝ) (B : Six ℝ) :=
  √((k+|trace3 B|)^2+spread B)

variable {V : Type*} [AddCommGroup V] [Module ℝ V]
    (P : Experiment V) {G k i : ℝ} (C H : Six ℝ)

theorem readable (a : ℝ) :
    0 < sym P H (counter C a) ↔ 0 < P.I := by
  have b : 0 < 1 + ((trace3 (gauss C H)+a)^2+spread (gauss C H)) :=
    add_pos_of_pos_of_nonneg one_pos (add_nonneg (sq_nonneg _) (spread_nn _))
  rw [(predictions P C H a).1,lt_div_iff₀ b,zero_mul]

theorem distortion (i a : ℝ) :
    squared i (sym P H (counter C a)) =
      i/P.I * (1 + ((trace3 (gauss C H)+a)^2+spread (gauss C H))) - 1 := by
  rw [squared,(predictions P C H a).1,div_div_eq_mul_div]
  ring

theorem combine {r : ℝ} (hr : 0 ≤ r) (p q : ℝ) :
    max (r*(1+p)-1) (r*(1+q)-1) = r*(1+max p q)-1 := by
  rcases le_total p q with h|h
  · rw [max_eq_right h,max_eq_right
      (sub_le_sub (mul_le_mul_of_nonneg_left (add_le_add le_rfl h) hr) le_rfl)]
  · rw [max_eq_left h,max_eq_left
      (sub_le_sub (mul_le_mul_of_nonneg_left (add_le_add le_rfl h) hr) le_rfl)]

theorem over (j : 0 < P.I) (hi : 0 ≤ i) (hk : 0 ≤ k) (G : ℝ) :
    screen P G k i C H =
      (boost (√(i/P.I)) (magnitude k (gauss C H)) - k)/(8*π*G) := by
  have a := div_nonneg hi j.le
  have b : 0 ≤ (k+|trace3 (gauss C H)|)^2+spread (gauss C H) :=
    add_nonneg (sq_nonneg _) (spread_nn _)
  rw [screen,infer,distortion,distortion,combine a,max_pair hk,boost,magnitude,
    Real.sq_sqrt a,Real.sq_sqrt b]

def penalty (G i j : ℝ) := gap (√(i/j))/(8*π*G)

theorem penalty_pos {j : ℝ} (hg : 0 < G) (hj : 0 < j) (loss : j < i) :
    0 < penalty G i j :=
  div_pos (gap_pos (ratio hj loss)) (by positivity)

variable (hg : 0 < G) (hk : 0 ≤ k)
include hg hk

theorem lower (j : 0 < P.I) (e : P.I ≤ i) :
    density G k (gauss C H) + penalty G i P.I ≤ screen P G k i C H := by
  have h : 1 ≤ √(i/P.I) := by
    rcases e.eq_or_lt with h|h
    · rw [← h,div_self j.ne',Real.sqrt_one]
    exact (ratio j h).le
  rw [over P C H j (j.le.trans e) hk,density,charge,penalty,← add_div]
  apply div_le_div_of_nonneg_right _ (by positivity)
  change magnitude k (gauss C H) - k + _ ≤ _
  linarith only [uniform h (magnitude k (gauss C H))]

theorem faithful (hi : 0 < i) (e : P.I ≤ i) :
    (0 < sym P H (counter C k) ∧
      screen P G k i C H = density G k (gauss C H)) ↔ P.I = i := by
  rw [readable]
  refine ⟨fun ⟨j,b⟩ => e.eq_or_lt.resolve_right fun loss => ?_,fun h => ?_⟩
  · have a := lower P C H hg hk j e
    linarith only [a,b,penalty_pos hg j loss]
  · exact ⟨h.symm ▸ hi,decode P hi (fun K c => (sum P K c).trans h) G hk C H⟩

end SymmetryOrder.Intrinsic.Transfer
