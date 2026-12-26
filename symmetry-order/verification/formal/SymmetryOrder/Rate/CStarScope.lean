import SymmetryOrder.Rate.Identify
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order

noncomputable section

namespace SymmetryOrder.Rate.Tomography

/-!
# Norm-bounded observations on arbitrary unital C*-algebras

The order bound follows from functional calculus, not an input about
finite total energy or a finite number of degrees of freedom.
-/

variable {A B : Type*} [CStarAlgebra A] [po : PartialOrder A] [so : StarOrderedRing A]
    [Ring B] [StarRing B] [Algebra ℝ B] [StarModule ℝ B]

theorem cstar : bounded A := by
  apply certified
  intro x
  have hx : IsSelfAdjoint (x:A) := x.property
  have h : (x:A) ≤ ‖(x:A)‖ • (1:A) := by
    simpa only [Algebra.algebraMap_eq_smul_one] using hx.le_algebraMap_norm_self
  have k : -(‖(x:A)‖ • (1:A)) ≤ (x:A) := by
    simpa only [Algebra.algebraMap_eq_smul_one] using hx.neg_algebraMap_norm_le_self
  obtain ⟨u,hu⟩ := CStarAlgebra.nonneg_iff_eq_star_mul_self.mp (neg_le_iff_add_nonneg.mp k)
  obtain ⟨v,hv⟩ := CStarAlgebra.nonneg_iff_eq_star_mul_self.mp (sub_nonneg.mpr h)
  exact ⟨‖(x:A)‖,u,v,norm_nonneg _,(add_comm _ _).trans hu,hv⟩

include po so in
theorem cstar_iff (j : B →⋆ₐ[ℝ] A) : Test.law j ↔ determines j :=
  equivalent j cstar

end SymmetryOrder.Rate.Tomography
