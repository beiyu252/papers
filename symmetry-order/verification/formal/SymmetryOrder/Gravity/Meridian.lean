import SymmetryOrder.Gravity.Partials

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Radial.Closed.World

/-!
# Three necessary components of the Killing equation for (29)

Fix angular coordinates in the regular chart. No rotational invariance
of the candidate vector field is required. Its angular components drop
out of the tt, tχ and χχ entries of the Lie derivative of this metric.
-/

open Real Chart

variable (W : World)
def gtt (t x : ℝ) := -(W.lapse t x)^2

lemma lapse_zero (x : ℝ) : W.lapse 0 x = 1 := by simp [lapse,b]

lemma initial_rate (x : ℝ) :
    HasDerivAt (fun t => W.lapse t x) (W.δ/W.a*cos x) 0 := by
  have h : HasDerivAt tanh 1 ((0:ℝ)/W.a) := by rw [zero_div]; exact tanh_zero_d
  apply ((((h.comp 0 ((hasDerivAt_id' (0:ℝ)).div_const W.a)).const_mul W.δ).mul_const
    (cos x)).const_add 1).congr_deriv
  ring

lemma gtt_at_zero (x : ℝ) :
    W.gtt 0 x = -1 ∧ deriv (fun t => W.gtt t x) 0 = -2*(W.δ/W.a*cos x) ∧
    deriv (W.gtt 0) x = 0 := by
  have h : W.gtt 0 = fun _ => -1 := funext (fun y => by simp [gtt,lapse_zero])
  refine ⟨by rw [h],?_,by rw [h,deriv_const]⟩
  unfold gtt
  refine ((W.initial_rate x).pow 2).neg.deriv.trans ?_
  simp [lapse_zero]

structure KillingEntries (F L : Component) : Prop where
  smooth : ∀ t x, x ∈ Ioo (0:ℝ) π → ContDiffAt ℝ 2 F (t,x)
  radial : ∀ t x, x ∈ Ioo (0:ℝ) π → DifferentiableAt ℝ L (t,x)
  tt : ∀ t x, x ∈ Ioo (0:ℝ) π →
    F (t,x)*deriv (fun s => W.gtt s x) t + L (t,x)*deriv (W.gtt t) x +
    2*W.gtt t x*time F t x = 0
  tx : ∀ t x, x ∈ Ioo (0:ℝ) π →
    W.a^2*time L t x + W.gtt t x*space F t x = 0
  xx : ∀ t x, x ∈ Ioo (0:ℝ) π → 2*W.a^2*space L t x = 0

namespace KillingEntries
variable {W} {F L : Component} (h : W.KillingEntries F L)
include h

lemma radial_const (t : ℝ) {x y : ℝ} (hx : x ∈ Ioo (0:ℝ) π) (hy : y ∈ Ioo (0:ℝ) π) :
    L (t,x) = L (t,y) := by
  refine Chart.constant (g := fun z => L (t,z)) ?_ hx hy
  intro z hz
  have e := (mul_eq_zero.mp (h.xx t z hz)).resolve_left
    (by have := W.size; positivity)
  exact (space_deriv (h.radial t z hz)).congr_deriv e

lemma separation (t : ℝ) {x y : ℝ} (hx : x ∈ Ioo (0:ℝ) π) (hy : y ∈ Ioo (0:ℝ) π) :
    (W.lapse t x)^2*space F t x = (W.lapse t y)^2*space F t y := by
  have he : (fun s => L (s,x)) = (fun s => L (s,y)) :=
    funext (fun s => h.radial_const s hx hy)
  have hd := time_deriv (h.radial t x hx)
  rw [he] at hd
  have hh := hd.unique (time_deriv (h.radial t y hy))
  have h1 := h.tx t x hx
  have h2 := h.tx t y hy
  rw [hh] at h1
  unfold gtt at h1 h2
  linarith

lemma initial_space {x y : ℝ} (hx : x ∈ Ioo (0:ℝ) π) (hy : y ∈ Ioo (0:ℝ) π) :
    space F 0 x = space F 0 y := by
  simpa [lapse_zero] using h.separation 0 hx hy

lemma initial_time {x : ℝ} (hx : x ∈ Ioo (0:ℝ) π) :
    time F 0 x = -(W.δ/W.a)*cos x*F (0,x) := by
  have ht := h.tt 0 x hx
  obtain ⟨h₁,h₂,h₃⟩ := W.gtt_at_zero x
  rw [h₁,h₂,h₃] at ht
  linarith

end KillingEntries

end Radial.Closed.World

end SymmetryOrder

end
