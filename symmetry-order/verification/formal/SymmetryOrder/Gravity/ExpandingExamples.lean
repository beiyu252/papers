import SymmetryOrder.Gravity.DynamicExamples
import SymmetryOrder.Gravity.LocalRecovery

noncomputable section

open Filter Set MeasureTheory Real
open scoped Topology ENNReal

namespace SymmetryOrder.Radial

open Frame Frame.Axis

/-!
# Checks on expanding slices

The first pair of examples evaluates the derived tensor and the measured
mass. The last example has zero intrinsic signals at all scales but a
strictly changing mass at each positive comoving radius. It lives on
a noncompact slice and its mass diverges at the spatial end.
-/

namespace Friedmann

theorem comparison {G L s : ℝ} (hg : 0 < G) (hl : 0 < L) (hs : 0 < s) :
    let d := metric (dust L)
    let r := metric (light L)
    let x := π/2
    let y := π/6
    let a := dust L x
    let b := light L y
    let p := rhoR G L b/3
    let m := fun (g : Separated) t => LocalRecovery.measured g G t x s x
    d.einstein x x x = diagonalField (8*π*G*rhoD G L a) 0 0 ∧
    r.einstein y x x = diagonalField (8*π*G*rhoR G L b) (8*π*G*p) (8*π*G*p) ∧
    a = b ∧ S a = S b ∧ O a = O b ∧
    matter b (rhoR G L b) = 2*matter a (rhoD G L a) ∧
    0 < m d x ∧ m r y = 2*m d x := by
  obtain ⟨hab,ha,_,_,hS,hO,he,_,hm,hp⟩ := same_radius hg hl
  have hb : 0 < light L (π/6) := hab ▸ ha
  have hχ : 0 < sin (π/2) := by simp
  have vd : deriv (dust L) = dustV L := by
    funext x
    exact (((((hasDerivAt_cos x).const_sub 1).const_mul L).div_const 2).congr_deriv
      (by simp [dustV] : L * - -sin x / 2 = dustV L x)).deriv
  have vr : deriv (light L) = lightV L := funext fun x => ((hasDerivAt_sin x).const_mul L).deriv
  have hd := dust_solution hg (π/2) ha
  have hr := radiation_solution hg (π/6) hb
  have dd := regular ha hd.1.differentiableAt
    (by rw [vd]; exact hd.2.1.differentiableAt) hχ hχ.ne'
  have dr := regular hb hr.1.differentiableAt
    (by rw [vr]; exact hr.2.1.differentiableAt) hχ hχ.ne'
  refine ⟨dust_field hg ha hχ hχ.ne',radiation_field hg hb hχ hχ.ne',hab,hS,hO,he,?_⟩
  dsimp only
  rw [LocalRecovery.sphere dd hs,LocalRecovery.sphere dr hs,spherical_mass ha,
    spherical_mass hb,vd,vr]
  exact ⟨hp,hm⟩

end Friedmann

namespace FlatRadiation

def g : Separated := ⟨id,id,id,id⟩

variable {G t u x θ : ℝ}

theorem regular (ht : 0 < t) (hx : 0 < x) (hs : sin θ ≠ 0) :
    g.Regular t x θ := by
  constructor <;> simp [g,ht,hx,hs]

theorem field (ht : 0 < t) (hx : 0 < x) (hs : sin θ ≠ 0) :
    g.einstein t x θ = diagonalField (3/t^4) (1/t^4) (1/t^4) := by
  funext i j
  rw [Separated.einstein_eq (regular ht hx hs),Evolving.einstein]
  cases i <;> cases j <;>
    simp [diagonalField,Evolving.slice,Jet.kt,Jet.kr,g,Separated.jet,
      Separated.R,Separated.expansion,Separated.accel] <;> field_simp <;> ring

theorem empty (ht : 0 < t) (hx : 0 < x) (θ s : ℝ) :
    let J := (g.jet t x θ).slice
    Spatial.symmetric s (JetPlanes J) = 0 ∧ Spatial.ordered s (JetPlanes J) = 0 := by
  let J := (g.jet t x θ).slice
  have he : J.kt = 0 ∧ J.kr = 0 := by
    simp [J,Jet.kt,Jet.kr,Evolving.slice,Separated.jet,g,Separated.R]
    field_simp
    ring
  dsimp only
  rw [(angular_pair _ s).1,(angular_pair _ s).2,he.1,he.2]
  simp [phi]

def reading (t s : ℝ) (X : ℝ → Spatial.M → ℝ) :=
  ∫⁻ x in Ioi (0:ℝ), ENNReal.ofReal
    (4*π*t^3*x^2*(X s (JetPlanes (g.jet t x (π/2)).slice)/s^3))

theorem zero (ht : 0 < t) (s : ℝ) :
    reading t s Spatial.symmetric = 0 ∧ reading t s Spatial.ordered = 0 := by
  constructor <;> unfold reading <;> rw [← lintegral_zero_fun (μ := volume.restrict (Ioi (0:ℝ)))]
    <;> apply lintegral_congr_ae
  · filter_upwards [ae_restrict_mem measurableSet_Ioi] with x hx
    simp [(empty ht hx (π/2) s).1]
  · filter_upwards [ae_restrict_mem measurableSet_Ioi] with x hx
    simp [(empty ht hx (π/2) s).2]

theorem sphere_mass (ht : 0 < t) (G x : ℝ) :
    g.mass G t x = x^3/(2*G*t) := by
  by_cases hg : G = 0
  · simp [hg,Separated.mass]
  simp [g,Separated.mass,Separated.R,Separated.U,Separated.Q,ht.ne']
  field_simp

theorem counterexample (hg : 0 < G) (ht : 0 < t) (hu : t < u) (hx : 0 < x) :
    (∀ θ, sin θ ≠ 0 → g.einstein t x θ = diagonalField (3/t^4) (1/t^4) (1/t^4)) ∧
    logIntegral (reading t · Spatial.symmetric) = 0 ∧
    logIntegral (reading t · Spatial.ordered) = 0 ∧
    (∀ s, reading t s Spatial.symmetric + reading t s Spatial.ordered =
      reading u s Spatial.symmetric + reading u s Spatial.ordered) ∧
    0 < g.mass G u x ∧ g.mass G u x < g.mass G t x ∧
    Tendsto (g.mass G t) atTop atTop := by
  have hu' := ht.trans hu
  refine ⟨fun _ h => field ht hx h,?_,?_,fun s => ?_,?_,?_,?_⟩
  · simp [logIntegral,show ∀ s, reading t s Spatial.symmetric = 0 from fun s => (zero ht s).1]
  · simp [logIntegral,show ∀ s, reading t s Spatial.ordered = 0 from fun s => (zero ht s).2]
  · simp [(zero ht s).1,(zero ht s).2,(zero hu' s).1,(zero hu' s).2]
  · rw [sphere_mass hu']; positivity
  · rw [sphere_mass ht,sphere_mass hu']
    exact div_lt_div_of_pos_left (by positivity) (by positivity)
      (mul_lt_mul_of_pos_left hu (by positivity))
  · rw [show g.mass G t = fun x => x^3/(2*G*t) from funext (sphere_mass ht G)]
    exact (tendsto_pow_atTop (by decide : 3 ≠ 0)).atTop_div_const (by positivity)

end FlatRadiation

end SymmetryOrder.Radial

end
