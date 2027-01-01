import Unified.ExceptionalTimes

/-! Every scalar observation of a finite-dimensional linear orbit
satisfies a scalar constant-coefficient recurrence of bounded order.
Cayley-Hamilton is applied to a real matrix in a finite basis. -/
noncomputable section
namespace Unified.Incidence

open Set Filter Topology Metric MeasureTheory Module
open scoped ENNReal ContDiff

variable {P E : Type} [NormedAddCommGroup P] [NormedSpace ℝ P]
  [NormedAddCommGroup E] [NormedSpace ℝ E]

variable [FiniteDimensional ℝ E] {n : ℕ}

theorem recurrence (d : finrank ℝ E = n) (L : End ℝ E) :
    ∃ c : Fin n → ℝ, L ^ n = ∑ i, c i • L ^ (i : ℕ) := by
  subst n
  let e := LinearMap.toMatrixAlgEquiv (finBasis ℝ E)
  let p := (e L).charpoly
  have deg : p.natDegree = finrank ℝ E :=
    (e L).charpoly_natDegree_eq_dim.trans (Fintype.card_fin _)
  have h : Polynomial.aeval L p = 0 := by
    apply e.injective
    rw [map_zero]
    change (e.toAlgHom.comp (Polynomial.aeval L)) p = 0
    rw [← Polynomial.aeval_algHom]
    exact Matrix.aeval_self_charpoly _
  rw [Polynomial.aeval_eq_sum_range,Finset.sum_range_succ,
    (show p.coeff p.natDegree = 1 from (e L).charpoly_monic.coeff_natDegree),one_smul,deg] at h
  refine ⟨fun i => -p.coeff i,?_⟩
  rw [eq_neg_of_add_eq_zero_left (add_comm _ _ |>.trans h),← Fin.sum_univ_eq_sum_range]
  simp only [neg_smul,Finset.sum_neg_distrib]

def scalarList (n : ℕ) (L : End ℝ E) (u : E →ₗ[ℝ] ℝ) : E →ₗ[ℝ] (Fin n → ℝ) :=
  LinearMap.pi (fun i : Fin n => u.comp (L ^ (i : ℕ)))

def companion (c : Fin n → ℝ) : End ℝ (Fin n → ℝ) where
  toFun v i := if h : i.val + 1 < n then v ⟨i.val+1,h⟩ else ∑ j, c j * v j
  map_add' x y := by
    funext i
    split <;> simp [*,mul_add,Finset.sum_add_distrib]
  map_smul' r x := by
    funext i
    split <;> simp [*,Finset.mul_sum,mul_left_comm]

omit [FiniteDimensional ℝ E] in
theorem intertwine {L : End ℝ E} {c : Fin n → ℝ}
    (rel : L^n = ∑ i, c i • L ^ (i : ℕ)) (u : E →ₗ[ℝ] ℝ) (x : E) :
    scalarList n L u (L x) = companion c (scalarList n L u x) := by
  funext i
  change u ((L ^ i.val) (L x)) = if h : i.val + 1 < n then
      u ((L ^ (i.val+1)) x) else ∑ j : Fin n, c j * u ((L ^ j.val) x)
  split
  · rw [pow_succ,End.mul_apply]
  · have eq : i.val + 1 = n := by omega
    rw [← End.mul_apply,← pow_succ,eq,rel,LinearMap.sum_apply,map_sum]
    simp only [LinearMap.smul_apply,map_smul,smul_eq_mul]

end Unified.Incidence
