import Unified.Balance
import Unified.Examples

/-! The finite cut test also characterizes the order for all convex sums.
Rational values used in the third figure are checked independently here. -/
noncomputable section
namespace Unified.Cuts
open Finset

variable {I : Type} [Fintype I] [DecidableEq I]
variable {X Y : Snapshot I} {g : Grid}

theorem convex_hinge (x : ℝ) : ConvexOn ℝ Set.univ (hinge x) := by
  have u : Convex ℝ (Set.univ : Set ℝ) := convex_univ
  exact ((convexOn_id u).sub (concaveOn_const x u)).sup (convexOn_const 0 u)

theorem convex_sum (m : common g X Y)
    (h : ∀ i ∈ range g.n, 0 ≤ gap g (levelsOf X) (levelsOf Y) i)
    {f : ℝ → ℝ} (hf : ConvexOn ℝ Set.univ f) :
    (∑ j, f (levelsOf Y j)) ≤ ∑ j, f (levelsOf X j) := by
  apply sub_nonneg.mp
  rw [difference g f m.1 m.2 ((levels_prob X).2.trans (levels_prob Y).2.symm)]
  apply sum_nonneg
  intro i hi
  apply mul_nonneg _ (h i hi)
  have z := mem_range.mp hi
  exact sub_nonneg.mpr (hf.slope_mono_adjacent (Set.mem_univ _) (Set.mem_univ _)
    (g.inc _ _ (by omega) (by omega)) (g.inc _ _ (by omega) (by omega)))

theorem finite_order (m : common g X Y) :
    dominates X Y ↔ ∀ i ∈ range g.n, 0 ≤ gap g (levelsOf X) (levelsOf Y) i :=
  ⟨fun h _ _ => sub_nonneg.mpr (h _), fun h x => convex_sum m h (convex_hinge x)⟩

theorem convex_order (X Y : Snapshot I) :
    dominates X Y ↔ ∀ f : ℝ → ℝ, ConvexOn ℝ Set.univ f →
      (∑ j, f (levelsOf Y j)) ≤ ∑ j, f (levelsOf X j) := by
  obtain ⟨g,m⟩ := common_grid X Y
  exact ⟨fun h _ hf => convex_sum m ((finite_order m).mp h) hf,
    fun h x => h _ (convex_hinge x)⟩

def valueAt (p q : Fin 3 → ℝ) (x : ℝ) :=
  (∑ i, hinge x (p i)) - ∑ i, hinge x (q i)

open Examples in
theorem plotted_cuts :
    valueAt a b (1/6) = -1/9 ∧ valueAt a b (4/9) = 1/6 ∧ valueAt a b (1/2) = 1/6 ∧
    valueAt c d (1/9) = -1/9 ∧ valueAt c d (1/2) = 5/18 ∧
    gain a (1/2) - gain b (1/2) = -4/315 := by
  rw [same_bits_different_gain.2.1,same_bits_different_gain.2.2]
  norm_num [valueAt,hinge,a,b,c,d,Fin.sum_univ_succ,max_def]

def adjacent (f : ℝ → ℝ) (x y z : ℝ) :=
  (f z - f y)/(z - y) - (f y - f x)/(y - x)

theorem plotted_weights :
    adjacent (gainAtom (1/3)) 0 (1/9) (1/2) = 9/10 ∧
    adjacent (gainAtom (1/3)) (1/9) (1/2) (7/9) = 9/25 ∧
    9/10 * (1/9:ℝ) = 1/10 ∧ 9/25 * (5/18:ℝ) = 1/10 := by
  norm_num [adjacent,gainAtom,atom]

end Unified.Cuts
