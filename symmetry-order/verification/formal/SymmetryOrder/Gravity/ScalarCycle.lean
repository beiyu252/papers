import SymmetryOrder.Gravity.ProperRound

noncomputable section

open Real

namespace SymmetryOrder.Radial.ScalarCycle

open ProperRound Frame

/-!
# A smooth autonomous closed model returning to the same size

The scalar field is the clock φ(t)=t. The kinetic coefficient and the
potential are functions of the field only. We check the matter equation
by differentiating them, not by invoking a conservation law.
-/

def a (t : ℝ) := 1 + (4*sin (2*t)-sin (3*t)-sin t)/128
def speed (t : ℝ) := (8*cos (2*t)-3*cos (3*t)-cos t)/128
def accel (t : ℝ) := (-16*sin (2*t)+9*sin (3*t)+sin t)/128

theorem d_a (t : ℝ) : HasDerivAt a (speed t) t := by
  have h₂ := ((hasDerivAt_id' t).const_mul 2).sin
  have h₃ := ((hasDerivAt_id' t).const_mul 3).sin
  apply (((((h₂.const_mul 4).sub h₃).sub (hasDerivAt_sin t)).div_const 128).const_add
    (1:ℝ)).congr_deriv
  simp [speed]
  ring

theorem d_speed (t : ℝ) : HasDerivAt speed (accel t) t := by
  have h₂ := ((hasDerivAt_id' t).const_mul 2).cos
  have h₃ := ((hasDerivAt_id' t).const_mul 3).cos
  apply ((((h₂.const_mul 8).sub (h₃.const_mul 3)).sub (hasDerivAt_cos t)).div_const
    128).congr_deriv
  simp [accel]
  ring

theorem deriv_a : deriv a = speed := funext fun t => (d_a t).deriv
theorem deriv_speed : deriv speed = accel := funext fun t => (d_speed t).deriv

theorem bounds (t : ℝ) :
    61/64 ≤ a t ∧ a t ≤ 67/64 ∧ -13/64 ≤ accel t ∧ accel t ≤ 13/64 := by
  unfold a accel
  refine ⟨?_,?_,?_,?_⟩ <;>
    linarith [Real.neg_one_le_sin t,Real.sin_le_one t,Real.neg_one_le_sin (2*t),
      Real.sin_le_one (2*t),Real.neg_one_le_sin (3*t),Real.sin_le_one (3*t)]

theorem pos (t : ℝ) : 0 < a t := lt_of_lt_of_le (by norm_num) (bounds t).1

def rho (G t : ℝ) := density G (a t) (speed t)
def press (G t : ℝ) := pressure G (a t) (speed t) (accel t)
def coeff (G z : ℝ) := rho G z + press G z
def pot (G z : ℝ) := (rho G z - press G z)/2

variable {G : ℝ}

theorem energy_conditions (hg : 0 < G) (t : ℝ) :
    0 < rho G t ∧ |press G t| < rho G t ∧ 0 < coeff G t ∧ 0 < pot G t := by
  obtain ⟨_,ha,h₁,h₂⟩ := bounds t
  have hp := pos t
  have hd : 0 < 8*π*G*a t^2 := by positivity
  have hlo : -rho G t < press G t := by
    unfold rho density press pressure
    rw [← neg_div,div_lt_div_iff_of_pos_right hd]
    nlinarith [mul_le_mul_of_nonneg_left h₂ hp.le,sq_nonneg (speed t)]
  have hhi : press G t < rho G t := by
    unfold rho density press pressure
    rw [div_lt_div_iff_of_pos_right hd]
    nlinarith [mul_le_mul_of_nonneg_left h₁ hp.le,sq_nonneg (speed t)]
  unfold coeff pot
  exact ⟨by linarith,abs_lt.mpr ⟨hlo,hhi⟩,by linarith,by linarith⟩

/-- Energy and isotropic pressure of L = -K(φ) |∇φ|²/2 - V(φ) at φ̇=1. -/
theorem stress (G t : ℝ) :
    coeff G t/2 + pot G t = rho G t ∧ coeff G t/2 - pot G t = press G t := by
  unfold coeff pot
  constructor <;> ring

theorem scalar_equation (hg : 0 < G) (t : ℝ) :
    DifferentiableAt ℝ (coeff G) t ∧ DifferentiableAt ℝ (pot G) t ∧
    coeff G t * (3*speed t/a t) + deriv (coeff G) t/2 + deriv (pot G) t = 0 := by
  have hp := pos t
  have hd : 8*π*G*a t^2 ≠ 0 := by positivity
  have hr := ((((d_speed t).pow 2).const_add (1:ℝ)).const_mul 3).div
    (((d_a t).pow 2).const_mul (8*π*G)) hd
  have hw : DifferentiableAt ℝ accel t := by unfold accel; fun_prop
  have hpr : DifferentiableAt ℝ (press G) t := by
    have ha := (d_a t).differentiableAt
    have hv := (d_speed t).differentiableAt
    unfold press pressure
    fun_prop (disch := exact hd)
  have hk : DifferentiableAt ℝ (coeff G) t := hr.differentiableAt.add hpr
  have hV : DifferentiableAt ℝ (pot G) t := (hr.differentiableAt.sub hpr).div_const 2
  refine ⟨hk,hV,?_⟩
  have h := ((hk.hasDerivAt.div_const 2).add hV.hasDerivAt)
  have he : (fun u => coeff G u/2) + pot G = rho G := funext fun u => (stress G u).1
  rw [he] at h
  rw [add_assoc,← h.deriv]
  unfold coeff rho press density pressure
  erw [hr.deriv]
  simp only [Pi.pow_apply]
  field_simp
  ring

def model := metric a

theorem regular (t : ℝ) {χ θ : ℝ} (hχ : 0 < sin χ) (hθ : sin θ ≠ 0) :
    model.Regular t χ θ :=
  ProperRound.regular (pos t) (d_a t).differentiableAt
    (by rw [deriv_a]; exact (d_speed t).differentiableAt) hχ hθ

theorem solution (hg : 0 < G) (t : ℝ) {χ θ : ℝ} (hχ : 0 < sin χ) (hθ : sin θ ≠ 0) :
    let d := coeff G t/2 + pot G t
    let p := coeff G t/2 - pot G t
    model.einstein t χ θ = diagonalField (8*π*G*d) (8*π*G*p) (8*π*G*p) ∧
    0 < d ∧ |p| < d ∧ 0 < coeff G t ∧ 0 < pot G t ∧
    coeff G t * (3*speed t/a t) + deriv (coeff G) t/2 + deriv (pot G) t = 0 := by
  have hf := field hg (pos t) (d_a t).differentiableAt
    (by rw [deriv_a]; exact (d_speed t).differentiableAt) hχ hθ
  obtain ⟨hd,hp,hk,hv⟩ := energy_conditions hg t
  dsimp only
  rw [(stress G t).1,(stress G t).2]
  rw [deriv_a,deriv_speed] at hf
  exact ⟨hf,hd,hp,hk,hv,(scalar_equation hg t).2.2⟩

end SymmetryOrder.Radial.ScalarCycle
