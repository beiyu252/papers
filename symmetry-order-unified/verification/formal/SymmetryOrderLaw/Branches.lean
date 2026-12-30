import Mathlib.Analysis.Calculus.LocalExtr.Basic
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.Deriv.MeanValue
import Mathlib.Tactic.Linarith

/-!
A branch is a probability curve defined on the whole real axis. At the time of
comparison one outcome is certain. Only the comparison with the unbranched
curve is one-sided. No inverse channel occurs in these statements.
-/

namespace SymmetryOrderLaw

open Set Filter Topology

/-- Bounds apply on both sides of every comparison time. -/
def Probability (p : ℝ → ℝ) : Prop := ∀ s, p s ∈ Icc (0 : ℝ) 1

theorem lower_edge {p : ℝ → ℝ} {t v : ℝ} (hp : Probability p)
    (h : p t = 0) (hd : HasDerivAt p v t) : v = 0 := by
  have hmin : IsLocalMin p t := by
    filter_upwards with s
    exact h.trans_le (hp s).1
  exact hmin.hasDerivAt_eq_zero hd

theorem upper_edge {p : ℝ → ℝ} {t v : ℝ} (hp : Probability p)
    (h : p t = 1) (hd : HasDerivAt p v t) : v = 0 := by
  have hmax : IsLocalMax p t := by
    filter_upwards with s
    exact (hp s).2.trans_eq h.symm
  exact hmax.hasDerivAt_eq_zero hd

/-- The readout is held fixed. Both weights are evaluated at time t. -/
def BranchTest (p : ℝ → ℝ) (t : ℝ) : Prop :=
  Probability p ∧ (p t = 0 ∨ p t = 1 ∨
    ∃ (yes no : ℝ → ℝ) (a b : ℝ), Probability yes ∧ Probability no ∧
      yes t = 1 ∧ no t = 0 ∧ HasDerivAt yes a t ∧ HasDerivAt no b t ∧
      HasDerivWithinAt p (p t * a + (1 - p t) * b) (Ici t) t)

/-- Determinate branches leave a unique possible first-order coefficient. -/
theorem branch_rate_zero {p : ℝ → ℝ} {t v : ℝ} (h : BranchTest p t)
    (hd : HasDerivAt p v t) : v = 0 := by
  obtain ⟨hp, h0 | h1 | ⟨yes, no, a, b, hy, hn, hy1, hn0, dy, dn, hm⟩⟩ := h
  · exact lower_edge hp h0 hd
  · exact upper_edge hp h1 hd
  · rw [upper_edge hy hy1 dy, lower_edge hn hn0 dn, mul_zero, mul_zero, add_zero] at hm
    exact (hd.hasDerivWithinAt.derivWithin (uniqueDiffWithinAt_Ici t)).symm.trans
      (hm.derivWithin (uniqueDiffWithinAt_Ici t))

/-- A genuine nonselective mixture supplies the one-sided comparison. -/
theorem exact_mixture {p yes no : ℝ → ℝ} {a b t : ℝ}
    (hp : Probability p) (hy : Probability yes) (hn : Probability no)
    (hy1 : yes t = 1) (hn0 : no t = 0) (dy : HasDerivAt yes a t)
    (dn : HasDerivAt no b t)
    (hm : ∀ s, p s = p t * yes s + (1 - p t) * no s) :
    BranchTest p t := by
  refine ⟨hp, .inr (.inr ⟨yes, no, a, b, hy, hn, hy1, hn0, dy, dn, ?_⟩)⟩
  have he := ((dy.const_mul (p t)).add (dn.const_mul (1 - p t))).hasDerivWithinAt
      (s := Ici t)
  exact he.congr (fun s _ => hm s) (hm t)

/-- A nonzero drift forbids every choice of two determinate histories. -/
theorem obstruction {p : ℝ → ℝ} {t v : ℝ}
    (hd : HasDerivAt p v t) (h : v ≠ 0) : ¬ BranchTest p t :=
  fun test => h (branch_rate_zero test hd)

end SymmetryOrderLaw
