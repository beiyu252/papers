import SymmetryOrder.Gravity.LocalStation

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Radial.Frame

/-!
# Reading a gyroscope over a complete circular revolution

The record contains two *unwrapped* angles. It contains no angular
velocity of precession, curvature-to-mass formula, or matter variable.
We recover the angular velocity from the two transported spin components.
-/

open Real Axis

structure Turn where
  γ : ℝ
  v : ℝ
  elapsed : ℝ
  azimuth : ℝ → ℝ
  phase : ℝ → ℝ

namespace Turn
variable (d : Turn)

def vector (τ : ℝ) : Vec := fun i =>
  cos (d.phase τ) * radialUnit i - sin (d.phase τ) * Z d.γ d.v i

/-- The clock parameter is proper time. The field of connections along
the orbit is supplied by the metric. The orientation fixes v > 0. -/
structure Valid (K : ℝ → Jet) (r : ℝ) : Prop where
  future : 0 < d.γ
  forward : 0 < d.v
  slow : d.v^2 < 1/4
  norm : d.γ^2 * (1-d.v^2) = 1
  duration : 0 < d.elapsed
  origin : d.azimuth 0 = 0
  circuit : d.azimuth d.elapsed = 2*π
  rate : ∀ τ, HasDerivAt d.azimuth (d.γ*d.v/r) τ
  start : d.phase 0 = 0
  follows : ∀ τ, DifferentiableAt ℝ d.phase τ
  free : ∀ τ k, (K τ).connection d.γ d.v (U d.γ d.v) k = 0
  transport : ∀ τ k, HasDerivAt (fun s => d.vector s k)
    (-(K τ).connection d.γ d.v (d.vector τ) k) τ

def reading {G : ℝ} (P : Apparatus G) (r : ℝ) :=
  P.F r ((d.phase d.elapsed/(2*π))^2)

variable {J : Jet} {r : ℝ}
theorem acceleration (h : d.Valid (fun _ => J) r) : J.acceleration d.γ d.v = 0 := by
  have he := h.free 0 ray
  simp only [Jet.connection,sum4,Jet.gamma,U] at he
  rw [Jet.geodesic]
  linarith

lemma linear (J : Jet) (τ : ℝ) (k : Axis) :
    J.connection d.γ d.v (d.vector τ) k =
      cos (d.phase τ) * J.connection d.γ d.v radialUnit k -
      sin (d.phase τ) * J.connection d.γ d.v (Z d.γ d.v) k := by
  unfold Jet.connection sum4 vector
  ring

theorem phase_rate (h : d.Valid (fun _ => J) r) (hc : J.c = 0) (τ : ℝ) :
    HasDerivAt d.phase (J.coupling d.γ d.v) τ := by
  have rest := J.rest_frame hc h.future h.norm (d.acceleration h)
  have hd := (h.follows τ).hasDerivAt
  have eq (k : Axis) := ((hd.cos.mul_const (radialUnit k)).sub
    (hd.sin.mul_const (Z d.γ d.v k))).unique (h.transport τ k)
  have a := eq ray
  have c := eq azi
  simp only [d.linear,fun k => (rest k).1,fun k => (rest k).2,radialUnit,Z] at a c
  apply hd.congr_deriv
  have he : sin (d.phase τ) * (deriv d.phase τ - J.coupling d.γ d.v) = 0 := by linarith
  have hf : cos (d.phase τ) * (deriv d.phase τ - J.coupling d.γ d.v) = 0 := by
    apply mul_left_cancel₀ h.future.ne'
    linarith
  linear_combination sin (d.phase τ)*he + cos (d.phase τ)*hf -
    (deriv d.phase τ - J.coupling d.γ d.v)*sin_sq_add_cos_sq (d.phase τ)

lemma sweep {f : ℝ → ℝ} {k τ : ℝ} (hτ : 0 < τ) (hz : f 0 = 0)
    (h : ∀ t, HasDerivAt f k t) : f τ = k*τ := by
  have hc : Continuous f := continuous_iff_continuousAt.mpr fun t => (h t).continuousAt
  obtain ⟨_,_,he⟩ := exists_hasDerivAt_eq_slope f (fun _ => k) hτ hc.continuousOn
    (fun t _ => h t)
  rw [hz,sub_zero,sub_zero,eq_div_iff hτ.ne'] at he
  exact he.symm

theorem one_turn (h : d.Valid (fun _ => J) r) (hc : J.c = 0) :
    d.phase d.elapsed / (2*π) = J.coupling d.γ d.v / (d.γ*d.v/r) := by
  have hp := sweep h.duration h.start (d.phase_rate h hc)
  have ha := (sweep h.duration h.origin h.rate).symm.trans h.circuit
  rw [hp,← ha,mul_div_mul_right _ _ h.duration.ne']

theorem physical {K : ℝ → Jet} (h : d.Valid K r) (τ : ℝ) :
    lorentz (U d.γ d.v) (U d.γ d.v) = -1 ∧
    lorentz (d.vector τ) (U d.γ d.v) = 0 ∧
    lorentz (d.vector τ) (d.vector τ) = 1 ∧ d.vector 0 = radialUnit := by
  have hn := h.norm
  refine ⟨(Frame.orthonormal hn).1,?_,?_,?_⟩
  · simp [lorentz,sum4,sign,vector,radialUnit,Z,U]
    ring
  · simp [lorentz,sum4,sign,vector,radialUnit,Z]
    linear_combination sin (d.phase τ)^2*hn + Real.sin_sq_add_cos_sq (d.phase τ)
  · ext i
    simp [vector,h.start]

theorem exists_turn {γ v : ℝ} (hr : 0 < r) (hg : 0 < γ) (hv : 0 < v)
    (hs : v^2 < 1/4) (hn : γ^2*(1-v^2) = 1)
    (hf : ∀ k, J.connection γ v (U γ v) k = 0)
    (ht : ∀ τ k, HasDerivAt (fun s => J.spin γ v s k)
      (-J.connection γ v (J.spin γ v τ) k) τ) :
    ∃ d : Turn, d.Valid (fun _ => J) r ∧ d.γ = γ ∧ d.v = v := by
  let ω := γ*v/r
  have hw : 0 < ω := by unfold ω; positivity
  let t := 2*π/ω
  let d : Turn := ⟨γ,v,t,fun u => ω*u,fun u => J.coupling γ v*u⟩
  refine ⟨d,⟨hg,hv,hs,hn,div_pos (by positivity) hw,mul_zero _,
    mul_div_cancel₀ _ hw.ne',fun u => ?_,mul_zero _,?_,fun _ => hf,ht⟩,rfl,rfl⟩
  · simpa only [mul_one] using (hasDerivAt_id' u).const_mul ω
  · intro u
    exact ((hasDerivAt_id' u).const_mul (J.coupling γ v)).differentiableAt

theorem transfer {K L : ℝ → Jet} (h : d.Valid K r)
    (eq : ∀ τ, (K τ).connection = (L τ).connection) : d.Valid L r := by
  refine ⟨h.future,h.forward,h.slow,h.norm,h.duration,h.origin,h.circuit,h.rate,
    h.start,h.follows,?_,?_⟩
  · intro τ k
    rw [← eq τ]
    exact h.free _ _
  · intro τ k
    rw [← eq τ]
    exact h.transport _ _

end Turn

end Radial.Frame

end SymmetryOrder

end
