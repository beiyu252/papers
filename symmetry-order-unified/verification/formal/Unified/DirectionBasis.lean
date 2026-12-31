import Unified.RationalDirection
import Unified.LogObstruction

/-!
Exchanging coordinates and discarding redundant generators.
No independence assumption is imposed on the list of modes.
-/
noncomputable section
namespace Unified.DirectionBasis

open IntermediateField Finset

variable {E K : Type} [Field E] [Field K] [Algebra E K]

theorem exchange {x h : K} (ht : Transcendental E h) (ha : IsAlgebraic E⟮x⟯ h) :
    IsAlgebraic E⟮h⟯ x := by
  by_contra hn
  have tx : Transcendental (Algebra.adjoin E ({h} : Set K)) x :=
    transcendental_adjoin_iff.mp hn
  have ne : x ≠ h := by
    rintro rfl
    exact hn (isAlgebraic_algebraMap (AdjoinSimple.gen E x))
  have ih : AlgebraicIndepOn E id ({h} : Set K) :=
    (algebraicIndependent_singleton_iff (⟨h, rfl⟩ : ({h} : Set K))).mpr ht
  have ip : AlgebraicIndepOn E id ({x,h} : Set K) :=
    (AlgebraicIndepOn.insert_iff (show x ∉ ({h} : Set K) from ne)).mpr
      ⟨ih, by rw [Set.image_id]; exact tx⟩
  rw [Set.pair_comm] at ip
  have th := ((AlgebraicIndepOn.insert_iff (show h ∉ ({x} : Set K) from Ne.symm ne)).mp ip).2
  rw [Set.image_id] at th
  exact th (isAlgebraic_adjoin_iff.mp ha)

theorem change_parameter (x : K) {h : K} (ht : Transcendental E h)
    [FiniteDimensional E⟮x⟯ K] : FiniteDimensional E⟮h⟯ K := by
  have hx := exchange ht (IsAlgebraic.of_finite E⟮x⟯ h)
  letI := adjoin.finiteDimensional hx.isIntegral
  haveI : FiniteDimensional E⟮h⟯⟮x⟯ K := by
    change FiniteDimensional (E⟮h⟯⟮x⟯.restrictScalars E) K
    rw [adjoin_simple_comm]
    exact FiniteDimensional.right E⟮x⟯ E⟮x⟯⟮h⟯ K
  exact FiniteDimensional.trans E⟮h⟯ E⟮h⟯⟮x⟯ K

theorem remove_one (E : Type) [Field E] [Algebra E K] {s : Finset K} {x : K}
    [DecidableEq K] (hx : x ∈ s) [FiniteDimensional (adjoin E (s : Set K)) K] :
    FiniteDimensional (adjoin E (↑(s.erase x) : Set K))⟮x⟯ K := by
  change FiniteDimensional ((adjoin E (↑(s.erase x) : Set K))⟮x⟯.restrictScalars E) K
  rw [restrictScalars_adjoin_eq_sup, ← adjoin_union, Set.union_comm,
    Set.singleton_union, ← coe_insert, insert_erase hx]
  infer_instance

theorem minimal (E : Type) [Field E] [Algebra E K] (s : Finset K)
    [FiniteDimensional (adjoin E (s : Set K)) K] [DecidableEq K] :
    ∃ t : Finset K, t ⊆ s ∧ FiniteDimensional (adjoin E (t : Set K)) K ∧
      ∀ x ∈ t, Transcendental (adjoin E (↑(t.erase x) : Set K)) x := by
  classical
  let P (t : Finset K) := FiniteDimensional (adjoin E (t : Set K)) K
  let T := s.powerset.filter P
  have ms : s ∈ T := mem_filter.mpr ⟨mem_powerset.mpr (by rfl), inferInstance⟩
  obtain ⟨t,mt,ht⟩ := exists_min_image T Finset.card ⟨s,ms⟩
  obtain ⟨ts,ft⟩ := mem_filter.mp mt
  haveI : FiniteDimensional (adjoin E (t : Set K)) K := ft
  refine ⟨t,mem_powerset.mp ts,ft,?_⟩
  intro x hx ha
  haveI := remove_one E hx
  let B := adjoin E (↑(t.erase x) : Set K)
  haveI := adjoin.finiteDimensional ha.isIntegral
  have pf : P (t.erase x) := FiniteDimensional.trans B B⟮x⟯ K
  have mem : t.erase x ∈ T :=
    mem_filter.mpr ⟨mem_powerset.mpr ((erase_subset _ _).trans (mem_powerset.mp ts)),pf⟩
  exact (not_lt_of_ge (ht _ mem)) (card_erase_lt_of_mem hx)

end Unified.DirectionBasis
