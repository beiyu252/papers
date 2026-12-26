import SymmetryOrder.Gravity.Closed
import Mathlib.Analysis.Calculus.ContDiff.Basic

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Radial.Closed.Chart

/-! # Derivatives on a meridional coordinate chart of (29) -/

open Real

abbrev Component := ℝ × ℝ → ℝ
def time (F : Component) (t x : ℝ) := fderiv ℝ F (t,x) (1,0)
def space (F : Component) (t x : ℝ) := fderiv ℝ F (t,x) (0,1)

variable {F : Component} {t x : ℝ}

lemma time_deriv (h : DifferentiableAt ℝ F (t,x)) :
    HasDerivAt (fun s => F (s,x)) (time F t x) t :=
  h.hasFDerivAt.comp_hasDerivAt t ((hasDerivAt_id' t).prodMk (hasDerivAt_const t x))

lemma space_deriv (h : DifferentiableAt ℝ F (t,x)) :
    HasDerivAt (fun y => F (t,y)) (space F t x) x :=
  h.hasFDerivAt.comp_hasDerivAt x ((hasDerivAt_const x t).prodMk (hasDerivAt_id' x))

lemma mixed_left (h : ContDiffAt ℝ 2 F (t,x)) :
    HasDerivAt (fun s => space F s x) (fderiv ℝ (fderiv ℝ F) (t,x) (1,0) (0,1)) t := by
  have h2 := (h.fderiv_right (by norm_num : 1+1 ≤ (2:WithTop ℕ∞))).differentiableAt le_rfl
  have hd := h2.hasFDerivAt.clm_apply (hasFDerivAt_const (𝕜 := ℝ) ((0,1) : ℝ × ℝ) (t,x))
  have hr := hd.comp_hasDerivAt t ((hasDerivAt_id' t).prodMk (hasDerivAt_const t x))
  simpa [space,Function.comp_def] using hr

lemma mixed_right (h : ContDiffAt ℝ 2 F (t,x)) :
    HasDerivAt (fun y => time F t y) (fderiv ℝ (fderiv ℝ F) (t,x) (0,1) (1,0)) x := by
  have h2 := (h.fderiv_right (by norm_num : 1+1 ≤ (2:WithTop ℕ∞))).differentiableAt le_rfl
  have hd := h2.hasFDerivAt.clm_apply (hasFDerivAt_const (𝕜 := ℝ) ((1,0) : ℝ × ℝ) (t,x))
  have hr := hd.comp_hasDerivAt x ((hasDerivAt_const x t).prodMk (hasDerivAt_id' x))
  simpa [time,Function.comp_def] using hr

lemma constant {g : ℝ → ℝ} (h : ∀ x ∈ Ioo (0:ℝ) π, HasDerivAt g 0 x)
    {x y : ℝ} (hx : x ∈ Ioo (0:ℝ) π) (hy : y ∈ Ioo (0:ℝ) π) : g x = g y := by
  refine (convex_Ioo (0:ℝ) π).is_const_of_fderivWithin_eq_zero (𝕜 := ℝ)
    (fun z hz => (h z hz).differentiableAt.differentiableWithinAt) ?_ hx hy
  intro z hz
  rw [fderivWithin_of_isOpen isOpen_Ioo hz,(h z hz).hasFDerivAt.fderiv]
  ext
  simp

end Radial.Closed.Chart

end SymmetryOrder

end
