import SymmetryOrder.Gravity.DynamicExamples
import SymmetryOrder.Gravity.LocalRecovery

noncomputable section

open Real Set

namespace SymmetryOrder.Radial.ProperRound

open Frame Frame.Axis

/-!
# A closed round universe in proper time

The proper-time lapse is one. Radius, speed, density and pressure below
are obtained from the metric. No equation of state is used here.
-/

def metric (a : ℝ → ℝ) : Separated := ⟨fun _ => 1,a,a,sin⟩
def density (G a v : ℝ) := 3*(1+v^2)/(8*π*G*a^2)
def pressure (G a v w : ℝ) := -(1+v^2+2*a*w)/(8*π*G*a^2)
def peak (G a v : ℝ) := a*(1+v^2)/(2*G)

variable {a : ℝ → ℝ} {t χ θ G : ℝ}

theorem regular (ha : 0 < a t) (h₁ : DifferentiableAt ℝ a t)
    (h₂ : DifferentiableAt ℝ (deriv a) t) (hχ : 0 < sin χ) (hs : sin θ ≠ 0) :
    (metric a).Regular t χ θ :=
  ⟨one_pos,ha,ha,hχ,hs,differentiableAt_const _,h₁,h₁,(hasDerivAt_sin χ).differentiableAt,
    h₂,h₂,by simpa only [metric,Real.deriv_sin] using (hasDerivAt_cos χ).differentiableAt⟩

theorem field (hg : 0 < G) (ha : 0 < a t) (h₁ : DifferentiableAt ℝ a t)
    (h₂ : DifferentiableAt ℝ (deriv a) t) (hχ : 0 < sin χ) (hs : sin θ ≠ 0) :
    let ρ := density G (a t) (deriv a t)
    let p := pressure G (a t) (deriv a t) (deriv (deriv a) t)
    (metric a).einstein t χ θ = diagonalField (8*π*G*ρ) (8*π*G*p) (8*π*G*p) := by
  have hr := regular ha h₁ h₂ hχ hs
  have hk : ((metric a).jet t χ θ).slice.kt = 1/(a t)^2 :=
    (Friedmann.sectional ha hχ θ).1
  have hk' : ((metric a).jet t χ θ).slice.kr = 1/(a t)^2 :=
    (Friedmann.sectional ha hχ θ).2
  funext i j
  rw [Separated.einstein_eq hr,Evolving.einstein]
  cases i <;> cases j <;>
    simp [diagonalField,hk,hk'] <;>
    simp [Separated.jet,Separated.expansion,Separated.accel,metric,density,pressure] <;>
    field_simp <;> ring

theorem profile (ha : 0 < a t) (G χ : ℝ) :
    (metric a).mass G t χ = peak G (a t) (deriv a t) * sin χ ^ 3 := by
  simp only [Separated.mass,Separated.R,Separated.Q,Separated.U,metric,Real.deriv_sin,
    div_one,mul_div_cancel_left₀ _ ha.ne',Real.cos_sq',peak]
  ring

theorem equator (ha : 0 < a t) (G : ℝ) :
    (metric a).mass G t (π/2) = peak G (a t) (deriv a t) := by
  rw [profile ha,Real.sin_pi_div_two,one_pow,mul_one]

theorem max_sphere (hg : 0 < G) (ha : 0 < a t) :
    IsGreatest ((metric a).mass G t '' Icc 0 π) (peak G (a t) (deriv a t)) := by
  refine ⟨⟨π/2,⟨by positivity,by linarith [pi_pos]⟩,equator ha G⟩,?_⟩
  rintro _ ⟨x,hx,rfl⟩
  rw [profile ha]
  apply mul_le_of_le_one_right (by unfold peak; positivity)
  exact pow_le_one₀ (Real.sin_nonneg_of_nonneg_of_le_pi hx.1
    hx.2) (Real.sin_le_one x)

theorem constraint (hg : 0 < G) (ha : 0 < a t) (χ : ℝ) :
    (metric a).mass G t χ = 4*π/3 * (a t * sin χ)^3 * density G (a t) (deriv a t) := by
  rw [profile ha]
  unfold density peak
  field_simp
  ring

theorem work (hg : 0 < G) (ha : 0 < a t) (h₁ : DifferentiableAt ℝ a t)
    (h₂ : DifferentiableAt ℝ (deriv a) t) (hχ : 0 < sin χ) :
    let p := pressure G (a t) (deriv a t) (deriv (deriv a) t)
    HasDerivAt (fun u => (metric a).mass G u χ)
      (-p * (4*π*(a t*sin χ)^2 * (deriv a t*sin χ))) t := by
  have hs : sin (π/2) ≠ 0 := by simp
  have hr := regular ha h₁ h₂ hχ hs
  have hf := field hg ha h₁ h₂ hχ hs
  refine (Separated.work hr hg (p := pressure G (a t) (deriv a t) (deriv (deriv a) t))
    (by rw [hf]; rfl) (by rw [hf]; rfl)).congr_deriv ?_
  simp [Separated.R,Separated.U,metric]

end SymmetryOrder.Radial.ProperRound
