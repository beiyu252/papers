import Unified.SlabDynamics
import Mathlib.Analysis.Calculus.Deriv.Inv

/-! Spatially flat FLRW in conformal time. The physical input is the
reduced quadratic action, with any fixed positive normalization absorbed
into the real configuration variable. -/
noncomputable section
namespace Unified.FLRW
open Set Slab

variable {I : Type*} {l h t : ℝ}

def reciprocal (a : ℝ → ℝ) (t : ℝ) := ((a t)^2)⁻¹

def stiffness (a : ℝ → ℝ) (freqSq : I → ℝ) (V : I → ℝ → ℝ) (i : I) (t : ℝ) :=
  (a t)^2 * (freqSq i + V i t)

def lagrangian (a : ℝ → ℝ) (freqSq : I → ℝ) (V : I → ℝ → ℝ) (i : I) (t q v : ℝ) :=
  ((a t)^2*v^2 - stiffness a freqSq V i t*q^2)/2

variable {a : ℝ → ℝ} (freqSq : I → ℝ) {V : I → ℝ → ℝ}

theorem legendre (ha : 0 < a t) (V : I → ℝ → ℝ) (i : I) (q v : ℝ) :
    HasDerivAt (lagrangian a freqSq V i t q) ((a t)^2*v) v ∧
    HasDerivAt (fun x => lagrangian a freqSq V i t x v) (-stiffness a freqSq V i t*q) q ∧
    reciprocal a t * ((a t)^2*v) = v ∧
    (a t)^2*v*v - lagrangian a freqSq V i t q v =
      hamiltonian (reciprocal a) (stiffness a freqSq V i) t q ((a t)^2*v) := by
  refine ⟨?_,?_,?_,?_⟩
  · convert ((((hasDerivAt_id' v).pow 2).const_mul ((a t)^2)).sub_const
      (stiffness a freqSq V i t*q^2)).div_const 2 using 1
    ring
  · convert ((((hasDerivAt_id' q).pow 2).const_mul
      (stiffness a freqSq V i t)).const_sub ((a t)^2*v^2)).div_const 2 using 1
    ring
  · exact inv_mul_cancel_left₀ (pow_ne_zero 2 ha.ne') _
  · unfold lagrangian hamiltonian reciprocal
    field_simp
    ring

theorem friction (i : I) {z : ℝ → Plane}
    (sol : Mode (reciprocal a) (stiffness a freqSq V i) l h z)
    (ht : t ∈ Icc l h) {a' : ℝ} (der : HasDerivWithinAt a a' (Icc l h) t) (ha : 0 < a t) :
    let v := fun x => reciprocal a x * (z x).2
    HasDerivWithinAt (fun x => (z x).1) (v t) (Icc l h) t ∧
      HasDerivWithinAt v (-2*(a'/a t)*v t - (freqSq i + V i t)*(z t).1) (Icc l h) t := by
  obtain ⟨dq,dp⟩ := Slab.components sol ht
  refine ⟨dq,?_⟩
  convert (((der.pow 2).inv (pow_ne_zero 2 ha.ne')).mul dp) using 1
  simp only [reciprocal,stiffness,Pi.pow_apply,Pi.inv_apply]
  field_simp
  ring

theorem regular_coefficients (ca : ContinuousOn a (Icc l h))
    (ha : ∀ t ∈ Icc l h, 0 < a t) (cv : ∀ i, ContinuousOn (V i) (Icc l h)) :
    ContinuousOn (reciprocal a) (Icc l h) ∧
      ∀ i, ContinuousOn (stiffness a freqSq V i) (Icc l h) :=
  ⟨(ca.pow 2).inv₀ (fun t ht => pow_ne_zero 2 (ha t ht).ne'),
   fun i => (ca.pow 2).mul (continuousOn_const.add (cv i))⟩

theorem full_slab (ca : ContinuousOn a (Icc l h)) (ha : ∀ t ∈ Icc l h, 0 < a t)
    (cv : ∀ i, ContinuousOn (V i) (Icc l h)) (ht : t ∈ Icc l h) (x : Phase I) :
    ∃ z, Solution (reciprocal a) (stiffness a freqSq V) l h z ∧ z t = x ∧
      ∀ w, Solution (reciprocal a) (stiffness a freqSq V) l h w → w t = x → EqOn z w (Icc l h) := by
  obtain ⟨cr,ck⟩ := regular_coefficients freqSq ca ha cv
  exact cauchy_data cr ck ht x

end Unified.FLRW
