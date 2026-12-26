import SymmetryOrder.Gravity.Separated
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

noncomputable section

open Filter Set Real MeasureTheory
open scoped Topology

namespace SymmetryOrder.Radial.Frame.Separated

open Axis

/-!
# Motion of the enclosing sphere and the Misner–Sharp mass

Areal radius R, outward derivative Q and proper speed U are measured
on a comoving sphere. We differentiate its geometric mass directly,
then substitute the pressure and flux components of the field equations.
No transport or work law is an input. The final limit theorem is
conditional on a choice of radial end and specified convergences.
-/

variable (g : Separated)

def U (t x : ℝ) := deriv g.Y t * g.f x / g.N t
def Q (t x : ℝ) := g.Y t * deriv g.f x / g.X t
def mass (G t x : ℝ) := g.R t x / (2*G) * (1+g.U t x^2-g.Q t x^2)

variable {g} {G t x θ : ℝ} (h : g.Regular t x θ)

include h

theorem sphere_data :
    g.U t x = g.D t x θ (fun u y _ => g.R u y) time ∧
    g.Q t x = g.D t x θ (fun u y _ => g.R u y) ray ∧
    g.U t x = (g.jet t x θ).b * g.R t x ∧
    g.Q t x = (g.jet t x θ).h * g.R t x := by
  have hn := h.clock
  have hx := h.long
  have hy := h.angular
  have hf := h.profile
  refine ⟨?_,?_,?_,?_⟩
  · simp only [D,R,U,(h.dY.hasDerivAt.mul_const (g.f x)).deriv]
  · simp only [D,R,Q,(h.df.hasDerivAt.const_mul (g.Y t)).deriv]
  · simp only [U,jet,expansion,R]
    field_simp
  · simp only [Q,jet,R]
    field_simp

theorem sphere_mass (G : ℝ) :
    g.mass G t x = g.R t x^3 / (2*G) *
      ((g.jet t x θ).slice.kt + (g.jet t x θ).b^2) := by
  have hr : 0 < g.R t x := mul_pos h.angular h.profile
  obtain ⟨_,_,hu,hq⟩ := sphere_data h
  rw [mass,hu,hq]
  simp only [Evolving.slice,Jet.kt,jet]
  by_cases hg : G = 0
  · simp [hg]
  · field_simp
    ring

theorem radius_deriv :
    HasDerivAt (fun u => g.R u x) (g.N t * g.U t x) t := by
  refine (h.dY.hasDerivAt.mul_const (g.f x)).congr_deriv ?_
  rw [U,mul_div_cancel₀ _ h.clock.ne']

theorem speed_deriv :
    HasDerivAt (fun u => g.U u x) (g.N t * (g.jet t x θ).v * g.R t x) t := by
  have hn := h.clock
  have hy := h.angular
  refine ((h.dY₂.hasDerivAt.mul_const (g.f x)).div h.dN.hasDerivAt hn.ne').congr_deriv ?_
  simp only [jet,accel,R]
  field_simp

theorem radial_deriv :
    HasDerivAt (fun u => g.Q u x) (g.N t * ((g.jet t x θ).b - (g.jet t x θ).a) * g.Q t x) t := by
  have hn := h.clock
  have hx := h.long
  have hy := h.angular
  refine ((h.dY.hasDerivAt.mul_const (deriv g.f x)).div h.dX.hasDerivAt hx.ne').congr_deriv ?_
  simp only [jet,expansion,Q]
  field_simp

/-- Geometrical identity for the two covariant orthonormal components.
The sign of G₀₁ is fixed by the outward-pointing radial basis vector. -/
theorem mass_deriv (hg : 0 < G) :
    HasDerivAt (fun u => g.mass G u x)
      (g.N t * g.R t x^2 / (2*G) *
        (-g.U t x * g.einstein t x θ ray ray + g.Q t x * g.einstein t x θ time ray)) t := by
  have hr : 0 < g.R t x := mul_pos h.angular h.profile
  obtain ⟨_,_,hu,hq⟩ := sphere_data h
  refine (((radius_deriv h).div_const (2*G)).mul
    ((((speed_deriv h).pow 2).const_add (1:ℝ)).sub ((radial_deriv h).pow 2))).congr_deriv ?_
  rw [einstein_eq h,einstein_eq h,Evolving.einstein,Evolving.einstein,hu,hq]
  norm_num [hu,hq,Evolving.slice,Jet.kt,jet]
  field_simp
  ring

theorem transport (hg : 0 < G) {p j : ℝ}
    (hp : g.einstein t x θ ray ray = 8*π*G*p)
    (hj : g.einstein t x θ time ray = 8*π*G*j) :
    HasDerivAt (fun u => g.mass G u x)
      (4*π*g.R t x^2*g.N t*(-p*g.U t x + j*g.Q t x)) t := by
  refine (mass_deriv h hg).congr_deriv ?_
  rw [hp,hj]
  field_simp
  ring

theorem work (hg : 0 < G) {p : ℝ}
    (hp : g.einstein t x θ ray ray = 8*π*G*p)
    (hj : g.einstein t x θ time ray = 0) :
    HasDerivAt (fun u => g.mass G u x)
      (-p * (4*π*g.R t x^2 * (g.N t*g.U t x))) t := by
  refine (transport h hg hp (j := 0) (by rw [hj,mul_zero])).congr_deriv ?_
  ring

omit h

/-- A finite radial mass limit constrains the curvature at a growing end.
An end with vanishing tangential curvature must have zero angular expansion. -/
theorem tail_curvature (hg : 0 < G) (he : ∀ᶠ x in atTop, g.Regular t x θ)
    (hr : Tendsto (g.R t) atTop atTop)
    {M : ℝ} (hm : Tendsto (g.mass G t) atTop (𝓝 M)) :
    Tendsto (fun x => (g.jet t x θ).slice.kt) atTop (𝓝 (-(g.expansion g.Y t)^2)) ∧
    (Tendsto (fun x => (g.jet t x θ).slice.kt) atTop (𝓝 0) → g.expansion g.Y t = 0) := by
  have hh := ((hm.const_mul (2*G)).div_atTop
    ((tendsto_pow_atTop (by decide : 3 ≠ 0)).comp hr)).sub_const ((g.expansion g.Y t)^2)
  rw [zero_sub] at hh
  have hk : Tendsto (fun x => (g.jet t x θ).slice.kt) atTop (𝓝 (-(g.expansion g.Y t)^2)) := by
    apply hh.congr'
    filter_upwards [he] with x hx
    have hp : 0 < g.R t x := mul_pos hx.angular hx.profile
    simp only [Function.comp_apply,sphere_mass hx,show (g.jet t x θ).b = g.expansion g.Y t from rfl]
    field_simp
    ring
  refine ⟨hk,fun h0 => ?_⟩
  exact sq_eq_zero_iff.mp (neg_eq_zero.mp (tendsto_nhds_unique hk h0))

def rateOfMass (g : Separated) (p j : ℝ → ℝ → ℝ) (t x : ℝ) :=
  4*π*g.R t x^2*g.N t*(-p t x*g.U t x + j t x*g.Q t x)

variable {r s : ℝ} {p j : ℝ → ℝ → ℝ}

def integrated (g : Separated) (p j : ℝ → ℝ → ℝ) (r s x : ℝ) :=
  ∫ t in r..s, g.rateOfMass p j t x

def onSlab (g : Separated) (G : ℝ) (p j : ℝ → ℝ → ℝ) (r s θ x : ℝ) :=
  (∀ t ∈ uIcc r s, g.Regular t x θ ∧
    g.einstein t x θ ray ray = 8*π*G*p t x ∧
    g.einstein t x θ time ray = 8*π*G*j t x) ∧
  IntervalIntegrable (fun t => g.rateOfMass p j t x) volume r s

theorem change (hg : 0 < G) (he : g.onSlab G p j r s θ x) :
    g.integrated p j r s x = g.mass G s x - g.mass G r x := by
  apply intervalIntegral.integral_eq_sub_of_hasDerivAt _ he.2
  intro t ht
  obtain ⟨hr,hp,hj⟩ := he.1 t ht
  exact transport hr hg hp hj

/-- Given one finite initial mass limit, a finite final mass exists
with the indicated value precisely when the integrated boundary term
has the corresponding limit. No derivative is interchanged with a limit. -/
theorem end_iff (hg : 0 < G) (he : ∀ᶠ x in atTop, g.onSlab G p j r s θ x)
    {M : ℝ} (hM : Tendsto (g.mass G r) atTop (𝓝 M)) (E : ℝ) :
    Tendsto (g.mass G s) atTop (𝓝 E) ↔
      Tendsto (g.integrated p j r s) atTop (𝓝 (E-M)) := by
  constructor
  · intro hE
    apply (hE.sub hM).congr'
    filter_upwards [he] with x hx using (change hg hx).symm
  · intro hw
    have hh := hw.add hM
    rw [sub_add_cancel] at hh
    apply hh.congr'
    filter_upwards [he] with x hx
    rw [change hg hx,sub_add_cancel]

end SymmetryOrder.Radial.Frame.Separated

end
