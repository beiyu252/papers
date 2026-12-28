import SymmetryOrder.Intrinsic.Pulse

noncomputable section

open Set
open scoped Interval

namespace SymmetryOrder.Intrinsic.Precision

open Directional.Response

/-!
# Sharpness for one real clock-dependent law

The index n measures perturbation size. No extra state variable
carries a hidden solution label.
-/

def Regular (w : ℕ → ℝ) : Prop := Antitone fun n => w n * level n

variable {w : ℕ → ℝ}

namespace Witness

theorem error (r : Rates w) (reg : Regular w) (i n : ℕ) (t : ℝ) {x y : ℝ}
    (h : |x-y| < level n) :
    |amp w i t * clip i x - amp w i t * clip i y| ≤ w n * level n := by
  obtain ⟨hp,hq⟩ := small r i t
  rw [← mul_sub,abs_mul,abs_of_nonneg hp]
  have c : amp w i t ≤ level i * (w i/2) :=
    hq.trans (mul_le_mul_of_nonneg_left (min_le_left _ _) (level_pos _).le)
  rcases le_total n i with a | a
  · apply (mul_le_of_le_one_right hp (width i x y)).trans
    exact c.trans (le_trans (by nlinarith only [mul_pos (r.pos i) (level_pos i)] :
      level i*(w i/2) ≤ w i*level i) (reg a))
  calc
    _ ≤ level i * (w i/2) * (|x-y|/level (i+1)) :=
      mul_le_mul c (clip_lipschitz i x y) (abs_nonneg _) (by have := level_pos i; have := r.pos i; positivity)
    _ = w i * |x-y| := by rw [next_level]; have := level_pos i; field_simp
    _ ≤ _ := mul_le_mul (r.mono a) h.le (abs_nonneg _) (r.pos n).le

theorem qualified (r : Rates w) (reg : Regular w) : Test w univ (force w) := by
  intro t _ n x y h
  rw [Real.norm_eq_abs] at h ⊢
  by_cases e : ∃ i, amp w i t ≠ 0
  · obtain ⟨i,hi⟩ := e
    have eq (z : ℝ) : force w t z = amp w i t * clip i z := by
      apply tsum_eq_single i
      intro j hj
      by_cases off : amp w j t = 0
      · rw [off,zero_mul]
      exact (hj (unique_index r off hi)).elim
    rw [eq,eq]
    exact error r reg i n t h
  push Not at e
  have pos := mul_pos (r.pos n) (level_pos n)
  simpa [force,e] using pos.le

theorem branch (r : Rates w) (reg : Regular w) (h : Summable (step w)) :
    Continuous (fun p : ℝ × ℝ => force w p.1 p.2) ∧ Test w univ (force w) ∧
    Motion univ (force w) 0 0 ∧ Motion univ (force w) (track w) 0 ∧
    (∀ t ≤ 0, track w t = 0) ∧ 1 ≤ track w (time (cap w) 0) := by
  refine ⟨continuous_force r,qualified r reg,?_,?_,fun _ ht => past r h ht,reached r 0 le_rfl⟩
  · intro u _
    simp only [Pi.zero_apply,rest,add_zero]
    exact hasDerivAt_const u 0
  intro u _
  simpa only [Pi.zero_apply,add_zero] using solves r u

end Witness

def Resolves (w : ℕ → ℝ) := ∀ F : ℝ → ℝ → ℝ,
  Continuous (fun p : ℝ × ℝ => F p.1 p.2) → Test w univ F →
  ∀ x y, Motion univ F x 0 → Motion univ F y 0 → ∀ s t : ℝ, x s = y s → x t = y t

theorem sharp (r : Rates w) (reg : Regular w) : Resolves w ↔ ¬ Summable (step w) := by
  constructor
  · intro p sum
    obtain ⟨c,b,x,y,off,on⟩ := Witness.branch r reg sum
    have h := p _ c b _ _ y x 0 (time (Witness.cap w) 0) (off 0 le_rfl)
    rw [h,Pi.zero_apply] at on
    exact one_pos.not_ge on
  intro long _ _ test x y hx hy s t e
  exact isolated r long test hx hy (fun _ _ => rfl) (fun _ _ => rfl) (subset_univ _) e

end SymmetryOrder.Intrinsic.Precision
