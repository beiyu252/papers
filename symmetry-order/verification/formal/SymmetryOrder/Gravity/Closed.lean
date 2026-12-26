import SymmetryOrder.Gravity.Orbit

noncomputable section

open Filter Set MeasureTheory Real
open scoped Topology ENNReal NNReal

namespace SymmetryOrder.Radial

/-!
# The closed model (29)

We compute the field equations using the Ricci tensor from Frame.
A local scalar-curvature obstruction is stronger than excluding just
the displayed coordinate time as a Killing parameter. Even the time
component of a locally scalar-preserving flow must vanish off the equator
at t = 0. The argument uses only differentiability of the polar angle along
the flow in the regular polar chart.
-/

namespace Closed
open Frame Frame.Axis

lemma tanh_bound (x : ℝ) : |tanh x| < 1 := by
  rw [tanh_eq_sinh_div_cosh,abs_div,abs_of_pos (cosh_pos _),
    div_lt_iff₀ (cosh_pos _),one_mul]
  apply (sq_lt_sq₀ (abs_nonneg _) (cosh_pos _).le).mp
  rw [sq_abs]
  linarith [cosh_sq_sub_sinh_sq x]

lemma tanh_zero_d : HasDerivAt tanh 1 0 := by
  rw [show tanh = fun x => sinh x/cosh x from funext tanh_eq_sinh_div_cosh]
  exact ((hasDerivAt_sinh 0).div (hasDerivAt_cosh 0) (cosh_pos 0).ne').congr_deriv (by simp)

structure World where
  a : ℝ
  G : ℝ
  δ : ℝ
  size : 0 < a
  grav : 0 < G
  positive : 0 < δ
  small : δ ≤ 1/4

namespace World
variable (W : World)

def r (χ : ℝ) := W.a * sin χ
def b (t : ℝ) := W.δ*tanh (t/W.a)
def lapse (t χ : ℝ) := 1 + W.b t*cos χ
def slope (t χ : ℝ) := -W.b t*sin χ/W.a
def hessian (t χ : ℝ) := -W.b t*cos χ/W.a^2

def jet (t χ c atime : ℝ) : Jet where
  a := W.slope t χ / W.lapse t χ
  h := cos χ/W.r χ
  c := c
  atime := atime
  nxx := W.hessian t χ/W.lapse t χ
  rxx := (-sin χ/W.a)/W.r χ
  invArea := 1/W.r χ^2

def C := 1/(8*π*W.G*W.a^2)
def density := 3*W.C
def pressure (t χ : ℝ) := W.C*(-3+2/W.lapse t χ)
def curvature (t χ : ℝ) := (12-6/W.lapse t χ)/W.a^2

theorem r_d (χ : ℝ) :
    HasDerivAt W.r (W.a*cos χ) χ ∧ HasDerivAt cos (-W.a*(sin χ/W.a)) χ := by
  have := W.size
  exact ⟨(hasDerivAt_sin χ).const_mul _,(hasDerivAt_cos χ).congr_deriv (by field_simp)⟩

theorem regular_poles : W.r 0 = 0 ∧ W.r π = 0 ∧ cos 0 = 1 ∧ cos π = -1 ∧
    ∀ χ ∈ Ioo (0:ℝ) π, 0 < W.r χ := by
  simp only [r,sin_zero,sin_pi,cos_zero,cos_pi,mul_zero,true_and]
  exact fun _ h => mul_pos W.size (sin_pos_of_mem_Ioo h)

theorem lapse_bounds (t χ : ℝ) : 3/4 ≤ W.lapse t χ ∧ W.lapse t χ ≤ 5/4 := by
  have h : |W.b t*cos χ| ≤ 1/4 := by
    rw [b,abs_mul,abs_mul,abs_of_pos W.positive]
    exact (mul_le_of_le_one_right (by have := W.positive; positivity) (abs_cos_le_one χ)).trans
      ((mul_le_of_le_one_right W.positive.le (tanh_bound _).le).trans W.small)
  unfold lapse
  constructor <;> linarith [(abs_le.mp h).1,(abs_le.mp h).2]

theorem lapse_pos (t χ : ℝ) : 0 < W.lapse t χ := by linarith [(W.lapse_bounds t χ).1]

theorem lapse_d (t χ : ℝ) :
    HasDerivAt (W.lapse t) (W.a*W.slope t χ) χ ∧
    HasDerivAt (W.slope t) (W.a*W.hessian t χ) χ := by
  have := W.size
  refine ⟨(((hasDerivAt_cos χ).const_mul (W.b t)).const_add 1).congr_deriv ?_,
    (((hasDerivAt_sin χ).const_mul (-W.b t)).div_const W.a).congr_deriv ?_⟩
  · unfold slope
    field_simp
  · unfold hessian
    field_simp

theorem form (t χ c atime : ℝ) (hs : sin χ ≠ 0) :
    let J := W.jet t χ c atime
    J.kt = 1/W.a^2 ∧ J.kr = 1/W.a^2 ∧
    J.a*J.h = J.nxx ∧ J.nxx = -(W.lapse t χ-1)/(W.a^2*W.lapse t χ) := by
  have := W.size
  have := W.lapse_pos t χ
  dsimp [Jet.kt,Jet.kr,jet,slope,hessian,r]
  refine ⟨?_,?_,?_,?_⟩
  · field_simp
    linarith [sin_sq_add_cos_sq χ]
  · field_simp
  · field_simp
  · rw [show W.lapse t χ-1 = W.b t*cos χ by unfold lapse;ring]
    field_simp

theorem field_equations (t χ c atime : ℝ) (hs : sin χ ≠ 0) :
    let J := W.jet t χ c atime
    J.ein time time = 8*π*W.G*W.density ∧
    J.ein ray ray = 8*π*W.G*W.pressure t χ ∧
    J.ein pol pol = 8*π*W.G*W.pressure t χ ∧
    J.ein azi azi = 8*π*W.G*W.pressure t χ ∧
    J.ein time ray = 0 ∧ J.scalar = W.curvature t χ := by
  obtain ⟨h1,h2,h3,h4⟩ := W.form t χ c atime hs
  have h := W.size
  have hg := W.grav
  have hn := W.lapse_pos t χ
  simp only [Jet.einstein,Jet.scalar_formula,h1,h2,h3,h4,density,pressure,C,curvature,
    show 4*(W.jet t χ c atime).a*(W.jet t χ c atime).h =
      4*((W.jet t χ c atime).a*(W.jet t χ c atime).h) by ring,
    show 2*(W.jet t χ c atime).a*(W.jet t χ c atime).h =
      2*((W.jet t χ c atime).a*(W.jet t χ c atime).h) by ring]
  refine ⟨?_,?_,?_,?_,True.intro,?_⟩ <;> field_simp <;> ring

theorem C_pos : 0 < W.C := by have := W.grav; have := W.size; unfold C; positivity

theorem dominant (t χ : ℝ) : |W.pressure t χ| < W.density := by
  have hp := W.lapse_pos t χ
  have hl : 2/W.lapse t χ < 6 :=
    (div_lt_iff₀ hp).mpr (by linarith [(W.lapse_bounds t χ).1])
  have hh : |-3+2/W.lapse t χ| < 3 :=
    abs_lt.mpr ⟨by linarith [div_pos (by norm_num : (0:ℝ) < 2) hp],by linarith⟩
  rw [pressure,abs_mul,abs_of_pos W.C_pos,density,mul_comm 3]
  exact mul_lt_mul_of_pos_left hh W.C_pos

/-- Derivative along an arbitrary path through the t = 0 slice. -/
theorem obstruction {t χ : ℝ → ℝ} {u v : ℝ}
    (h0 : t 0 = 0) (ht : HasDerivAt t u 0) (hχ : HasDerivAt χ v 0) :
    HasDerivAt (fun y => W.curvature (t y) (χ y)) (6*W.δ*cos (χ 0)*u/W.a^3) 0 := by
  have ha := W.size
  have hh : HasDerivAt tanh 1 (t 0/W.a) := by rw [h0,zero_div];exact tanh_zero_d
  have hd := (((hh.comp 0 (ht.div_const W.a)).const_mul W.δ).mul hχ.cos).const_add 1
  have hn := W.lapse_pos (t 0) (χ 0)
  refine ((((hasDerivAt_const 0 (6:ℝ)).div hd hn.ne').const_sub 12).div_const
    (W.a^2)).congr_deriv ?_
  simp [Function.comp_apply,h0]
  field_simp

/-- Every local Killing flow preserves scalar curvature. The timelike
inequality implies u ≠ 0, including when the spatial velocity is zero. -/
theorem no_timelike_scalar_flow {t χ : ℝ → ℝ} {u v w : ℝ} (off : cos (χ 0) ≠ 0)
    (h0 : t 0 = 0) (ht : HasDerivAt t u 0) (hχ : HasDerivAt χ v 0)
    (timelike : -u^2 + (W.a*v)^2 + w^2 < 0) :
    ¬ (fun y => W.curvature (t y) (χ y)) =ᶠ[𝓝 0] (fun _ => W.curvature 0 (χ 0)) := by
  intro eqn
  have hu : u ≠ 0 := fun e => by rw [e] at timelike; nlinarith [sq_nonneg (W.a*v),sq_nonneg w]
  have hf := ((W.obstruction h0 ht hχ).congr_of_eventuallyEq eqn.symm).unique
    (hasDerivAt_const _ _)
  exact (div_ne_zero (mul_ne_zero (mul_ne_zero (mul_ne_zero (by norm_num)
    W.positive.ne') off) hu) (pow_ne_zero 3 W.size.ne')) hf

end World
end Closed

end SymmetryOrder.Radial

end
