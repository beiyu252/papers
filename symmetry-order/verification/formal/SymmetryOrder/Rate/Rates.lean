import SymmetryOrder.Rate.Components

noncomputable section

open Real

namespace SymmetryOrder.Rate.Shape

variable {P : Type} [Motion P]

/-!
# Directional rates from the actual metric, including spatial gradients
-/

variable {ε : P} {t x : ℝ} (ha : 0 < scale ε t) (hw : 0 < W ε t x)
include ha hw

theorem first :
    HasDerivAt (fun z => X ε z x) (α ε t x * X ε t x) t ∧
    HasDerivAt (fun z => R ε z x) (β ε t x * R ε t x) t := by
  constructor
  · apply ((derivatives ε t).1.div ((Wt ε t x).pow 2) (pow_pos hw _).ne').congr_deriv
    unfold α X D c
    norm_num
    field_simp
  · apply (Rt ε t x).congr_deriv
    unfold U β R D c
    field_simp

theorem acceleration :
    HasDerivAt (fun z => α ε z x) (u ε t x-α ε t x^2) t ∧
    HasDerivAt (fun z => β ε z x) (v ε t x-β ε t x^2) t := by
  obtain ⟨h₀,h₁,_,h₂⟩ := derivatives ε t
  have hD : HasDerivAt (D ε) (E ε t-D ε t^2) t := by
    apply (h₁.div h₀ ha.ne').congr_deriv
    unfold E D
    field_simp
  have hc : HasDerivAt (fun z => c ε z x) (g ε t x-c ε t x^2) t := by
    apply ((h₂.mul_const (sin x^2)).div (Wt ε t x) hw.ne').congr_deriv
    unfold g c
    field_simp
  constructor
  · apply (hD.sub (hc.const_mul 2)).congr_deriv
    unfold α u
    ring
  · apply (hD.add hc).congr_deriv
    unfold β v
    ring

theorem gradients :
    HasDerivAt (α ε t) (-2*s ε t x*X ε t x) x ∧
    HasDerivAt (β ε t) (s ε t x*X ε t x) x := by
  have hc : HasDerivAt (c ε t) (s ε t x*X ε t x) x := by
    apply ((((hasDerivAt_sin x).pow 2).const_mul (fp ε t)).div (Wx ε t x) hw.ne').congr_deriv
    norm_num
    rw [s,X]
    field_simp
    unfold W
    ring
  refine ⟨?_,hc.const_add _⟩
  exact (HasDerivAt.const_sub (D ε t) (hc.const_mul 2)).congr_deriv (by ring)

omit ha hw in
theorem area_rate : α ε t x + 2*β ε t x = 3*D ε t := by
  unfold α β
  ring

theorem mixed (hx : 0 < sin x) :
    HasDerivAt (fun z => Q ε z x/R ε z x)
      (s ε t x - α ε t x*(Q ε t x/R ε t x)) t ∧
    HasDerivAt (fun z => Q ε t z/R ε t z)
      ((-kr ε t x-(Q ε t x/R ε t x)^2)*X ε t x) x := by
  have hr := (regular ha hw hx).2
  constructor
  · have h := (((Wt ε t x).pow 2).mul
      ((((derivatives ε t).2.2.1.mul_const (sin x^2)).const_mul 3).const_add 1)).mul_const (cos x)
    apply (h.div (first ha hw).2 hr.ne').congr_deriv
    norm_num
    unfold α β c s R Q
    field_simp
    unfold W D
    ring
  · have he : HasDerivAt (R ε t) (Q ε t x * X ε t x) x := by
      apply (Rx ε t x).congr_deriv
      unfold Q X
      field_simp
    apply ((Qx ε t x).div he hr.ne').congr_deriv
    rw [← radial ha hw hx,(Qx ε t x).deriv]
    have hx' := (regular ha hw hx).1
    field_simp

end SymmetryOrder.Rate.Shape
