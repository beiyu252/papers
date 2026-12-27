import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

noncomputable section

open Real Set

namespace SymmetryOrder.Directional.Taub

/-!
# Two parameters, no use of an existence theorem

s is a dimensionless coordinate, L = 2l, μ = m/l in the Taub region.
The open set F > 0 is the homogeneous globally hyperbolic region.
Only its interior is used here.
-/

def g (s : ℝ) := 1+s^2
def f (μ s : ℝ) := (1+2*μ*s-s^2)/g s
def df (μ s : ℝ) := (2*μ-2*s-2*s*f μ s)/g s
def ddf (μ s : ℝ) := (-2-2*f μ s-4*s*df μ s)/g s
def q (μ s : ℝ) := √(f μ s)
def N (L μ s : ℝ) := L/(2*q μ s)
def a (L s : ℝ) := L*√(g s)
def b (L μ s : ℝ) := 2*L*q μ s
def U (L μ s : ℝ) := 2*q μ s*s/(L*g s)
def V (L μ s : ℝ) := df μ s/(L*q μ s)

theorem positive (s : ℝ) : 0 < g s := by unfold g; positivity

theorem dg (s : ℝ) : HasDerivAt g (2*s) s := by
  convert ((hasDerivAt_pow 2 s).const_add 1) using 1
  norm_num

theorem first (μ s : ℝ) : HasDerivAt (f μ) (df μ s) s := by
  have h := positive s
  have hm := (((hasDerivAt_id' s).const_mul (2*μ)).const_add 1).sub (hasDerivAt_pow 2 s)
  convert hm.div (dg s) h.ne' using 1
  unfold df f
  norm_num
  field_simp

theorem next (μ s : ℝ) : HasDerivAt (df μ) (ddf μ s) s := by
  have h := positive s
  have h₁ := (hasDerivAt_id' s).const_mul 2
  have h₂ := ((hasDerivAt_const s (2*μ)).sub h₁).sub (h₁.mul (first μ s))
  convert h₂.div (dg s) h.ne' using 1
  simp only [Pi.sub_apply,Pi.mul_apply]
  unfold ddf df
  field_simp
  ring

theorem constraint (μ s : ℝ) :
    s*g s*df μ s - (1-s^2)*f μ s + g s = 0 := by
  have h := positive s
  unfold df f
  field_simp
  unfold g
  ring

theorem open_region (μ : ℝ) : IsOpen {s | 0 < f μ s} :=
  isOpen_lt continuous_const (continuous_iff_continuousAt.mpr
    fun s => (first μ s).continuousAt)

variable {L μ s : ℝ} (hl : 0 < L) (hf : 0 < f μ s)

include hf

theorem dq : HasDerivAt (q μ) (df μ s/(2*q μ s)) s :=
  (first μ s).sqrt hf.ne'

theorem lapse (hl : 0 < L) : 0 < N L μ s ∧ 0 < a L s ∧ 0 < b L μ s := by
  have hp : 0 < q μ s := sqrt_pos.mpr hf
  have hg := positive s
  unfold N a b
  exact ⟨by positivity,by positivity,by positivity⟩

include hl

theorem horizontal :
    HasDerivAt (a L) (N L μ s * U L μ s * a L s) s := by
  have hp : 0 < q μ s := sqrt_pos.mpr hf
  have hg := positive s
  have ha := sqrt_pos.mpr hg
  convert ((dg s).sqrt hg.ne').const_mul L using 1
  unfold N U a
  field_simp
  rw [Real.sq_sqrt hg.le]

theorem vertical :
    HasDerivAt (b L μ) (N L μ s * V L μ s * b L μ s) s := by
  have hp : 0 < q μ s := sqrt_pos.mpr hf
  convert (dq hf).const_mul (2*L) using 1
  unfold N V b
  field_simp

end SymmetryOrder.Directional.Taub
