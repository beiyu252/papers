import Unified.ChangeBasis
import Unified.ScheduleBounds

/-! Accumulation at a finite point is sufficient but not necessary on
an unbounded set. One can prescribe a separate open set for each time. -/
noncomputable section
namespace Unified.Incidence

open Set Filter Topology Metric MeasureTheory Module
open scoped ENNReal ContDiff

variable {P E : Type} [NormedAddCommGroup P] [NormedSpace ℝ P]
  [NormedAddCommGroup E] [NormedSpace ℝ E]

open Matrix SymmetryOrderLaw Contact
open scoped Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I]

variable {J : Type} [Fintype J]


open Sampling

def count (n : ℕ) := threshold (n+1) + 1

theorem select_in {U : ℕ → Set ℝ} (op : ∀ j, IsOpen (U j)) (ne : ∀ j, (U j).Nonempty) :
    ∃ x : ℕ → ℝ, (∀ j, x j ∈ U j) ∧ DecidesEntropy (range x) := by
  have h (n : ℕ) : ∃ t : Fin (count n) → ℝ, (∀ j, t j ∈ U (Nat.pair n j.val)) ∧
      t ∉ Bad (Fin (n+1)) (Fin (count n)) :=
    box (I := Fin (n+1)) (J := Fin (count n)) (by rw [Fintype.card_fin,Fintype.card_fin]; exact Nat.lt_succ_self _)
      (U := fun j => U (Nat.pair n j.val)) (fun _ => op _) (fun _ => ne _)
  choose t ht ok using h
  choose y hy using ne
  let g (ij : ℕ × ℕ) (j : ℕ) := if e : ij.2 < count ij.1 then
    t ij.1 ⟨ij.2,e⟩ else y j
  let x (j : ℕ) := g j.unpair j
  refine ⟨x,fun j => ?_,?_⟩
  · unfold x g
    split
    · rename_i e
      have p := ht j.unpair.1 ⟨j.unpair.2,e⟩
      simpa only [Nat.pair_unpair] using p
    · exact hy _
  intro K _ _ _ L A c d r
  obtain ⟨n,hn⟩ := Nat.exists_eq_succ_of_ne_zero (Fintype.card_pos (α := K)).ne'
  by_contra no
  apply ok n
  apply bad_transfer (Fintype.equivFinOfCardEq hn)
  refine ⟨L,A,c,d,no,fun j => r _ ⟨Nat.pair n j.val,?_⟩⟩
  unfold x
  rw [Nat.unpair_pair]
  simp only [g,dif_pos j.isLt]

theorem escape {x : ℕ → ℝ} (hx : ∀ j : ℕ, (j : ℝ) < x j) :
    ¬ Accumulates (range x) := by
  rintro ⟨a,h⟩
  obtain ⟨n,hn⟩ := exists_nat_gt a
  have cl : IsClosed ((x '' Iio n) \ {a}) :=
    (((finite_Iio n).image x).diff).isClosed
  have out : ((x '' Iio n) \ {a})ᶜ ∈ 𝓝 a :=
    cl.isOpen_compl.mem_nhds (fun v => v.2 rfl)
  obtain ⟨u,⟨j,rfl⟩,ne,lt,exc⟩ := (h.and_eventually
    (show ∀ᶠ u in 𝓝[≠] a, u ≠ a ∧ u < n ∧ u ∈ ((x '' Iio n) \ {a})ᶜ by
      filter_upwards [self_mem_nhdsWithin,mem_nhdsWithin_of_mem_nhds (gt_mem_nhds hn),
        mem_nhdsWithin_of_mem_nhds out] with u he lt no
      exact ⟨he,lt,no⟩)).exists
  exact exc ⟨⟨j,by change j < n; exact_mod_cast (hx j).trans lt,rfl⟩,ne⟩

theorem sparse : ∃ S : Set ℝ, DecidesEntropy S ∧ ¬ Accumulates S := by
  obtain ⟨x,hx,ok⟩ := select_in (U := fun j => Ioi (j : ℝ)) (fun _ => isOpen_Ioi)
    (fun _ => nonempty_Ioi)
  exact ⟨_,ok,escape hx⟩

end Unified.Incidence
