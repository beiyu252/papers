import Mathlib.MeasureTheory.Measure.Real
import Mathlib.MeasureTheory.Constructions.BorelSpace.Order
import Mathlib.Data.Real.Sqrt
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Positivity

noncomputable section

open Set MeasureTheory Real

namespace SymmetryOrder.Intrinsic.Eight

/-!
# A finite obstruction in the unit three-sphere

For the eight centres ±e_i take sin(radius) = 2/3. Two closed
hemispheres cover the sphere. Neither uniformity of the competing
mass measure nor zero boundary mass is assumed.
-/

abbrev Axis := Fin 4 × Bool

variable {X : Type*} [MeasurableSpace X]

structure Space (X : Type*) [MeasurableSpace X] where
  coord : Fin 4 → X → ℝ
  unit : ∀ x, ∑ j, coord j x ^ 2 = 1
  observed : ∀ j, Measurable (coord j)

variable (S : Space X)

def height (i : Axis) (x : X) := if i.2 then S.coord i.1 x else -S.coord i.1 x
def cap (a : ℝ) (i : Axis) := {x | a ≤ height S i x}

theorem measurable (a : ℝ) (i : Axis) : MeasurableSet (cap S a i) := by
  have h : Measurable (height S i) := by
    unfold height
    cases i with
    | mk i b =>
      cases b
      · exact (S.observed i).neg
      · exact S.observed i
  exact h measurableSet_Ici

theorem covers : cap S 0 (0,true) ∪ cap S 0 (0,false) = univ := by
  ext x
  simp only [cap,mem_union,mem_setOf_eq,height,mem_univ,iff_true]
  simpa using le_total (0:ℝ) (S.coord 0 x)

theorem component {x : X} {i : Axis} (h : x ∈ cap S (√5/3) i) :
    5/9 ≤ S.coord i.1 x ^ 2 := by
  change √5/3 ≤ height S i x at h
  have e : height S i x ^ 2 = S.coord i.1 x ^ 2 := by
    unfold height; split <;> simp
  rw [← e]
  have a := pow_le_pow_left₀ (by positivity : (0:ℝ) ≤ √5/3) h 2
  rw [div_pow,Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 5)] at a
  norm_num at a
  exact a

theorem separate (i j : Axis) (d : i ≠ j) :
    Disjoint (cap S (√5/3) i) (cap S (√5/3) j) := by
  rw [Set.disjoint_left]
  intro x hi hj
  by_cases e : i.1 = j.1
  · have b : i.2 ≠ j.2 := fun b => d (Prod.ext e b)
    change √5/3 ≤ height S i x at hi
    change √5/3 ≤ height S j x at hj
    have a : height S i x = -height S j x := by
      unfold height; rw [e]
      cases h : i.2 <;> cases k : j.2 <;> simp [h,k] at b ⊢
    linarith [show 0 < √5 by positivity]
  have a := Finset.sum_le_sum_of_subset_of_nonneg
    (f := fun k => S.coord k x ^ 2) (Finset.subset_univ ({i.1,j.1} : Finset (Fin 4)))
    (fun _ _ _ => sq_nonneg _)
  rw [Finset.sum_pair e,S.unit] at a
  linarith only [a,component S hi,component S hj]

theorem bound (μ : Measure X) [IsFiniteMeasure μ] (a b : ℝ)
    (small : ∀ i, a ≤ μ.real (cap S (√5/3) i))
    (big : ∀ sign, μ.real (cap S 0 (0,sign)) ≤ b) : 8*a ≤ 2*b := by
  have hd : Set.PairwiseDisjoint (↑(Finset.univ : Finset Axis)) (cap S (√5/3)) :=
    fun i _ j _ d => separate S i j d
  have h := Finset.sum_le_sum (s := Finset.univ) (fun i _ => small i)
  rw [← measureReal_biUnion_finset (μ := μ) hd (fun i _ => measurable S _ _)] at h
  have h' := h.trans (measureReal_mono (subset_univ _))
  rw [← covers S] at h'
  have a' := h'.trans (measureReal_union_le _ _)
  simp only [Finset.sum_const,Finset.card_univ,Fintype.card_prod,Fintype.card_fin,
    Fintype.card_bool,nsmul_eq_mul] at a'
  norm_num at a'
  linarith only [a',big true,big false]

theorem error_floor (μ : Measure X) [IsFiniteMeasure μ] {m δ : ℝ} (hm : 0 < m)
    (small : ∀ i, (1-δ)*(2/3)^3*m ≤ μ.real (cap S (√5/3) i))
    (big : ∀ sign, μ.real (cap S 0 (0,sign)) ≤ (1+δ)*m) : 5/59 ≤ δ := by
  have h := bound S μ _ _ small big
  apply le_of_mul_le_mul_right _ hm
  linarith only [h]

theorem impossible (μ : Measure X) [IsFiniteMeasure μ] {m : ℝ} (hm : 0 < m)
    (small : ∀ i, μ.real (cap S (√5/3) i) = (2/3)^3*m)
    (big : ∀ sign, μ.real (cap S 0 (0,sign)) = m) : False := by
  linarith only [hm,bound S μ _ _ (fun i => (small i).ge) (fun i => (big i).le)]

end SymmetryOrder.Intrinsic.Eight
