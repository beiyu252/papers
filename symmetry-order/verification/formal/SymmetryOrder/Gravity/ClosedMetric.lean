import SymmetryOrder.Gravity.MetricCurvature
import SymmetryOrder.Gravity.ClosedCounterexample

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Radial.Closed.World

/-!
# The metric of Eq. (29) in the regular polar chart

All terms of the Einstein tensor below are obtained by differentiating
the lapse and the area radius. The spatial components of the metric
are time independent. The lapse has an unrestricted time derivative
in the general chart calculation.
-/

open Real Frame Frame.Axis

variable (W : World)

def spacetime : MetricChart := ⟨W.a,W.size,W.lapse,W.r⟩

lemma metric_q : W.spacetime.q = cos := by
  ext x
  change deriv W.r x / W.a = cos x
  rw [(W.r_d x).1.deriv,mul_div_cancel_left₀ _ W.size.ne']

lemma metric_p (t : ℝ) : W.spacetime.p t = W.slope t := by
  ext x
  change deriv (W.lapse t) x / W.a = W.slope t x
  rw [(W.lapse_d t x).1.deriv,mul_div_cancel_left₀ _ W.size.ne']

lemma time_b (t : ℝ) : DifferentiableAt ℝ W.b t := by
  unfold b
  simp only [tanh_eq_sinh_div_cosh]
  have hx : DifferentiableAt ℝ (fun u : ℝ => u / W.a) t :=
    differentiableAt_id.div_const _
  exact (((differentiable_sinh _).comp t hx).div ((differentiable_cosh _).comp t hx)
    (cosh_pos _).ne').const_mul _

theorem chart_regular (t : ℝ) {x θ : ℝ} (hx : x ∈ Ioo (0:ℝ) π) (hs : sin θ ≠ 0) :
    W.spacetime.Regular t x θ := by
  have hn : DifferentiableAt ℝ (fun u => W.lapse u x) t :=
    ((W.time_b t).mul_const (cos x)).const_add 1
  refine ⟨W.lapse_pos _ _,W.regular_poles.2.2.2.2 _ hx,hs,hn,?_,
    (W.lapse_d t x).1.differentiableAt,?_,(W.r_d x).1.differentiableAt,?_⟩
  · simp only [MetricChart.acc,W.metric_p]
    exact ((((W.time_b t).neg.mul_const (sin x)).div_const W.a).div hn (W.lapse_pos _ _).ne')
  · rw [W.metric_p]
    exact (W.lapse_d t x).2.differentiableAt
  rw [W.metric_q]
  exact differentiable_cos x

theorem jet_eq (t x θ : ℝ) :
    W.spacetime.jet t x θ = W.jet t x (cos θ / sin θ / W.r x)
      (deriv (fun s => W.spacetime.acc s x) t / W.lapse t x) := by
  have hn : deriv (W.spacetime.p t) x / W.spacetime.L = W.hessian t x := by
    rw [W.metric_p,(W.lapse_d t x).2.deriv]
    exact mul_div_cancel_left₀ _ W.size.ne'
  rw [W.metric_p] at hn
  simp only [MetricChart.jet,jet,hn,MetricChart.acc,W.metric_p,W.metric_q,
    (hasDerivAt_cos x).deriv]
  rfl

theorem static_space (u v x θ : ℝ) (i : Axis) (hi : i ≠ time) :
    W.spacetime.component u x θ i = W.spacetime.component v x θ i := by
  cases i <;> simp_all [MetricChart.component]

theorem component_equations (t : ℝ) {x θ : ℝ} (hx : x ∈ Ioo (0:ℝ) π)
    (hs : sin θ ≠ 0) :
    let E := W.spacetime.einstein t x θ
    E time time = 8*π*W.G*W.density ∧
    E ray ray = 8*π*W.G*W.pressure t x ∧
    E pol pol = 8*π*W.G*W.pressure t x ∧
    E azi azi = 8*π*W.G*W.pressure t x ∧
    (∀ i j, i ≠ j → E i j = 0) ∧ |W.pressure t x| < W.density := by
  have h := W.chart_regular t hx hs
  simp only [MetricChart.einstein_eq h,W.jet_eq]
  have hf := W.field_equations t x (cos θ / sin θ / W.r x)
    (W.spacetime.jet t x θ).atime (sin_pos_of_mem_Ioo hx).ne'
  refine ⟨hf.1,hf.2.1,hf.2.2.1,hf.2.2.2.1,?_,W.dominant t x⟩
  intro i j hij
  rw [Jet.einstein]
  cases i <;> cases j <;> first | rfl | exact (hij rfl).elim

end Radial.Closed.World

end SymmetryOrder

end
