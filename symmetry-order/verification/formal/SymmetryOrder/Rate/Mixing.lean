import Mathlib.Analysis.InnerProductSpace.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp

noncomputable section

namespace SymmetryOrder.Rate

/-!
# A calibration test for a local surface response

At fixed area and fixed expansion along one null direction, two pieces
may be pooled in proportion to area along the other direction. This is
an independent physical postulate. The proof does not assume any
analytic dependence, a Taylor expansion or a dynamical conservation law.
-/

def blends (f : ℝ → ℝ) : Prop := ∀ a b t : ℝ, 0 ≤ t → t ≤ 1 →
    f ((1-t)*a+t*b) = (1-t)*f a + t*f b

theorem linear_blend {f : ℝ → ℝ} (h : blends f) (x : ℝ) :
    f x = f 0 + x*(f 1-f 0) := by
  rcases le_total 0 x with hp|hn
  · rcases le_total x 1 with hl|hr
    · have e := h 0 1 x hp hl
      rw [mul_zero,zero_add,mul_one] at e
      linarith
    · have hx : 0 < x := by linarith
      have e := h 0 x (1/x) (by positivity) ((div_le_one hx).mpr hr)
      rw [mul_zero,zero_add,div_mul_cancel₀ _ hx.ne'] at e
      field_simp at e
      linarith
  · have hd : 0 < 1-x := by linarith
    have e := h 1 x (1/(1-x)) (by positivity) ((div_le_one hd).mpr (by linarith))
    rw [show (1-1/(1-x))*1+1/(1-x)*x=0 by field_simp; ring] at e
    field_simp at e
    linarith

/-- A single nontrivial test boost is sufficient. Full local boost
invariance will follow. Inputs are the two signed null expansions
in units of twice the inverse area radius. -/
structure Mixing (F : ℝ → ℝ → ℝ) : Prop where
  outgoing : ∀ q, blends (fun p => F p q)
  ingoing : ∀ p, blends (F p)
  rescale : ∀ p q, F (2*p) (q/2) = F p q

namespace Mixing

variable {F : ℝ → ℝ → ℝ} (h : Mixing F)
include h

theorem axes : F 1 0 = F 0 0 ∧ F 0 1 = F 0 0 := by
  have l := h.rescale 1 0
  have r := h.rescale 0 2
  norm_num at l r
  have a := linear_blend (h.outgoing 0) 2
  have b := linear_blend (h.ingoing 0) 2
  constructor <;> linarith

theorem product (p q : ℝ) : F p q = F 0 0 + (F 1 1 - F 0 0)*p*q := by
  have a := linear_blend (h.outgoing q) p
  rw [a,linear_blend (h.ingoing 0) q,linear_blend (h.ingoing 1) q,h.axes.1,h.axes.2]
  ring

theorem boost (p q k : ℝ) (hk : k ≠ 0) : F (k*p) (q/k) = F p q := by
  rw [h.product,h.product p q]
  field_simp

theorem flat (hf : F 1 (-1) = 0) (p q : ℝ) :
    F p q = F 0 0 * (1+p*q) := by
  rw [h.product] at hf
  rw [h.product]
  have he : F 1 1 = 2*F 0 0 := by linarith
  rw [he]
  ring

end Mixing

theorem example_response (b : ℝ) : Mixing (fun p q => b*(1+p*q)) := by
  constructor
  · intro q a y t _ _
    ring
  · intro p a y t _ _
    ring
  · intro p q
    ring

end SymmetryOrder.Rate
