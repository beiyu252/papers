import SymmetryOrder.Intrinsic.Band

noncomputable section

open Real Set

namespace SymmetryOrder.Intrinsic.Torus.Closure

/-!
# Exact minimax error for a single noisy gain

Both extreme masses are attained by actual vacuum metrics in the
closed family. The receiver never divides by the observed value
before clipping it to the physical interval.
-/

def estimate (G k s t a : ℝ) := mass G k t (undo s a)
def low (G k s t z ε : ℝ) := estimate G k s t (upper z ε)
def high (G k s t z ε : ℝ) := estimate G k s t (lower s z ε)
def center (G k s t z ε : ℝ) := (low G k s t z ε+high G k s t z ε)/2
def radius (G k s t z ε : ℝ) := (high G k s t z ε-low G k s t z ε)/2

variable {G k s t z ε a b : ℝ} (hg : 0 < G) (hs : 0 < s) (ht : 0 < t)
include hg ht

theorem monotone (k : ℝ) (ha : 0 < a) (h : a ≤ b) :
    estimate G k s t b ≤ estimate G k s t a := by
  unfold estimate mass
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  exact sub_le_sub (sqrt_le_sqrt (add_le_add le_rfl
    (div_le_div_of_nonneg_right (reverse s ha h) (by positivity)))) le_rfl

include hs

theorem interval {x : ℝ} (h : fits s z ε x) (k : ℝ) :
    mass G k t (strength x) ∈ Icc (low G k s t z ε) (high G k s t z ε) := by
  have l := (range h.1).1
  have m := feasible hs h
  have e : estimate G k s t (ratio s (strength x)) = mass G k t (strength x) := by
    rw [estimate,back hs _]
  rw [← e]
  exact ⟨monotone hg ht k (ratio_positive s l) m.2,monotone hg ht k (floor_pos _ _ _) m.1⟩

theorem minimax (k : ℝ) (good : lower s z ε ≤ upper z ε) :
    (∀ x, fits s z ε x →
      |mass G k t (strength x) - center G k s t z ε| ≤ radius G k s t z ε) ∧
    ∀ y r, (∀ x, fits s z ε x → |mass G k t (strength x)-y| ≤ r) →
      radius G k s t z ε ≤ r ∧
      (r = radius G k s t z ε → y = center G k s t z ε) := by
  constructor
  · intro x hx
    obtain ⟨a,b⟩ := interval hg hs ht hx k
    unfold center radius
    exact abs_le.mpr ⟨by linarith,by linarith⟩
  intro y r w
  have endpt {a : ℝ} (ha : a ∈ Icc (lower s z ε) (upper z ε)) :
      |estimate G k s t a - y| ≤ r := by
    obtain ⟨x,b,e⟩ := (realizes hs ha).2
    rw [estimate,← e,back hs _]
    exact w x b
  have a : -r ≤ low G k s t z ε - y :=
    (abs_le.mp (endpt (right_mem_Icc.mpr good))).1
  have b : high G k s t z ε - y ≤ r :=
    (abs_le.mp (endpt (left_mem_Icc.mpr good))).2
  unfold radius center
  exact ⟨by linarith,fun e => by linarith⟩

end SymmetryOrder.Intrinsic.Torus.Closure
