import SymmetryOrder.Intrinsic.Cylinder
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.Analysis.Calculus.MeanValue

noncomputable section

open Real Set

namespace SymmetryOrder.Intrinsic.Spherical.Leaves

/-!
# A change of slice on the compact cylinder

The axial coordinate is periodic with period 2π. Graphs are
parametrized by a global time τ. The boost of the unit normal is
in the flat two-plane. This is distinct from scanning one graph.
-/

def height (τ z : ℝ) := τ + (sin τ/2)*sin z
def tilt (τ z : ℝ) := (sin τ/2)*cos z
def axis (τ z : ℝ) := √(1-tilt τ z^2)

theorem periodic (τ z : ℝ) :
    height τ (z+2*π) = height τ z ∧ axis τ (z+2*π) = axis τ z := by
  simp [height,axis,tilt]

theorem bound (x y : ℝ) (a : |x| ≤ 1) (b : |y| ≤ 1) :
    |x/2*y| ≤ 1/2 := by
  rw [abs_mul,abs_div,abs_of_pos (by norm_num : (0:ℝ) < 2)]
  exact (mul_le_of_le_one_right (by positivity : 0 ≤ |x|/2) b).trans (by linarith)

theorem slope (τ z : ℝ) : |tilt τ z| ≤ 1/2 :=
  bound _ _ (abs_sin_le_one _) (abs_cos_le_one _)

theorem axial (τ z : ℝ) : HasDerivAt (height τ) (tilt τ z) z :=
  ((hasDerivAt_sin z).const_mul (sin τ/2)).const_add τ

theorem temporal (τ z : ℝ) :
    HasDerivAt (fun s => height s z) (1+cos τ/2*sin z) τ :=
  (hasDerivAt_id' τ).add (((hasDerivAt_sin τ).div_const 2).mul_const (sin z))

theorem thickness (τ z : ℝ) : 0 < 1-tilt τ z^2 := by
  have a := pow_le_pow_left₀ (abs_nonneg _) (slope τ z) 2
  rw [sq_abs] at a
  linarith

theorem lorentz (τ z : ℝ) :
    let n := (axis τ z)⁻¹
    let u := tilt τ z
    0 < axis τ z ∧ axis τ z ^ 2 = 1-u^2 ∧ n^2-(u*n)^2 = 1 ∧ u*n - n*u = 0 := by
  dsimp only
  have h := thickness τ z
  have e : axis τ z^2 = 1-tilt τ z^2 := Real.sq_sqrt h.le
  refine ⟨Real.sqrt_pos.mpr h,e,?_,by ring⟩
  rw [mul_pow,inv_pow,e]
  field_simp

theorem slicing (z : ℝ) : Function.Bijective (fun τ => height τ z) := by
  have der (τ : ℝ) : 0 < deriv (fun s => height s z) τ := by
    rw [(temporal τ z).deriv]
    linarith [(abs_le.mp (bound _ _ (abs_cos_le_one τ) (abs_sin_le_one z))).1]
  refine ⟨(strictMono_of_deriv_pos der).injective,?_⟩
  intro t
  have f (τ : ℝ) := abs_le.mp (bound _ _ (abs_sin_le_one τ) (abs_sin_le_one z))
  have u : t ∈ Icc (height (t-1) z) (height (t+1) z) := by
    unfold height
    exact ⟨by linarith [f (t-1)],by linarith [f (t+1)]⟩
  obtain ⟨τ,_,e⟩ := intermediate_value_Icc (f := fun s => height s z) (by linarith : t-1 ≤ t+1)
    (continuous_iff_continuousAt.mpr fun s => (temporal s z).continuousAt).continuousOn u
  exact ⟨τ,e⟩

theorem field (R c h : ℝ) :
    let p : Jet := {cylinder R c with h := h}
    gauss p.spatial p.speeds = diagonal (1/R^2) 0 0 := by
  dsimp only
  rw [Jet.gauss_eq]
  simp [cylinder,Jet.round,Jet.cross]

end SymmetryOrder.Intrinsic.Spherical.Leaves
