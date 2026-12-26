import SymmetryOrder.Gravity.GrowingCircle
import SymmetryOrder.Gravity.Friedmann
import SymmetryOrder.Gravity.SphericalWork

noncomputable section

open Real
open scoped ENNReal

namespace SymmetryOrder.Radial

open Frame Frame.Axis

/-!
# Two compact models from their metric coefficients

All tensor entries below are covariant in the orthonormal frame.
Changing to mixed components changes the sign of the time diagonal.
The domains used here exclude polar coordinate singularities.
-/

def diagonalField (d p q : ℝ) : Axis → Axis → ℝ
  | time, time => d
  | ray, ray => p
  | pol, pol | azi, azi => q
  | _, _ => 0

namespace GrowingCircle

variable {b t G θ : ℝ}

def metric (b : ℝ) : Separated := ⟨fun _ => 1,id,fun _ => b,fun _ => 1⟩

theorem regular (hb : 0 < b) (ht : 0 < t) (z : ℝ) (hs : sin θ ≠ 0) :
    (metric b).Regular t z θ := by
  constructor <;> simp [metric,hb,ht,hs]

theorem field (hb : 0 < b) (ht : 0 < t) (z : ℝ) (hs : sin θ ≠ 0) :
    (metric b).einstein t z θ = diagonalField (1/b^2) (-(1/b^2)) 0 ∧
    ((metric b).jet t z θ).slice = Cylinder.jet b (cos θ/sin θ/b) := by
  constructor
  · funext i j
    rw [Separated.einstein_eq (regular hb ht z hs),Evolving.einstein]
    cases i <;> cases j <;>
      simp [metric,Separated.jet,Separated.R,Separated.expansion,Separated.accel,
        Evolving.slice,Jet.kt,Jet.kr,diagonalField]
  · simp [metric,Separated.jet,Separated.R,Evolving.slice,Cylinder.jet]

theorem actual (hb : 0 < b) (ht : 0 < t) (hg : 0 < G) (z : ℝ) (hs : sin θ ≠ 0) (s : ℝ) :
    let ρ := 1/(8*π*G*b^2)
    let J := ((metric b).jet t z θ).slice
    (metric b).einstein t z θ = diagonalField (8*π*G*ρ) (8*π*G*(-ρ)) 0 ∧
    Spatial.symmetric s (JetPlanes J) = phi (s^2 * A b) ∧
    Spatial.ordered s (JetPlanes J) = phi (s^2 * B b) ∧
    (metric b).mass G t z = b/(2*G) := by
  obtain ⟨hd,hj⟩ := field hb ht z hs
  obtain ⟨_,_,hm,_⟩ := Cylinder.matter hb hg
  dsimp only
  rw [hd,hj,mul_neg,hm]
  refine ⟨rfl,?_,?_,?_⟩
  · rw [(angular_pair _ _).1,(Cylinder.intensities hb _).1,abs_of_nonneg (by positivity)]
    rfl
  · rw [(angular_pair _ _).2,(Cylinder.intensities hb _).2]
    rfl
  · simp [metric,Separated.mass,Separated.R,Separated.U,Separated.Q]

end GrowingCircle

namespace Friedmann

variable {a : ℝ → ℝ} {t χ θ L G : ℝ}

def metric (a : ℝ → ℝ) : Separated := ⟨a,a,a,sin⟩

theorem regular (ha : 0 < a t) (h₁ : DifferentiableAt ℝ a t)
    (h₂ : DifferentiableAt ℝ (deriv a) t) (hχ : 0 < sin χ) (hs : sin θ ≠ 0) :
    (metric a).Regular t χ θ := by
  exact ⟨ha,ha,ha,hχ,hs,h₁,h₁,h₁,(hasDerivAt_sin χ).differentiableAt,h₂,h₂,
    by simpa only [metric,Real.deriv_sin] using (hasDerivAt_cos χ).differentiableAt⟩

theorem sectional (ha : 0 < a t) (hχ : 0 < sin χ) (θ : ℝ) :
    let J := ((metric a).jet t χ θ).slice
    J.kt = 1/(a t)^2 ∧ J.kr = 1/(a t)^2 := by
  dsimp only [Jet.kt,Jet.kr,Evolving.slice,Separated.jet,Separated.R,metric]
  rw [Real.deriv_sin,Real.deriv_cos,div_pow (cos χ),Real.cos_sq']
  constructor <;> field_simp
  ring

theorem readings (ha : 0 < a t) (hχ : 0 < sin χ) (θ s : ℝ) :
    let J := ((metric a).jet t χ θ).slice
    ENNReal.ofReal (vol (a t)*(Spatial.symmetric s (JetPlanes J)/s^3)) = S (a t) s ∧
    ENNReal.ofReal (vol (a t)*(Spatial.ordered s (JetPlanes J)/s^3)) = O (a t) s := by
  obtain ⟨hk,hr⟩ := sectional ha hχ θ
  dsimp only
  rw [(angular_pair _ _).1,(angular_pair _ _).2,hk,hr,
    show (1/a t^2+2*(1/a t^2))/3 = 1/a t^2 by ring,abs_of_nonneg (by positivity)]
  simp [S,O]

theorem field (ha : 0 < a t) (h₁ : DifferentiableAt ℝ a t)
    (h₂ : DifferentiableAt ℝ (deriv a) t) (hχ : 0 < sin χ) (hs : sin θ ≠ 0) :
    let A := a t
    let v := deriv a t
    let w := deriv (deriv a) t
    let p := (v^2-2*A*w-A^2)/A^4
    (metric a).einstein t χ θ = diagonalField (3*(v^2+A^2)/A^4) p p := by
  have hr := regular ha h₁ h₂ hχ hs
  obtain ⟨hk,hk'⟩ := sectional ha hχ θ
  funext i j
  rw [Separated.einstein_eq hr,Evolving.einstein]
  cases i <;> cases j <;>
    simp [diagonalField,hk,hk'] <;>
    simp [Separated.jet,Separated.expansion,Separated.accel,metric] <;>
    field_simp <;> ring

theorem spherical_mass (ha : 0 < a t) (G χ : ℝ) :
    (metric a).mass G t χ = mass G (a t) (deriv a t) χ := by
  simp only [metric,Separated.mass,Separated.R,Separated.U,Separated.Q,Real.deriv_sin,mass]
  congr 1
  field_simp
  ring

theorem from_metric (ha : 0 < a t) (h₁ : DifferentiableAt ℝ a t)
    (h₂ : DifferentiableAt ℝ (deriv a) t) (hχ : 0 < sin χ) (hs : sin θ ≠ 0) (G ρ p : ℝ) :
    (metric a).einstein t χ θ = diagonalField (8*π*G*ρ) (8*π*G*p) (8*π*G*p) ↔
      equations G (a t) (deriv a t) (deriv (deriv a) t) ρ p := by
  rw [field ha h₁ h₂ hχ hs]
  constructor
  · intro he
    exact ⟨(div_eq_iff (pow_ne_zero 4 ha.ne')).mp (congrFun (congrFun he time) time),
      (div_eq_iff (pow_ne_zero 4 ha.ne')).mp (congrFun (congrFun he ray) ray)⟩
  · rintro ⟨hd,hp⟩
    rw [(div_eq_iff (pow_ne_zero 4 ha.ne')).mpr hd,
      (div_eq_iff (pow_ne_zero 4 ha.ne')).mpr hp]

theorem dust_field (hg : 0 < G) (h : 0 < dust L t) (hχ : 0 < sin χ) (hs : sin θ ≠ 0) :
    let ρ := rhoD G L (dust L t)
    (metric (dust L)).einstein t χ θ = diagonalField (8*π*G*ρ) 0 0 := by
  have e : deriv (dust L) = dustV L := by
    funext x
    exact (((((hasDerivAt_cos x).const_sub 1).const_mul L).div_const 2).congr_deriv
      (by simp [dustV] : L * - -sin x / 2 = dustV L x)).deriv
  obtain ⟨h₁,h₂,hf,_⟩ := dust_solution hg t h
  have h₂' : DifferentiableAt ℝ (deriv (dust L)) t := e.symm ▸ h₂.differentiableAt
  have hh := from_metric h h₁.differentiableAt h₂' hχ hs G (rhoD G L (dust L t)) 0
  rw [mul_zero,e,h₂.deriv] at hh
  exact hh.mpr hf

theorem radiation_field (hg : 0 < G) (h : 0 < light L t) (hχ : 0 < sin χ) (hs : sin θ ≠ 0) :
    let ρ := rhoR G L (light L t)
    (metric (light L)).einstein t χ θ =
      diagonalField (8*π*G*ρ) (8*π*G*(ρ/3)) (8*π*G*(ρ/3)) := by
  have e : deriv (light L) = lightV L := by
    funext x
    exact ((hasDerivAt_sin x).const_mul L).deriv
  obtain ⟨h₁,h₂,hf,_⟩ := radiation_solution hg t h
  have h₂' : DifferentiableAt ℝ (deriv (light L)) t := e.symm ▸ h₂.differentiableAt
  dsimp only
  rw [from_metric h h₁.differentiableAt h₂' hχ hs,e,h₂.deriv]
  exact hf

end Friedmann

end SymmetryOrder.Radial

end
