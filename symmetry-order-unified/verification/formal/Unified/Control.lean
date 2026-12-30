import Unified.Sensors
import Mathlib.Topology.Algebra.Module.FiniteDimension
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.ContDiff
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv

/-! Local control of a list of scalar readings. The extra coordinate
for trace keeps the entire analytic family on the probability simplex. -/
noncomputable section
namespace Unified.Settings
open Finset Matrix Filter Topology
open scoped ContDiff

variable {J : Type} [Fintype J] [DecidableEq J] (S : Plan J)

abbrev Space (J : Type) := Axes J → ℝ
def record (p : Space J) : Space J := fun k => ∑ i, scalar S (p i) k

omit [DecidableEq J] in
theorem record_regular {p : Space J} (hp : ∀ i, 0 < p i) :
    ContDiffAt ℝ ω (record S) p := by
  apply contDiffAt_pi.mpr
  intro k
  unfold record
  apply ContDiffAt.sum
  intro i _
  exact (responses_analytic S (hp i) k).comp p (f:=fun x : Space J => x i) (by fun_prop)

theorem record_derivative {p : Space J} (hp : ∀ i, 0 < p i)
    (hd : (evaluate (vector S) p).det ≠ 0) :
    ∃ L : Space J ≃L[ℝ] Space J, HasFDerivAt (record S) (L : Space J →L[ℝ] Space J) p := by
  let A := (evaluate (vector S) p)ᵀ
  have hA : IsUnit A.det := by rw [show A.det = _ from det_transpose _]; exact isUnit_iff_ne_zero.mpr hd
  let L := (A.toLinearEquiv' (A.invertibleOfIsUnitDet hA)).toContinuousLinearEquiv
  let d (k : Axes J) : Space J →L[ℝ] ℝ :=
    ∑ i, (vector S (p i) k) • ContinuousLinearMap.proj i
  have h (k : Axes J) : HasFDerivAt (fun x => record S x k) (d k) p := by
    unfold record d
    exact HasFDerivAt.fun_sum fun i _ =>
      (derivative S (hp i) k).comp_hasFDerivAt (𝕜:=ℝ) (f:=fun x : Space J => x i) p
        (hasFDerivAt_apply (𝕜:=ℝ) (F':=fun _ : Axes J => ℝ) i p)
  refine ⟨L, (hasFDerivAt_pi.mpr h).congr_fderiv ?_⟩
  apply ContinuousLinearMap.ext
  intro y
  funext k
  change (d k) y = (A *ᵥ y) k
  simp [d, ContinuousLinearMap.sum_apply, mulVec,dotProduct,A,evaluate]

theorem local_control :
    ∃ (p : Space J) (ψ : Space J → Space J) (r : ℝ),
      (∀ i, 0 < p i) ∧ (∑ i, p i) = 1 ∧ 0 < r ∧ ψ (record S p) = p ∧
      ∀ w, dist w (record S p) < r →
        (∀ i, 0 < ψ w i) ∧ ContDiffAt ℝ ω ψ w ∧ record S (ψ w) = w := by
  obtain ⟨p,hp,m,d⟩ := nonsingular_nodes S
  obtain ⟨L,hL⟩ := record_derivative S hp d
  have smooth := record_regular S hp
  have ho : (1 : WithTop ℕ∞) ≤ ω := le_top
  let ψ := smooth.localInverse hL ho
  have c : ψ (record S p) = p := smooth.localInverse_apply_image hL ho
  have reg : ContDiffAt ℝ ω ψ (record S p) := smooth.to_localInverse hL ho
  have rev : ∀ᶠ w in 𝓝 (record S p), record S (ψ w) = w :=
    (smooth.hasStrictFDerivAt' hL ho).eventually_right_inverse
  have pos : ∀ᶠ w in 𝓝 (record S p), ∀ i, 0 < ψ w i := by
    apply Filter.eventually_all.mpr
    intro i
    have h : ContinuousAt (fun w => ψ w i) (record S p) :=
      (continuousAt_apply i _).comp reg.continuousAt
    exact continuousAt_const.eventually_lt h (by rw [c]; exact hp i)
  obtain ⟨r,hr,e⟩ := Metric.eventually_nhds_iff.mp
    (pos.and ((reg.eventually (by simp)).and rev))
  exact ⟨p,ψ,r,hp,m,hr,c,fun _ hw => e hw⟩

/-- Vary one designated reading, keep all other readings fixed,
and retain a positive periodic curve for every real time. -/
theorem prescribe (k : Axes J) (hk : k ≠ some none) :
    ∃ (q : ℝ → Space J) (ε : ℝ), 0 < ε ∧
      ContDiff ℝ ω q ∧ Function.Periodic q (2*Real.pi) ∧
      (∀ t i, 0 < q t i) ∧ (∀ t, ∑ i, q t i = 1) ∧
      ∀ t j, record S (q t) j = record S (q 0) j +
        if j = k then ε * Real.sin t else 0 := by
  obtain ⟨p,ψ,r,_,m,hr,c,rev⟩ := local_control S
  let u (t : ℝ) := record S p + (r/2 * Real.sin t) • unit k
  have near (t : ℝ) : dist (u t) (record S p) < r := by
    have h : ‖unit k‖ = 1 := by rw [unit,Pi.norm_single,norm_one]
    rw [dist_eq_norm,show u t - record S p = _ from add_sub_cancel_left _ _, norm_smul,h,mul_one,
      Real.norm_eq_abs,abs_mul, abs_of_pos (half_pos hr)]
    nlinarith [Real.abs_sin_le_one t]
  have u0 : ψ (u 0) = p := by simpa [u] using c
  have per : Function.Periodic u (2*Real.pi) := by intro x; simp [u]
  have sm : ContDiff ℝ ω u := by unfold u; fun_prop
  refine ⟨ψ ∘ u,r/2,half_pos hr,contDiff_iff_contDiffAt.mpr (fun t =>
    (rev _ (near t)).2.1.comp t sm.contDiffAt),fun t => congrArg ψ (per t),
    fun t => (rev _ (near t)).1,?_,?_⟩
  · intro t
    have hv := congrFun (rev _ (near t)).2.2 (some none)
    simpa [record,scalar,u,unit, Pi.single_apply,Ne.symm hk,m] using hv
  · intro t j
    rw [Function.comp_apply, Function.comp_apply,u0,(rev _ (near t)).2.2]
    by_cases h : j = k <;> simp [u,unit,h]

end Unified.Settings
