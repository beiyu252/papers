import SymmetryOrder.Directional.Failure
import SymmetryOrder.Directional.Gains

noncomputable section

open Real Filter Set Topology

namespace SymmetryOrder.Directional.Branch

open Prediction Rate
open Axes (Six)

/-!
# What a redefinition of the two parts cannot repair

Allow a detector to use the entire past up to each slice, not only
the instantaneous Cauchy tuple. Its settings may vary arbitrarily.
-/

theorem later {b c : ℝ} (h : b < c) : past c b ≠ past c c := by
  intro he
  exact (branching h).2.2.2 (congrFun he ⟨c,mem_Iic.mpr le_rfl⟩)

abbrev Record (s : ℝ) := Iic s → ℝ × ℝ × ℝ × ℝ

theorem faithful {s b c : ℝ} (hs : s ≤ b) (hb : b < c)
    (S O : ∀ t, Record t → Record t → ℝ)
    (nil : ∀ t a, S t a a + O t a a = 0)
    (positive : ∀ t a a', a ≠ a' → 0 < S t a a' + O t a a') :
    S s (past s b) (past s c) + O s (past s b) (past s c) <
    S c (past c b) (past c c) + O c (past c b) (past c c) := by
  rw [identical hs hb.le,nil]
  exact positive _ _ _ (later hb)

theorem measured {s b c : ℝ} (hs : s ≤ b) (hb : b < c)
    (K H a d : Six ℝ) :
    let P := observe (Point.atPoint (past s b)) (Point.atPoint (past s c))
    let Q := observe (Point.atPoint (past c b)) (Point.atPoint (past c c))
    Axes.S P K a + Axes.O P K a = 0 ∧ Axes.S Q H d + Axes.O Q H d = 1/2 := by
  dsimp only
  rw [(Axes.formula _ _ _).2.2,(Axes.formula _ _ _).2.2]
  change Point.index (past s b) (past s c) / 2 = _ ∧
    Point.index (past c b) (past c c) / 2 = _
  rw [identical hs hb.le,Point.same,zero_div,Point.distinct (later hb)]
  exact ⟨rfl,rfl⟩

theorem obstruction {s b c : ℝ} (hs : s ≤ b) (hb : b < c) (K H a d : Six ℝ) :
    let P := observe (Point.atPoint (past s b)) (Point.atPoint (past s c))
    let Q := observe (Point.atPoint (past c b)) (Point.atPoint (past c c))
    EinsteinScalar (scale b) (rate b) (φ b) (speed b) ∧
    EinsteinScalar (scale c) (rate c) (φ c) (speed c) ∧
    (∀ t ≤ s, data t b = data t c) ∧ (∀ x y, |pressure x y| ≤ density x y) ∧
    Axes.S P K a + Axes.O P K a = 0 ∧ Axes.S Q H d + Axes.O Q H d = 1/2 :=
  ⟨solves _,solves _,fun t ht => (branching hb).2.2.1 t (ht.trans hs),
    fun x y => (dominant x y).2,measured hs hb K H a d⟩

end SymmetryOrder.Directional.Branch
