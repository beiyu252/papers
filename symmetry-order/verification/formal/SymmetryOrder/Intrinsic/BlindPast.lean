import SymmetryOrder.Intrinsic.Prehistory
import SymmetryOrder.Intrinsic.Nonlinear
import SymmetryOrder.Directional.NoGo

noncomputable section

open Real Set

namespace SymmetryOrder.Intrinsic.Delay

open Prediction Rate
open Directional.Axes (Six)

/-!
# An entire smooth past does not identify its future

The detectors see arbitrarily many orders of time differentiation,
including nonlinear combinations thereof, at all earlier events.
They do not receive the release time.
-/

variable {b c s : ℝ} (p : 0 ≤ b) (h : b < c) (hs : s ≤ b)

include h in
theorem separates : rate b c < rate c c := by
  rw [(stopped le_rfl).1,rate,polynomial]
  have u := start h
  have v : 0 < 2*(log (field b c))^2-2*log (field b c)+1 := by
    nlinarith [sq_nonneg (2*log (field b c)-1)]
  exact sub_lt_self _ (by positivity)

include h in
theorem geometry : 3 * rate c c ^ 2 < 3 * rate b c ^ 2 := by
  have w := mul_neg_of_neg_of_pos (show rate c c + rate b c < 0 by
    linarith [(stopped (le_refl c)).1,separates h]) (sub_pos.mpr (separates h))
  linarith

include p h hs

theorem prediction {D : Type*} (f : ℝ → D) (sep : f b ≠ f c) :
    ¬ ∃ g : Record s → D, ∀ u ∈ ({b,c} : Set ℝ), g (past u s) = f u := by
  rintro ⟨g,hg⟩
  exact sep ((hg b (by simp)).symm.trans
    ((congrArg g (same p h hs)).trans (hg c (by simp))))

theorem faithful (S O : ∀ t, Record t → Record t → ℝ)
    (nil : ∀ t a, S t a a + O t a a = 0)
    (pos : ∀ t a a', a ≠ a' → 0 < S t a a' + O t a a') :
    S s (past b s) (past c s) + O s (past b s) (past c s) <
    S c (past b c) (past c c) + O c (past b c) (past c c) := by
  rw [same p h hs,nil]
  exact pos _ _ _ (later h)

theorem measured (H K a d : Six ℝ) :
    let P := observe (Point.atPoint (past b s)) (Point.atPoint (past c s))
    let Q := observe (Point.atPoint (past b c)) (Point.atPoint (past c c))
    gain P H a = 0 ∧ gain Q K d = 1/2 := by
  dsimp only
  rw [sum,sum]
  change Point.index (past b s) (past c s) / 2 = _ ∧
    Point.index (past b c) (past c c) / 2 = _
  rw [same p h hs,Point.same,zero_div,Point.distinct (later h)]
  exact ⟨rfl,rfl⟩

theorem obstruction (H K a d : Six ℝ) :
    let P := observe (Point.atPoint (past b s)) (Point.atPoint (past c s))
    let Q := observe (Point.atPoint (past b c)) (Point.atPoint (past c c))
    EinsteinScalar (scale b) (rate b) (field b) (speed b) ∧
    EinsteinScalar (scale c) (rate c) (field c) (speed c) ∧
    (∀ t ≤ s, past b t = past c t) ∧ (∀ x y, |pressure x y| ≤ density x y) ∧
    3 * rate c c ^ 2 < 3 * rate b c ^ 2 ∧ gain P H a = 0 ∧ gain Q K d = 1/2 :=
  ⟨solves _,solves _,fun _ ht => same p h (ht.trans hs),
    dominant,geometry h,measured p h hs H K a d⟩

end SymmetryOrder.Intrinsic.Delay
