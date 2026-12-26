import SymmetryOrder.Quantum.Observable

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Density.Coordinates

/-!
# The three-halves power and the full scale integral

The positive square root of the cube is unique. This also verifies
the meaning of the trace on the right of Eq. (4) at zero eigenvalues.
-/

open Resolution Levels Real

variable {H J : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
    (d : Coordinates H)

open Radial

def threeHalves := op d.e (fun i => d.w i * √(d.w i))
def traceValue := ∑' n, d.ρ.p n * √(d.ρ.p n)

omit [CompleteSpace H] in
lemma threeHalves_sum : HasSum (fun i => d.w i * √(d.w i)) d.traceValue := by
  have hn (i : ℕ) := mul_nonneg (d.ρ.nn i) (sqrt_nonneg (d.ρ.p i))
  exact (d.sums (fun x => x * √x) (by simp) _).mpr
    (Summable.of_nonneg_of_le hn d.ρ.weight_bound d.ρ.trace.summable).hasSum

theorem threeHalves_pos : d.threeHalves.IsPositive :=
  Resolution.positive d.e.orthonormal d.threeHalves_sum.summable
    (fun i => mul_nonneg (d.nn i) (sqrt_nonneg _))

omit [CompleteSpace H] in
lemma threeHalves_scalar (i : d.s) :
    ((↑(d.w i * √(d.w i)) : ℂ))^2 = (d.w i:ℂ)^3 := by
  rw [← Complex.ofReal_pow,mul_pow,sq_sqrt (d.nn _),← pow_succ,Complex.ofReal_pow]

lemma cube (i : d.s) : (d.T^3) (d.e i) = ((d.w i:ℂ)^3) • d.e i := by
  simp only [pow_succ,pow_zero,one_mul,T,ContinuousLinearMap.mul_apply,map_smul,
    eigen d.e.orthonormal d.trace.summable,smul_smul,mul_assoc]

theorem threeHalves_square : d.threeHalves^2 = d.T^3 := by
  apply determine d.e
  intro i
  rw [d.cube,sq,threeHalves,ContinuousLinearMap.mul_apply,
    eigen d.e.orthonormal d.threeHalves_sum.summable,map_smul,
    eigen d.e.orthonormal d.threeHalves_sum.summable,smul_smul,← sq,d.threeHalves_scalar]

theorem threeHalves_unique {B : H →L[ℂ] H} (hb : B.IsPositive) (h : B^2 = d.T^3) :
    B = d.threeHalves := by
  apply determine d.e
  intro i
  rw [threeHalves,eigen d.e.orthonormal d.threeHalves_sum.summable]
  have he := DFunLike.congr_fun h (d.e i)
  rw [d.cube,← d.threeHalves_scalar,sq,ContinuousLinearMap.mul_apply] at he
  rcases eq_or_lt_of_le (d.nn i) with hz | hp
  · rw [← hz,zero_mul,Complex.ofReal_zero,zero_smul]
    rw [← hz,zero_mul,Complex.ofReal_zero,zero_pow (by decide),zero_smul] at he
    apply (inner_self_eq_zero (𝕜 := ℂ)).mp
    rw [← swap _ _ hb,he,inner_zero_right]
  exact pos_square hb (mul_pos hp (sqrt_pos_of_pos hp)) he

theorem eq4 (b : HilbertBasis J ℂ H) :
    HasSum (fun j => inner ℂ (b j) (d.threeHalves (b j))) (d.traceValue:ℂ) ∧
    logIntegral d.ρ.D = ENNReal.ofReal (kappa*d.traceValue) ∧
    logIntegral d.ρ.D ≤ ENNReal.ofReal kappa := by
  refine ⟨?_,d.ρ.eq4⟩
  rw [← d.threeHalves_sum.tsum_eq]
  exact Resolution.trace d.e.orthonormal b d.threeHalves_sum.summable
    (fun i => mul_nonneg (d.nn i) (sqrt_nonneg _))

end Density.Coordinates

end SymmetryOrder

end
