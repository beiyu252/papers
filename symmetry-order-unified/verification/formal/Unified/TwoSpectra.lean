import Unified.Between
import Unified.Continuity

/-! A mixed set of readings: d-2 distinct gain priors and one
entropy fraction. Any ordering of the three snapshots is allowed. -/
noncomputable section
namespace Unified.Hybrid
open Finset Matrix SymmetryOrderLaw
open scoped Matrix.Norms.Operator ComplexOrder

variable {I K : Type} [Fintype I] [DecidableEq I] [Nonempty I]
variable {X : K → Snapshot I} {T : Finset ℝ} {v : ℝ}

def readGain (t : ℝ) (A : Snapshot I) := gain (levelsOf A) t

structure Common (X : K → Snapshot I) (T : Finset ℝ) (v : ℝ) : Prop where
  size : T.card+2 = Fintype.card I
  inside : ∀ t ∈ T, t ∈ Set.Ioo (0:ℝ) 1
  fraction : v ∈ Set.Ioc (0:ℝ) 1
  g : ∀ i j, ∀ t ∈ T, readGain t (X i) = readGain t (X j)
  e : ∀ i j, alongEntropy (levelsOf (X i)) v = alongEntropy (levelsOf (X j)) v

theorem separates (h : Common X T v) {t : ℝ} (ht : t ∈ Set.Ioo (0:ℝ) 1) (out : t ∉ T)
    (i j : K) (e : readGain t (X i) = readGain t (X j)) : sameSpectrum (X i) (X j) := by
  have sz : (insert t T).card + 1 = Fintype.card I := by
    rw [card_insert_of_notMem out,h.size]
  have ok : ∀ r ∈ insert t T, r ∈ Set.Ioo (0:ℝ) 1 := by
    intro r hr
    rcases mem_insert.mp hr with rfl|m
    · exact ht
    · exact h.inside r m
  have a := levels_prob (X i)
  have b := levels_prob (X j)
  apply (finite_test a.1 b.1 a.2 b.2 _ sz ok).mp
  intro r hr
  rcases mem_insert.mp hr with rfl|m
  · exact e
  · exact h.g i j _ m

theorem not_between (h : Common X T v) {t : ℝ} (ht : t ∈ Set.Ioo (0:ℝ) 1)
    (i j k : K) (a : readGain t (X i) < readGain t (X j))
    (b : readGain t (X j) < readGain t (X k)) : False :=
  no_middle (levels_prob (X i)) (levels_prob (X k)) (levels_prob (X j))
    h.size h.inside (h.g i j) (h.g k j) h.fraction (h.e j i) (h.e j k) ht a b

theorem at_most_two (h : Common X T v) (i j k : K) :
    sameSpectrum (X i) (X j) ∨ sameSpectrum (X i) (X k) ∨ sameSpectrum (X j) (X k) := by
  obtain ⟨t,ht,n⟩ := (Set.Ioo_infinite (show (0:ℝ)<1 by norm_num)).exists_notMem_finset T
  let f (a : K) := readGain t (X a)
  have e := separates h ht n
  have bad := not_between h ht
  by_contra! no
  have u : f i ≠ f j := fun eq => no.1 (e i j eq)
  have w : f i ≠ f k := fun eq => no.2.1 (e i k eq)
  have z : f j ≠ f k := fun eq => no.2.2 (e j k eq)
  rcases u.lt_or_gt with a|a <;> rcases w.lt_or_gt with b|b <;> rcases z.lt_or_gt with c|c
  all_goals first
    | exact bad _ _ _ a b
    | exact bad _ _ _ b a
    | exact bad _ _ _ a c
    | exact bad _ _ _ c a
    | exact bad _ _ _ b c
    | exact bad _ _ _ c b

theorem gain_continuous {t : ℝ} (ht : t ∈ Set.Ioo (0:ℝ) 1) :
    Continuous (readGain (I:=I) t) := by
  apply Limits.continuous_reading (fun p : I → ℝ => gain p t)
  · unfold gain
    apply continuousOn_finset_sum
    intro i _ p hp
    apply ContinuousAt.continuousWithinAt
    have z := mix_pos (weight_pos I) (hp.1 i) ht
    unfold atom
    fun_prop (disch := exact z.ne')
  · exact fun _ _ h => all_statistics h _

theorem connected [TopologicalSpace K] [PreconnectedSpace K]
    (h : Common X T v) (c : Continuous X) (i j : K) : sameSpectrum (X i) (X j) := by
  obtain ⟨t,ht,n⟩ := (Set.Ioo_infinite (show (0:ℝ)<1 by norm_num)).exists_notMem_finset T
  let f := readGain t ∘ X
  have cf : Continuous f := (gain_continuous ht).comp c
  have no (a b : K) (lt : f a < f b) : False := by
    obtain ⟨m,l,u⟩ := exists_between lt
    obtain ⟨k,rfl⟩ := intermediate_value_univ a b cf (show m ∈ Set.Icc (f a) (f b) from ⟨l.le,u.le⟩)
    exact not_between h ht a k b l u
  exact separates h ht n i j (le_antisymm (le_of_not_gt (no j i)) (le_of_not_gt (no i j)))

end Unified.Hybrid
