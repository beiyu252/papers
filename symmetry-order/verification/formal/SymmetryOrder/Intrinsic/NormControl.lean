import SymmetryOrder.Intrinsic.Uniform

noncomputable section

open Real

namespace SymmetryOrder.Intrinsic.Series

/-!
# A uniform norm estimate for a square-root instrument

The controls require a positive operator and a numerical range.
Neither commutation with a second input nor a positive spectral
gap enters the estimate.
-/

variable {A : Type*} [CStarAlgebra A] [po : PartialOrder A] [so : StarOrderedRing A]
    {x : A} {L : ℝ}

theorem numerical {r : ℝ} (a : 0 ≤ x) (b : x ≤ r • (1:A)) (c : 0 ≤ r) :
    ‖x‖ ≤ r := by
  rw [CStarAlgebra.norm_le_iff_le_algebraMap _ c a,Algebra.algebraMap_eq_smul_one]
  exact b

theorem nonnegative (a : 0 ≤ x) (l : 0 < L) (b : ‖x‖ ≤ L^2) (n : ℕ) :
    0 ≤ poly L x n ∧ poly L x n ≤ L • (1:A) := by
  have h := IsSelfAdjoint.of_nonneg a
  have q : (0:ℝ)^2 • (1:A) ≤ x := by simpa using a
  have u (t : ℝ) (ht : t ∈ spectrum ℝ x) : 0 ≤ t ∧ t ≤ L^2 := by
    simpa using limits q h b t ht
  have e := continuous L n
  rw [polynomial h,← Algebra.algebraMap_eq_smul_one,← cfc_const _ x h]
  constructor
  · apply cfc_nonneg
    intro t ht
    exact (bounded l (u t ht).1 (u t ht).2 n).1
  apply (cfc_le_iff _ _ _ e.continuousOn).mpr
  intro t ht
  exact (bounded l (u t ht).1 (u t ht).2 n).2.1.trans
    (Real.sqrt_le_iff.mpr ⟨l.le,(u t ht).2⟩)

theorem residual (a : 0 ≤ x) (l : 0 < L) (b : ‖x‖ ≤ L^2) (n : ℕ) :
    ‖root x - poly L x n‖ ≤ margin L n := by
  have q : (0:ℝ)^2 • (1:A) ≤ x := by simpa using a
  have u := bounds q (IsSelfAdjoint.of_nonneg a) l b n
  exact numerical u.2.1 u.2.2 (by unfold margin; positivity)

theorem remaining (a : 0 ≤ x) (l : 0 < L) (b : x ≤ L • (1:A)) :
    ‖L • (1:A) - x‖ ≤ L :=
  numerical (sub_nonneg.mpr b) (sub_le_self _ a) l.le

end SymmetryOrder.Intrinsic.Series
