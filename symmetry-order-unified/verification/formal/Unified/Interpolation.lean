import Unified.Comparison
import Mathlib.Analysis.Convex.Slope
import Mathlib.Analysis.SpecialFunctions.Log.NegMulLog

/-! Exact discrete integration by parts on an arbitrary common grid.
There is no interpolation error since every eigenvalue is a knot. -/
noncomputable section
namespace Unified.Cuts
open Finset

/-- There are n interior knots, indexed from 1 to n. -/
structure Grid where
  n : ℕ
  x : ℕ → ℝ
  nn : ∀ i, i ≤ n+1 → 0 ≤ x i
  inc : ∀ i j, i < j → j ≤ n+1 → x i < x j

variable {ι : Type} [Fintype ι] {p q : ι → ℝ}

def fits (g : Grid) (p : ι → ℝ) : Prop := ∀ i, ∃ j ≤ g.n+1, p i = g.x j

theorem exists_grid (hp : ∀ i, 0 ≤ p i) (hq : ∀ i, 0 ≤ q i) :
    ∃ g : Grid, fits g p ∧ fits g q := by
  classical
  let s : Finset ℝ := insert 0 (insert 1 (univ.image p ∪ univ.image q))
  have size : 1 < s.card := one_lt_card.mpr ⟨0,by simp [s],1,by simp [s],zero_ne_one⟩
  have pos (u : ℝ) (h : u ∈ s) : 0 ≤ u := by
    simp only [s, mem_insert,mem_union,mem_image] at h
    rcases h with rfl|rfl|⟨i,_,rfl⟩|⟨i,_,rfl⟩
    · exact le_rfl
    · exact zero_le_one
    · exact hp i
    · exact hq i
  let o := s.orderIsoOfFin rfl
  let x (j : ℕ) := if h : j < s.card then (o ⟨j,h⟩).val else (0:ℝ)
  let g : Grid :=
    { n := s.card-2
      x := x
      nn := fun i hi => by
        dsimp [x]
        rw [dif_pos (show i < s.card by omega)]
        exact pos _ (o _).property
      inc := fun i j hij hj => by
        dsimp [x]
        rw [dif_pos (show i < s.card by omega),dif_pos (show j < s.card by omega)]
        exact o.strictMono (show (⟨i,_⟩ : Fin s.card) < ⟨j,_⟩ from hij) }
  have cover (u : ℝ) (hu : u ∈ s) : ∃ j ≤ g.n+1, u = g.x j := by
    obtain ⟨j,he⟩ := o.surjective ⟨u,hu⟩
    refine ⟨j,?_,?_⟩
    · change j.val ≤ s.card-2+1
      omega
    · change u = x j.val
      rw [show x j.val = (o j).val by simp [x],he]
  exact ⟨g,fun i => cover _ (by simp [s]),fun i => cover _ (by simp [s])⟩

def hinge (x z : ℝ) := max (z-x) 0
def secant (g : Grid) (f : ℝ → ℝ) (i : ℕ) :=
  (f (g.x (i+1)) - f (g.x i)) / (g.x (i+1) - g.x i)
def bend (g : Grid) (f : ℝ → ℝ) (i : ℕ) :=
  secant g f (i+1) - secant g f i

theorem chord (g : Grid) (f : ℝ → ℝ) {i : ℕ} (hi : i ≤ g.n) :
    secant g f i * (g.x (i+1) - g.x i) = f (g.x (i+1)) - f (g.x i) :=
  div_mul_cancel₀ _ (sub_pos.mpr (g.inc _ _ (by omega) (by omega))).ne'

theorem prefix_line (g : Grid) (f : ℝ → ℝ) (z : ℝ)
    (k : ℕ) (hk : k ≤ g.n) (hz : g.x k ≤ z) :
    f (g.x 0) + secant g f 0 * (z - g.x 0) +
      ∑ i ∈ range k, bend g f i * hinge (g.x (i+1)) z =
      f (g.x k) + secant g f k * (z - g.x k) := by
  induction k with
  | zero => simp
  | succ k ih =>
    have i := ih (by omega) ((g.inc k (k+1) (by omega) (by omega)).le.trans hz)
    rw [sum_range_succ, ← add_assoc, i, hinge, max_eq_left (sub_nonneg.mpr hz), bend]
    linear_combination (chord g f (i:=k) (by omega))

theorem interpolation (g : Grid) (f : ℝ → ℝ) {j : ℕ} (hj : j ≤ g.n+1) :
    f (g.x j) = f (g.x 0) + secant g f 0 * (g.x j - g.x 0) +
      ∑ i ∈ range g.n, bend g f i * hinge (g.x (i+1)) (g.x j) := by
  by_cases le : j ≤ g.n
  · have tail :
        (∑ i ∈ range j, bend g f i * hinge (g.x (i+1)) (g.x j)) =
        ∑ i ∈ range g.n, bend g f i * hinge (g.x (i+1)) (g.x j) := by
      apply sum_subset (range_mono le)
      intro i hi notmem
      have a := mem_range.mp hi
      have b := mt mem_range.mpr notmem
      have v := g.inc j (i+1) (by omega) (by omega)
      rw [hinge,max_eq_right (sub_nonpos.mpr v.le), mul_zero]
    rw [← tail, prefix_line g f _ j le le_rfl]
    ring
  · have a : j = g.n+1 := by omega
    subst j
    rw [prefix_line g f _ g.n le_rfl (g.inc _ _ (by omega) le_rfl).le,
      chord g f le_rfl]
    ring

def gap (g : Grid) (p q : ι → ℝ) (i : ℕ) :=
  (∑ j, hinge (g.x (i+1)) (p j)) - ∑ j, hinge (g.x (i+1)) (q j)

def test (g : Grid) (f : ℝ → ℝ) (p q : ι → ℝ) :=
  ∑ i ∈ range g.n, bend g f i * gap g p q i

theorem interpolate_sum (g : Grid) (f : ℝ → ℝ) (hp : fits g p) :
    ∑ j, f (p j) = (∑ _j : ι, f (g.x 0)) +
      secant g f 0 * ((∑ j, p j) - ∑ _j : ι, g.x 0) +
      ∑ i ∈ range g.n, bend g f i * ∑ j, hinge (g.x (i+1)) (p j) := by
  have one (t : ι) :
      f (p t) = f (g.x 0) + secant g f 0 * (p t - g.x 0) +
        ∑ i ∈ range g.n, bend g f i * hinge (g.x (i+1)) (p t) := by
    obtain ⟨j,hj,e⟩ := hp t
    rw [e, interpolation g f hj]
  conv_lhs => arg 2; ext t; rw [one t]
  rw [sum_add_distrib,sum_add_distrib,← mul_sum, sum_sub_distrib]
  congr 1
  rw [sum_comm]
  simp_rw [mul_sum]

theorem difference (g : Grid) (f : ℝ → ℝ) (hp : fits g p) (hq : fits g q)
    (mass : ∑ i, p i = ∑ i, q i) :
    (∑ i, f (p i)) - (∑ i, f (q i)) = test g f p q := by
  rw [interpolate_sum g f hp,interpolate_sum g f hq,mass,add_sub_add_left_eq_sub]
  simp only [test,gap,mul_sub,sum_sub_distrib]

end Unified.Cuts
