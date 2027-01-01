import Unified.DirectionalZeros
import Mathlib.Analysis.NormedSpace.HahnBanach.Extension
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.ContDiff

/-! Replace one coordinate by an analytic function with nonzero
derivative in that direction. This is an analytic local chart. -/
noncomputable section
namespace Unified.Incidence

open Set Filter Topology Metric MeasureTheory Module
open scoped ENNReal ContDiff

variable {P E : Type} [NormedAddCommGroup P] [NormedSpace ℝ P]
  [NormedAddCommGroup E] [NormedSpace ℝ E]

variable {u : E} {b : E →L[ℝ] ℝ} {g : E → ℝ} {x : E}

theorem dual (hu : u ≠ 0) : ∃ b : E →L[ℝ] ℝ, b u = 1 := by
  obtain ⟨c,_,h⟩ := exists_dual_vector ℝ u hu
  refine ⟨‖u‖⁻¹ • c,?_⟩
  rw [ContinuousLinearMap.smul_apply,h,smul_eq_mul]
  exact inv_mul_cancel₀ (norm_ne_zero_iff.mpr hu)

def changeCoord (u : E) (b : E →L[ℝ] ℝ) (g : E → ℝ) (y : E) :=
  y + (g y - b y) • u

theorem new_value (hb : b u = 1) (g : E → ℝ) (y : E) :
    b (changeCoord u b g y) = g y := by
  rw [changeCoord,map_add,map_smul,hb,smul_eq_mul,mul_one,add_sub_cancel]

theorem change_analytic (u : E) (b : E →L[ℝ] ℝ) (h : AnalyticAt ℝ g x) :
    AnalyticAt ℝ (changeCoord u b g) x :=
  analyticAt_id.fun_add ((h.fun_sub (b.analyticAt _)).fun_smul analyticAt_const)

theorem change_deriv (hb : b u = 1) (h : AnalyticAt ℝ g x)
    (nz : fderiv ℝ g x u ≠ 0) :
    LinearMap.ker (fderiv ℝ (changeCoord u b g) x) = ⊥ := by
  have d : HasFDerivAt (changeCoord u b g)
      (ContinuousLinearMap.id ℝ E + (fderiv ℝ g x - b).smulRight u) x :=
    (hasFDerivAt_id x).add
      ((h.differentiableAt.hasFDerivAt.sub b.hasFDerivAt).smul_const u)
  rw [d.fderiv,LinearMap.ker_eq_bot']
  intro y e
  change y + (fderiv ℝ g x y - b y) • u = 0 at e
  have z := congrArg b e
  rw [map_add,map_smul,hb,smul_eq_mul,mul_one,add_sub_cancel,map_zero] at z
  rw [z,zero_sub,neg_smul,← sub_eq_add_neg,sub_eq_zero] at e
  have r : b y * fderiv ℝ g x u = 0 := by
    rw [← smul_eq_mul,← map_smul,← e,z]
  rw [e,(mul_eq_zero.mp r).resolve_right nz,zero_smul]

variable [FiniteDimensional ℝ E]

theorem change_inverse (hb : b u = 1) (h : AnalyticAt ℝ g x)
    (nz : fderiv ℝ g x u ≠ 0) :
    let F := changeCoord u b g
    ∃ G : E → E, (∀ᶠ y in 𝓝 x, G (F y) = y) ∧
      ∀ᶠ z in 𝓝 (F x), F (G z) = z ∧ AnalyticAt ℝ G z := by
  letI := FiniteDimensional.complete ℝ E
  let F := changeCoord u b g
  let A := fderiv ℝ F x
  have hk : LinearMap.ker A = ⊥ := change_deriv hb h nz
  have hr : LinearMap.range A = ⊤ :=
    LinearMap.range_eq_top.mpr (LinearMap.injective_iff_surjective.mp (LinearMap.ker_eq_bot.mp hk))
  let B := ContinuousLinearEquiv.ofBijective A hk hr
  have hf : ContDiffAt ℝ ω F x := (change_analytic u b h).contDiffAt
  have d : HasFDerivAt F (B : E →L[ℝ] E) x :=
    (change_analytic u b h).differentiableAt.hasFDerivAt
  have one : (1 : WithTop ℕ∞) ≤ ω := le_top
  have s := hf.hasStrictFDerivAt' d one
  exact ⟨hf.localInverse d one,s.eventually_left_inverse,
    s.eventually_right_inverse.and (hf.to_localInverse d one).analyticAt.eventually_analyticAt⟩

end Unified.Incidence
