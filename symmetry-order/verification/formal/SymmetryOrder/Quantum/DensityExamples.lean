import SymmetryOrder.Quantum.DensityTheorem

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Density

/-!
# Connecting the examples with the actual operator and scale laws

For a projection, the spectral formula reduces to a scalar multiple
of the projection itself. The nonlinear change of scale for one
eigenvalue cannot be applied to a sum.
-/

open Levels Excitation Resolution

variable {H J : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]

theorem projector_response (d : Coordinates H) (hp : d.T * d.T = d.T)
    {c : ℝ} (hc : 0 ≤ c) :
    d.Y c = (response c 1:ℂ) • d.T := by
  apply determine d.e
  intro i
  have he := eigen d.e.orthonormal d.trace.summable i
  have h := DFunLike.congr_fun hp (d.e i)
  rw [ContinuousLinearMap.mul_apply,Coordinates.T,he,map_smul,he,smul_smul] at h
  have h' := (smul_left_injective ℂ (d.e.orthonormal.ne_zero i)) h
  have hw : d.w i * d.w i = d.w i := Complex.ofReal_injective (by
    rw [Complex.ofReal_mul]
    exact h')
  rw [Coordinates.Y,eigen d.e.orthonormal (d.response_summable hc),
    ContinuousLinearMap.smul_apply,Coordinates.T,he,smul_smul]
  rcases mul_eq_zero.mp (show d.w i * (d.w i-1) = 0 by linarith) with hz | ho
  · simp [response,hz]
  rw [sub_eq_zero.mp ho,Complex.ofReal_one,mul_one]

theorem pure_operator {x : H} (hx : ‖x‖ = 1) (b : HilbertBasis J ℂ H) :
    ∃ d : Coordinates H, d.T = projector x ∧ ∀ c : ℝ, 0 ≤ c →
      d.Y c = pureSignal c x ∧ d.ρ.F c = 1/(1+c) := by
  obtain ⟨d,hd⟩ := Coordinates.exists_of_normalized b (Excitation.positive x) (trace_one hx b)
  have hp : d.T * d.T = d.T := by rw [← hd,project hx]
  refine ⟨d,hd.symm,fun _ hc => ?_⟩
  have h := projector_response d hp hc
  rw [← hd] at h
  refine ⟨h,?_⟩
  have hs := (d.eq2 hc b).2.1
  rw [h] at hs
  exact hs.unique (pure_total hx b hc)

/-- A two-point probability distribution with unequal positive weights. -/
theorem nonlinear_sum :
    let p : ℝ := 1/3
    let q : ℝ := 2/3
    let y := fun s => signal p s + signal q s
    0 < p ∧ 0 < q ∧ p + q = 1 ∧
    y 2 ≠ 2^4*y 1/(1+(2^4-1)*y 1) ∧
    4*signal p 1*(1-signal p 1) + 4*signal q 1*(1-signal q 1) ≠
      4*y 1*(1-y 1) := by
  norm_num [signal,Radial.phi]

end Density

end SymmetryOrder

end
