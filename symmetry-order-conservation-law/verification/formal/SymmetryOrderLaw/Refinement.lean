import Mathlib.Data.Nat.Basic
import Mathlib.Tactic.Linarith

/-!
Rank accounting for the finite orthogonal refinement algorithm. Abstract
transitions record only the number of occupied mutually orthogonal supports
and whether they cover the target. The two matrix constructions that realize
the transitions are proved separately in the article.
-/

namespace SymmetryOrderLaw.Refinement

structure Stage where
  pieces : ℕ
  gap : Bool

def Valid (r : ℕ) (s : Stage) : Prop :=
  s.pieces ≤ r ∧ (s.gap = true → s.pieces < r) ∧ (s.gap = false → 0 < s.pieces)

/-- Appending a new orthogonal piece, or replacing a non-flat piece by a
proper subpiece and leaving a gap. -/
inductive Step : Stage → Stage → Prop where
  | append (k : ℕ) (g : Bool) : Step ⟨k, true⟩ ⟨k+1, g⟩
  | replace (k : ℕ) : Step ⟨k, false⟩ ⟨k, true⟩

def budget (r : ℕ) (s : Stage) : ℕ :=
  2 * (r - s.pieces) - (if s.gap then 1 else 0)

theorem decreases {r : ℕ} {s t : Stage}
    (hv : Valid r s) (hw : Valid r t) (step : Step s t) : budget r t < budget r s := by
  cases step with
  | append k g =>
    cases g <;> simp [Valid, budget] at hv hw ⊢ <;> omega
  | replace k =>
    simp [Valid, budget] at hv hw ⊢
    omega

/-- Any valid finite run, including an initial query, respects the bound. -/
inductive Run (r : ℕ) : Stage → ℕ → Stage → Prop where
  | stop {s : Stage} (hs : Valid r s) : Run r s 0 s
  | next {s t u : Stage} {n : ℕ} (hs : Valid r s) (ht : Valid r t) (st : Step s t)
      (tail : Run r t n u) : Run r s (n+1) u

theorem run_bound {r n : ℕ} {s u : Stage} (h : Run r s n u) :
    n + budget r u ≤ budget r s := by
  induction h with
  | stop _ => simp
  | next hv hw st _ ih =>
    have dec := decreases hv hw st
    omega

theorem queries {r n : ℕ} {u : Stage} (h : Run r ⟨0,true⟩ n u) :
    n ≤ 2 * r - 1 := by
  have t := run_bound h
  simp [budget] at t
  omega

theorem no_infinite_run {r : ℕ} (s : ℕ → Stage)
    (hv : ∀ n, Valid r (s n)) (ht : ∀ n, Step (s n) (s (n+1))) : False := by
  have h (n : ℕ) : budget r (s n) + n ≤ budget r (s 0) := by
    induction n with
    | zero => simp
    | succ n ih =>
      have drop := decreases (hv n) (hv (n+1)) (ht n)
      omega
  have bad := h (budget r (s 0) + 1)
  omega

end SymmetryOrderLaw.Refinement
