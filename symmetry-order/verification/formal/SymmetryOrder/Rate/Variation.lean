import Mathlib.Topology.EMetricSpace.BoundedVariation
import Mathlib.Analysis.Normed.Group.Basic
import Mathlib.Tactic.Linarith

noncomputable section

open Set
open scoped ENNReal

namespace SymmetryOrder.Rate

/-!
# The least nonnegative additive accounting of an ordered sweep

The endpoint bound and additivity are explicit global postulates,
distinct from local normalization by a weak orbit. Extended values
retain divergent ends. No integral over unresolved derivatives occurs.
-/

variable {D : Type*} [LinearOrder D]

def total (m : D → ℝ) (S : Set D) := eVariationOn m S

def bill (m : D → ℝ) (n : ℕ) (u : ℕ → D) :=
  ∑ i ∈ Finset.range n, edist (m (u (i+1))) (m (u i))

theorem least {m : D → ℝ} {S : Set D} {E : ℝ≥0∞} :
    total m S ≤ E ↔ ∀ n u, Monotone u → (∀ i, u i ∈ S) → bill m n u ≤ E := by
  constructor
  · intro h n u hu hs
    exact le_trans (eVariationOn.sum_le m n hu hs) h
  · intro h
    apply iSup_le
    rintro ⟨n,u,hu,hs⟩
    exact h n u hu hs

theorem glue (m : D → ℝ) {a b c : D} (hab : a ≤ b) (hbc : b ≤ c) :
    total m (Icc a b) + total m (Icc b c) = total m (Icc a c) := by
  simpa [total] using eVariationOn.Icc_add_Icc m hab hbc (mem_univ b)

theorem endpoint (m : D → ℝ) {a b : D} (h : a ≤ b) :
    ENNReal.ofReal |m b-m a| ≤ total m (Icc a b) := by
  rw [← Real.dist_eq,← edist_dist]
  exact eVariationOn.edist_le m (right_mem_Icc.mpr h) (left_mem_Icc.mpr h)

theorem minimal (m : D → ℝ) (B : D → D → ℝ≥0∞)
    (segment : ∀ a b, a ≤ b → ENNReal.ofReal |m b-m a| ≤ B a b)
    (join : ∀ a b c, a ≤ b → b ≤ c → B a b + B b c = B a c)
    (a b : D) : total m (Icc a b) ≤ B a b := by
  apply least.mpr
  intro n u hu hs
  have bound (k : ℕ) : bill m k u ≤ B (u 0) (u k) := by
    induction k with
    | zero => simp [bill]
    | succ k ih =>
      have h₁ := hu (Nat.le_succ k)
      have h₂ := segment _ _ h₁
      rw [bill,Finset.sum_range_succ,edist_dist,Real.dist_eq]
      exact (add_le_add ih h₂).trans_eq (join _ _ _ (hu (Nat.zero_le k)) h₁)
  have hl := (hs 0).1
  have hr := (hs n).2
  have he := (hs n).1
  apply (bound n).trans
  rw [← join a (u n) b he hr,← join a (u 0) (u n) hl (hu (Nat.zero_le n))]
  exact le_trans le_add_self le_self_add

theorem rising {m : D → ℝ} {a b : D} (h : a ≤ b) (hm : MonotoneOn m (Icc a b)) :
    total m (Icc a b) = ENNReal.ofReal (m b-m a) := by
  have ha := left_mem_Icc.mpr h
  have hb := right_mem_Icc.mpr h
  have he := endpoint m h
  rw [abs_of_nonneg (sub_nonneg.mpr (hm ha hb h))] at he
  exact le_antisymm (by simpa [total] using hm.eVariationOn_le ha hb) he

theorem invert (m : D → ℝ) (S : Set D) :
    total (fun x => -m x) S = total m S := by
  have e (f : D → ℝ) : total (fun x => -f x) S ≤ total f S := by
    apply least.mpr
    intro n u hu hs
    simpa only [bill,total,edist_dist,Real.dist_eq,neg_sub_neg,abs_sub_comm] using eVariationOn.sum_le f n hu hs
  exact le_antisymm (e m) (by simpa using e (fun x => -m x))

theorem falling {m : D → ℝ} {a b : D} (h : a ≤ b) (hm : AntitoneOn m (Icc a b)) :
    total m (Icc a b) = ENNReal.ofReal (m a-m b) := by
  rw [← invert]
  have e : MonotoneOn (fun x => -m x) (Icc a b) := fun _ hx _ hy le => neg_le_neg (hm hx hy le)
  rw [rising h e,neg_sub_neg]

theorem direction (m : D → ℝ) {S : Set D} (g : D → D)
    (cover : g '' S = S) (h : MonotoneOn g S ∨ AntitoneOn g S) :
    total (m ∘ g) S = total m S := by
  rcases h with h|h
  · rw [total,eVariationOn.comp_eq_of_monotoneOn m g h,cover]
    rfl
  · rw [total,eVariationOn.comp_eq_of_antitoneOn m g h,cover]
    rfl

theorem triangle (f g : D → ℝ) (S : Set D) :
    total (fun x => f x + g x) S ≤ total f S + total g S := by
  apply least.mpr
  intro n u hu hs
  apply le_trans _ (add_le_add (eVariationOn.sum_le f n hu hs) (eVariationOn.sum_le g n hu hs))
  rw [bill,← Finset.sum_add_distrib]
  apply Finset.sum_le_sum
  intro i _
  rw [edist_dist,edist_dist,edist_dist,← ENNReal.ofReal_add (dist_nonneg) (dist_nonneg)]
  apply ENNReal.ofReal_le_ofReal
  rw [Real.dist_eq,Real.dist_eq,Real.dist_eq,add_sub_add_comm]
  exact abs_add_le _ _

theorem change (f g : D → ℝ) (S : Set D) :
    let d := total (fun x => f x - g x) S
    total f S ≤ total g S + d ∧ total g S ≤ total f S + d := by
  refine ⟨?_,?_⟩
  · simpa only [add_sub_cancel] using triangle g (fun x => f x - g x) S
  · dsimp only
    rw [← invert (fun x => f x - g x)]
    simpa only [neg_sub,add_sub_cancel] using triangle f (fun x => g x - f x) S

end SymmetryOrder.Rate
