import SymmetryOrder.Gravity.Realization
import SymmetryOrder.Gravity.Frame

noncomputable section

open Filter Set MeasureTheory Real
open scoped Topology ENNReal NNReal

namespace SymmetryOrder.Radial

/-! # Radial field equation, clock, geodesics, transport and tides -/

namespace Frame

open Axis

/-- The radial entries in Jet.direction are actual derivatives. -/
theorem log_rates {N n r q : ℝ → ℝ} {ξ n' q' : ℝ}
    (hN : HasDerivAt N (n ξ) ξ) (hn : HasDerivAt n n' ξ)
    (hr : HasDerivAt r (q ξ) ξ) (hq : HasDerivAt q q' ξ)
    (h0 : 0 < N ξ) (h1 : 0 < r ξ) (b : ℝ) :
    HasDerivAt (fun y => n y/N y) (n' / N ξ - (n ξ/N ξ)^2) ξ ∧
    HasDerivAt (fun y => q y/r y) (q' / r ξ - (q ξ/r ξ)^2) ξ ∧
    HasDerivAt (fun y => b/r y) (-(q ξ/r ξ)*(b/r ξ)) ξ := by
  refine ⟨(hn.div hN h0.ne').congr_deriv ?_, (hq.div hr h1.ne').congr_deriv ?_,
    ((hasDerivAt_const ξ b).div hr h1.ne').congr_deriv ?_⟩ <;> field_simp
  ring

theorem angular_rate {θ r : ℝ} (hr : 0 < r) (hs : sin θ ≠ 0) :
    HasDerivAt (fun t => cos t/sin t/r)
      (r*(-1/r^2 - (cos θ/sin θ/r)^2)) θ := by
  apply (((Real.hasDerivAt_cos θ).div (Real.hasDerivAt_sin θ) hs).div_const r).congr_deriv
  field_simp

theorem curvature_rate {r h : ℝ → ℝ} {x k : ℝ}
    (hr : HasDerivAt r (r x*h x) x) (hh : HasDerivAt h (-k-h x^2) x) (hp : 0 < r x) :
    HasDerivAt (fun y => 1/(r y)^2 - h y^2)
      (-2*h x*((1/r x^2 - h x^2)-k)) x := by
  apply (((hasDerivAt_const x (1:ℝ)).div (hr.pow 2) (pow_pos hp _).ne').sub
    (hh.pow 2)).congr_deriv
  simp only [Pi.pow_apply,Nat.cast_ofNat,Nat.reduceSub]
  field_simp
  ring

namespace Jet

variable (J : Jet)

/-- Differentiate the vanishing radial Einstein component. No independent
equation of state for the tangential pressure has been inserted. -/
theorem transverse {a h t : ℝ → ℝ} {ξ : ℝ}
    (ha : HasDerivAt a (J.nxx-J.a^2) ξ) (hh : HasDerivAt h (-J.kr-J.h^2) ξ)
    (ht : HasDerivAt t (-2*J.h*(J.kt-J.kr)) ξ)
    (a0 : a ξ = J.a) (h0 : h ξ = J.h) (t0 : t ξ = J.kt)
    (zero : ∀ᶠ y in 𝓝 ξ, 2*a y*h y - t y = 0) :
    J.ein ray ray = 0 ∧ 2*J.h*J.ein azi azi = J.a * J.ein time time := by
  have hpr := zero.self_of_nhds
  rw [a0,h0,t0] at hpr
  have hz := ((((ha.const_mul 2).mul hh).sub ht).congr_of_eventuallyEq
    (show (fun _ => (0:ℝ)) =ᶠ[𝓝 ξ] _ from EventuallyEq.symm zero)).unique
      (hasDerivAt_const ξ (0:ℝ))
  simp only [h0,a0] at hz
  simp only [einstein]
  refine ⟨hpr,?_⟩
  linear_combination hz + (J.a+2*J.h)*hpr

def acceleration (γ v : ℝ) :=
  γ^2 * (J.gamma time time ray + v*J.gamma time azi ray +
    v*J.gamma azi time ray + v^2*J.gamma azi azi ray)

def coupling (γ v : ℝ) :=
  γ^2 * (v*sign time * (J.gamma time ray time+v*J.gamma azi ray time) +
    sign azi*(J.gamma time ray azi+v*J.gamma azi ray azi))

theorem geodesic (γ v : ℝ) : J.acceleration γ v = γ^2*(J.a-v^2*J.h) := by
  simp [acceleration,gamma,sub_eq_add_neg]

theorem transport {γ v r q : ℝ} (hg : 0 < γ) (hv : v ≠ 0) (hr : 0 < r) (hh : J.h = q/r) :
    J.coupling γ v / (γ*v/r) = γ*(q-r*J.a) := by
  simp [coupling,gamma,sign,hh]
  field_simp
  ring

theorem spin_readout {γ v r q : ℝ} (hg : 0 < γ) (hv : v ≠ 0) (hr : 0 < r)
    (hh : J.h = q/r) (free : J.acceleration γ v = 0)
    (norm : γ^2*(1-v^2) = 1) :
    (J.coupling γ v / (γ*v/r))^2 = q^2*(1-v^2) := by
  rw [J.transport hg hv hr hh]
  rw [J.geodesic,hh] at free
  have ha := (mul_eq_zero.mp free).resolve_left (pow_pos hg _).ne'
  rw [sub_eq_zero.mp ha,show q-r*(v^2*(q/r)) = q*(1-v^2) by field_simp]
  linear_combination q^2*(1-v^2)*norm

end Jet

/-- Polarization with opposite speeds cancels mixed curvature terms. -/
def tide (b m k γ v : ℝ) := γ^2*(b + v*m + v^2*k)
def infer (b plus minus γ v : ℝ) := ((plus+minus)/(2*γ^2)-b)/v^2

theorem two_boosts (b m k : ℝ) {γ v : ℝ} (hg : γ ≠ 0) (hv : v ≠ 0) :
    infer b (tide b m k γ v) (tide b m k γ (-v)) γ v = k := by
  unfold infer tide
  field_simp
  ring

end Frame

namespace Cluster

open Frame Frame.Axis

variable {G : ℝ} (C : Cluster G)

theorem pressureless {J : Jet} {x : ℝ} (hx : 0 < x)
    (hh : J.h = C.q x / radius x) (hk : J.kt = C.curvature x)
    (hpr : J.ein ray ray = 0) :
    J.a / C.q x = C.u x/(radius x*(1-2*C.u x)) ∧
    J.a / J.h = C.speedSq x := by
  have hq := C.q_pos hx
  have hr := radius_pos hx
  rw [J.einstein] at hpr
  change 2*J.a*J.h-J.kt = 0 at hpr
  rw [hh,hk,← (C.curvature_split hx).1,C.q_sq hx] at hpr
  have he : J.a*C.q x*radius x = C.u x := by
    field_simp at hpr
    linarith
  rw [hh,speedSq,← C.q_sq hx]
  constructor <;> field_simp <;> linarith

/-- Physical transport readout and the large-scale information readout
use the same mass. This step does not take Eq. (23) as a hypothesis. -/
theorem gyro_mass {J : Jet} {x γ v : ℝ} (hx : 0 < x) (hg : 0 < γ) (hv : v ≠ 0)
    (hh : J.h = C.q x / radius x) (hk : J.kt = C.curvature x)
    (hpr : J.ein ray ray = 0) (free : J.acceleration γ v = 0)
    (norm : γ^2*(1-v^2) = 1) :
    radius x / (3*G) * (1-(J.coupling γ v/(γ*v/radius x))^2) = C.m x := by
  have hr := radius_pos hx
  have hp : 0 < J.h := hh ▸ div_pos (C.q_pos hx) hr
  have he : v^2 = C.speedSq x := by
    rw [← (C.pressureless hx hh hk hpr).2,eq_div_iff hp.ne',eq_comm]
    rw [J.geodesic] at free
    exact sub_eq_zero.mp ((mul_eq_zero.mp free).resolve_left (pow_pos hg _).ne')
  rw [J.spin_readout hg hv hr hh free norm,he]
  exact C.spin_is_mass hx

theorem tidal_mass {x γ v : ℝ} (hx : 0 < x) (b m : ℝ) (hg : γ ≠ 0) (hv : v ≠ 0) :
    radius x^3 * infer b (tide b m (C.curvature x) γ v)
      (tide b m (C.curvature x) γ (-v)) γ v / (2*G) = C.m x := by
  have := C.grav
  rw [two_boosts _ _ _ hg hv,radius_cube hx.le,curvature]
  field_simp

end Cluster

/-- The center fixes the remaining time-dependent factor, by the MVT. -/
theorem center_clock {T : Type*} (l : T → ℝ → ℝ) (rate : ℝ → ℝ)
    (center : ∀ t, l t 0 = 0) (reg : ∀ t, ContinuousOn (l t) (Ici 0))
    (eqn : ∀ t r, 0 < r → HasDerivAt (l t) (rate r) r)
    (t t' : T) {x : ℝ} (hx : 0 ≤ x) : l t x = l t' x := by
  rcases hx.eq_or_lt with h|h
  · rw [← h,center,center]
  have hc := ((reg t).sub (reg t')).mono (Icc_subset_Ici_self (b := x))
  obtain ⟨y,_,hy⟩ := exists_hasDerivAt_eq_slope _ (fun _ => (0:ℝ)) h hc
    (fun z hz => ((eqn t z hz.1).sub (eqn t' z hz.1)).congr_deriv (sub_self _))
  simp [center] at hy
  field_simp at hy
  linarith

end SymmetryOrder.Radial

end
