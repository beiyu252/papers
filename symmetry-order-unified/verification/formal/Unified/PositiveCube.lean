import Unified.PositiveOffset
import Unified.AffineCoordinates

/-! A single positive background for every coordinate vector
in the unit cube of the trace-zero Hermitian subspace. -/
noncomputable section
namespace Unified.Relations

open Set Module SymmetryOrderLaw Window Matrix Incidence
open scoped Matrix.Norms.Operator ComplexOrder

variable {I : Type} [Fintype I] [DecidableEq I] {n : ℕ}

omit [DecidableEq I] in
theorem positive_sum {T : Type} (s : Finset T) {q : T → Mat I} (h : ∀ i, (q i).PosSemidef) :
    (∑ i ∈ s, q i).PosSemidef := by
  classical
  induction s using Finset.induction with
  | empty => rw [Finset.sum_empty]; exact PosSemidef.zero
  | @insert i s hi ih => rw [Finset.sum_insert hi]; exact (h i).add ih

theorem segment_positive {X : Mat I} {c t : ℝ} (hc : 0 ≤ c)
    (h : (c • (1 : Mat I) + X).PosSemidef) (ht : t ∈ Icc (0:ℝ) 1) :
    (c • (1 : Mat I) + t • X).PosSemidef := by
  have a := (PosSemidef.one (n := I) (R := ℂ)).smul (mul_nonneg (sub_nonneg.mpr ht.2) hc)
  have e : ((1-t)*c) • (1 : Mat I) + t • (c • (1 : Mat I) + X) = c • 1 + t • X := by
    rw [sub_mul,one_mul,sub_smul,smul_add,smul_smul]
    abel
  rw [← e]
  exact a.add (h.smul ht.1)

theorem cube (I : Type) [Fintype I] [DecidableEq I] :
    ∃ C : ℝ, 0 < C ∧ ∀ x : Outputs I, (∀ i, x i ∈ Icc (0:ℝ) 1) →
      (C • (1 : Mat I) + outputMap I x).PosDef := by
  let e := Pi.basisFun ℝ (Fin (finrank ℝ (Tangent I)))
  let H (i) := outputMap I (e i)
  have h (i) : (H i).IsHermitian := ((zBasis I).symm (e i)).val.property
  choose c hc pc using fun i => Lower.shifted_positive (h i)
  refine ⟨1 + ∑ i, c i,add_pos_of_pos_of_nonneg zero_lt_one
    (Finset.sum_nonneg fun i _ => hc i),fun x hx => ?_⟩
  have p := positive_sum Finset.univ (fun i => segment_positive (hc i) (pc i) (hx i))
  rw [Finset.sum_add_distrib,← Finset.sum_smul] at p
  have eq : ∑ i, x i • H i = outputMap I x := by
    have q := congrArg (outputMap I) (e.sum_repr x)
    simpa only [H,e,Pi.basisFun_repr,map_sum,map_smul] using q
  rw [eq] at p
  rw [add_smul,one_smul,add_assoc]
  exact PosDef.one.add_posSemidef p

end Unified.Relations
