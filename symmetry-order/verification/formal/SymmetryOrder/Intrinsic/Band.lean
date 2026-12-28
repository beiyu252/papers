import SymmetryOrder.Intrinsic.Span

noncomputable section

open Real Set

namespace SymmetryOrder.Intrinsic.Torus.Closure

/-!
# Inverting a noisy reading in the raw gain ratio

s is the acquisition time. Only the normalized gain is assumed
noisy in this experiment. Neither its reciprocal nor a vacuum
parameter is given to the receiver.
-/

def ratio (s D : ℝ) := 1/(1+D/s^4)
def undo (s z : ℝ) := s^4*(1/z-1)
def lower (s z ε : ℝ) := max (ratio s cap) (z-ε)
def upper (z ε : ℝ) := min 1 (z+ε)
def fits (s z ε x : ℝ) := x ∈ Icc (0:ℝ) 1 ∧ |ratio s (strength x)-z| ≤ ε

variable {s x z ε a b : ℝ}

theorem ratio_positive (s : ℝ) (ha : 0 ≤ a) : 0 < ratio s a := by
  unfold ratio
  positivity

theorem order (hs : 0 < s) (ha : 0 ≤ a) (ab : a ≤ b) : ratio s b ≤ ratio s a := by
  unfold ratio
  exact one_div_le_one_div_of_le (by positivity)
    (add_le_add le_rfl (div_le_div_of_nonneg_right ab (by positivity)))

theorem reverse (s : ℝ) (ha : 0 < a) (ab : a ≤ b) : undo s b ≤ undo s a := by
  unfold undo
  exact mul_le_mul_of_nonneg_left (sub_le_sub (one_div_le_one_div_of_le ha ab) le_rfl)
    (by positivity)

theorem back (hs : 0 < s) (a : ℝ) : undo s (ratio s a) = a := by
  rw [undo,ratio,one_div_one_div,add_sub_cancel_left,mul_div_cancel₀ _ (by positivity)]

theorem forward (hs : 0 < s) (a : ℝ) : ratio s (undo s a) = a := by
  rw [ratio,undo,mul_div_cancel_left₀ _ (by positivity),add_sub_cancel,one_div_one_div]

theorem feasible (hs : 0 < s) (h : fits s z ε x) :
    ratio s (strength x) ∈ Icc (lower s z ε) (upper z ε) := by
  obtain ⟨l,u⟩ := range h.1
  obtain ⟨i,j⟩ := abs_le.mp h.2
  have y := order hs (le_refl 0) l
  have e : ratio s 0 = 1 := by simp [ratio]
  rw [e] at y
  exact ⟨max_le (order hs l u) (by linarith),le_min y (by linarith)⟩

theorem floor_pos (s z ε : ℝ) : 0 < lower s z ε :=
  lt_of_lt_of_le (ratio_positive s (a := cap) (by norm_num [cap])) (le_max_left _ _)

theorem realizes (hs : 0 < s) (h : a ∈ Icc (lower s z ε) (upper z ε)) :
    undo s a ∈ Icc 0 cap ∧ ∃ x, fits s z ε x ∧ ratio s (strength x) = a := by
  have pos := (floor_pos _ _ _).trans_le h.1
  obtain ⟨l,r⟩ := max_le_iff.mp h.1
  obtain ⟨u,v⟩ := le_min_iff.mp h.2
  have q := reverse s (ratio_positive s (a := cap) (by norm_num [cap])) l
  rw [back hs cap] at q
  have k := reverse s pos u
  rw [show undo s 1 = 0 by simp [undo]] at k
  have d : undo s a ∈ Icc 0 cap := ⟨k,q⟩
  obtain ⟨x,hx,e⟩ := attained d
  refine ⟨d,x,⟨hx,?_⟩,?_⟩
  · rw [e,forward hs,abs_le]
    constructor <;> linarith
  rw [e,forward hs]

end SymmetryOrder.Intrinsic.Torus.Closure
