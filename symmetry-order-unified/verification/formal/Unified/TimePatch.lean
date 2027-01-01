import Unified.RegularGraph
import Unified.PartialOrbit

/-! Pull a local system of real roots to the whole line by a
bounded analytic change of time with a local analytic inverse.
No roots outside the patch enter the argument. -/
noncomputable section
namespace Unified.SpectralTest

open Set Filter Topology SymmetryOrderLaw Contact Germs
open scoped Matrix.Norms.Operator

variable {I : Type} [Fintype I] {a c : ℝ} {J : Set ℝ}
  {p : ℝ → I → ℝ} {f : I → ℝ → ℝ}

theorem time_chart (ha : J ∈ 𝓝 a) :
    ∃ (u v : ℝ → ℝ), (∀ x, u x ∈ J) ∧ (∀ x, AnalyticAt ℝ u x) ∧
      AnalyticAt ℝ v a ∧ v a = 0 ∧ (∀ᶠ t in 𝓝 a, u (v t) = t) := by
  obtain ⟨r,hr,sub⟩ := Metric.mem_nhds_iff.mp ha
  let u (x) := a + r/2 * Real.sin x
  have h (x) : AnalyticAt ℝ u x :=
    analyticAt_const.fun_add (analyticAt_const.fun_mul Real.analyticAt_sin)
  have z : u 0 = a := by simp [u]
  have d : HasDerivAt u (r/2) 0 := by
    simpa only [Real.cos_zero,mul_one] using (((Real.hasDerivAt_sin 0).const_mul (r/2)).const_add a)
  have nz : fderiv ℝ u 0 1 ≠ 0 := by
    rw [← deriv,d.deriv]
    exact (half_pos hr).ne'
  obtain ⟨v,vu,uv⟩ := Incidence.change_inverse
    (b := ContinuousLinearMap.id ℝ ℝ) (u := 1) rfl (h 0) nz
  have f : Incidence.changeCoord 1 (ContinuousLinearMap.id ℝ ℝ) u = u := by
    funext x
    simp [Incidence.changeCoord]
  rw [f] at vu uv
  rw [z] at uv
  refine ⟨u,v,fun x => sub ?_,h,uv.self_of_nhds.2,by rw [← z];exact vu.self_of_nhds,
    uv.mono fun _ ht => ht.1⟩
  unfold u
  rw [Metric.mem_ball,Real.dist_eq,add_sub_cancel_left,abs_mul,abs_of_pos (half_pos hr)]
  nlinarith [Real.abs_sin_le_one x]

end Unified.SpectralTest
