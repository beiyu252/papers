import Unified.ScaledCauchy
import Unified.RegularFiber

/-!
A holomorphic root on a punctured disk of a polynomial with meromorphic
coefficients is meromorphic at the center. The degree is fixed only on
the punctured disk, not at the center.
-/
noncomputable section
namespace Unified.Monodromy

open Filter Topology Polynomial Finset Metric BranchModel

theorem root_limit {d m : ℕ} {p : ℂ → ℂ[X]} {w : ℂ → ℂ}
    (hp : ∀ᶠ v in 𝓝[≠] (0 : ℂ), p v ≠ 0 ∧ (p v).natDegree = d ∧ (p v).IsRoot (w v))
    (hm : 0 < m)
    (h : ∀ i ∈ range d, Tendsto
      (fun v => v ^ m * ((p v).coeff i / (p v).coeff d)) (𝓝 (0:ℂ)) (𝓝 0)) :
    Tendsto (fun v => v ^ m * w v) (𝓝[≠] (0:ℂ)) (𝓝 0) := by
  have pm : Tendsto (fun v : ℂ => v ^ m) (𝓝 0) (𝓝 0) := by
    simpa only [id,zero_pow hm.ne'] using (continuousAt_id (x := (0:ℂ))).pow m |>.tendsto
  apply Metric.tendsto_nhds.mpr
  intro ε he
  have he' : 0 < ε/3 := by linarith
  have sm : ∀ᶠ v in 𝓝 (0:ℂ), ∀ i ∈ range d,
      ‖v ^ m * ((p v).coeff i / (p v).coeff d)‖ ≤ ε/3 :=
    (eventually_all_finset _).mpr fun i hi =>
      (Metric.tendsto_nhds.mp (h i hi) _ he').mono fun _ hv =>
        (by rw [dist_zero_right] at hv; exact hv.le)
  have sc : ∀ᶠ v in 𝓝 (0:ℂ), ‖v ^ m‖ ≤ ε/3 :=
    (Metric.tendsto_nhds.mp pm _ he').mono fun _ hv => by
      rw [dist_zero_right] at hv; exact hv.le
  filter_upwards [hp,(sm.and sc).filter_mono nhdsWithin_le_nhds] with v hv u
  rw [dist_zero_right]
  apply lt_of_le_of_lt (scaled_cauchy hv.1 hv.2.2 u.2 ?_) (by linarith)
  rw [leadingCoeff,hv.2.1]
  exact u.1

theorem meromorphic_root {d : ℕ} {p : ℂ → ℂ[X]} {w : ℂ → ℂ}
    (hp : ∀ᶠ v in 𝓝[≠] (0 : ℂ), p v ≠ 0 ∧ (p v).natDegree = d ∧ (p v).IsRoot (w v))
    (hc : ∀ i, MeromorphicAt (fun v => (p v).coeff i) 0)
    (hw : ∀ᶠ v in 𝓝[≠] (0 : ℂ), AnalyticAt ℂ w v) : MeromorphicAt w 0 := by
  obtain ⟨m,hm,h⟩ := common_exponent d _ (fun i => (hc i).fun_div (hc d))
  have lim := root_limit hp hm h
  have c : ContinuousAt (fun v => v ^ m * w v) 0 := by
    apply continuousWithinAt_compl_self.mp
    unfold ContinuousWithinAt
    simp only [zero_pow hm.ne',zero_mul]
    exact lim
  refine ⟨m,?_⟩
  simp only [sub_zero,smul_eq_mul]
  apply Complex.analyticAt_of_differentiable_on_punctured_nhds_of_continuousAt _ c
  filter_upwards [hw] with v hv
  exact ((analyticAt_id.fun_pow m).fun_mul hv).differentiableAt

theorem eval_meromorphic {Z : ℂ → ℂ} (hm : MeromorphicAt Z 0) (p : ℂ[X]) :
    MeromorphicAt (fun v => eval (Z v) p) 0 := by
  induction p using Polynomial.induction_on' with
  | add p q hp hq => simp only [eval_add]; exact hp.fun_add hq
  | monomial n c =>
    simp only [eval_monomial]
    exact (MeromorphicAt.const c 0).fun_mul (hm.fun_pow n)

theorem algebraic_pole {Z w : ℂ → ℂ} {p : Curve} (hm : MeromorphicAt Z 0)
    (hr : ∀ᶠ v in 𝓝[≠] (0:ℂ), Regular p (Z v) ∧ atPoint p (Z v) (w v) = 0)
    (hw : ∀ᶠ v in 𝓝[≠] (0:ℂ), AnalyticAt ℂ w v) : MeromorphicAt w 0 := by
  refine meromorphic_root (p := fun v => fiber p (Z v)) (d := p.natDegree)
    (hr.mono fun _ h => ⟨fiber_ne h.1,h.1.1,h.2⟩) (fun i => ?_) hw
  simp only [fiber,coeff_map]
  exact eval_meromorphic hm _

end Unified.Monodromy
