import Unified.GermRigidity
import Mathlib.RingTheory.Polynomial.Vieta

/-! Recover algebraicity of each root without ordering or separating
the roots. Repeated roots and zero roots are allowed. -/
noncomputable section
namespace Unified.SpectralTest

open Finset Polynomial

variable {F K : Type} [Field F] [Field K] [Algebra F K] {I : Type} [Fintype I]
  {x y : I → K}

def elementary (x : I → K) := (univ.val.map x).esymm

def characteristic (x : I → K) := ∏ i, (X - C (x i))

theorem coefficient (x : I → K) (k : ℕ) (h : k ≤ Fintype.card I) :
    (characteristic x).coeff k =
      (-1) ^ (Fintype.card I - k) * elementary x (Fintype.card I - k) := by
  have v := Multiset.prod_X_sub_C_coeff (univ.val.map x) (k := k) (by simpa using h)
  simpa only [Multiset.map_map,Multiset.card_map,Finset.card_val,Finset.card_univ,
    characteristic,elementary,Finset.prod,Function.comp_def] using v

theorem above (x : I → K) (k : ℕ) (h : Fintype.card I < k) :
    (characteristic x).coeff k = 0 :=
  coeff_eq_zero_of_natDegree_lt (by simpa [characteristic] using h)

theorem algebraic_slots
    (h : ∀ k ≤ Fintype.card I, elementary x k ∈ algebraicClosure F K)
    (i : I) : IsAlgebraic F (x i) := by
  let B := algebraicClosure F K
  have mem : characteristic x ∈ lifts (algebraMap B K) := by
    apply (lifts_iff_coeff_lifts _).mpr
    intro k
    have m : (characteristic x).coeff k ∈ B := by
      rcases le_or_gt k (Fintype.card I) with l|l
      · rw [coefficient x _ l]
        exact B.mul_mem (pow_mem (B.neg_mem B.one_mem) _) (h _ (Nat.sub_le _ _))
      · rw [above x _ l]
        exact B.zero_mem
    exact ⟨⟨_,m⟩,rfl⟩
  obtain ⟨P,hP⟩ := (mem_lifts _).mp mem
  apply IsAlgebraic.restrictScalars F (S := B)
  refine ⟨P,?_,?_⟩
  · rintro rfl
    exact (monic_prod_X_sub_C x univ).ne_zero (hP.symm.trans (Polynomial.map_zero _))
  rw [aeval_def,← eval_map,hP,characteristic,eval_prod]
  exact Finset.prod_eq_zero (mem_univ i) (by simp)

end Unified.SpectralTest
