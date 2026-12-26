import SymmetryOrder.Gravity.Lapse
import SymmetryOrder.Gravity.Tonelli
import Mathlib.MeasureTheory.Function.JacobianOneDim

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Radial

/-!
# Arbitrary length and gravitational units in spherical models

The change of variables is made in nonnegative integrals before any
finiteness test. In x = r³ one must scale x by a³, not by a.
-/

open Real

variable {a G : ℝ} (ha : 0 < a) (hg : 0 < G)

include ha in
lemma radius_rescale {x : ℝ} (hx : 0 ≤ x) : radius (x/a^3) = radius x/a := by
  apply (show Odd 3 from by decide).pow_injective
  dsimp only
  rw [radius_cube (by positivity),div_pow,radius_cube hx]

include ha in
lemma positive_axis (f : ℝ → ℝ≥0∞) :
    (∫⁻ x in Ioi (0:ℝ), f x) =
      ∫⁻ y in Ioi (0:ℝ), ENNReal.ofReal a * f (a*y) := by
  let T : ℝ → ℝ := fun t => a*t
  have he : T '' Ioi 0 = Ioi 0 := by
    ext x
    constructor
    · rintro ⟨y,hy,rfl⟩
      exact mul_pos ha hy
    · intro hx
      exact ⟨x/a,div_pos hx ha,mul_div_cancel₀ _ ha.ne'⟩
  have h := lintegral_image_eq_lintegral_abs_deriv_mul (f := T) (f' := fun _ => a)
    (s := Ioi 0) measurableSet_Ioi
    (fun x _ => (((hasDerivAt_id' x).const_mul a).congr_deriv (mul_one a)).hasDerivWithinAt)
    (fun _ _ _ _ huv => mul_left_cancel₀ ha.ne' huv) f
  rwa [he,abs_of_pos ha] at h

include ha in
theorem log_scale {D E : ℝ → ℝ≥0∞} (h : ∀ s > 0, E (a*s) = D s) :
    logIntegral E = logIntegral D := by
  unfold logIntegral
  rw [positive_axis ha]
  apply lintegral_congr_ae
  filter_upwards [ae_restrict_mem measurableSet_Ioi] with s hs
  rw [h s hs,ENNReal.ofReal_mul ha.le,ENNReal.div_eq_inv_mul,ENNReal.mul_inv
    (Or.inl (ENNReal.ofReal_ne_zero_iff.mpr ha)) (Or.inl ENNReal.ofReal_ne_top),
    ← mul_assoc,← mul_assoc,ENNReal.mul_inv_cancel (ENNReal.ofReal_ne_zero_iff.mpr ha)
      ENNReal.ofReal_ne_top,one_mul,ENNReal.div_eq_inv_mul]

namespace Cluster

variable (C : Cluster 1)

def inUnits : Cluster G where
  grav := hg
  m x := a/G*C.m (x/a^3)
  p x := C.p (x/a^3)/(G*a^2)
  center := by simp [C.center]
  cm := continuousOn_const.mul
    (C.cm.comp (continuousOn_id.div_const (a^3)) (fun _ hx => div_nonneg hx (pow_nonneg ha.le 3)))
  cp := (C.cp.comp (continuousOn_id.div_const (a^3))
    (fun _ hx => div_pos hx (pow_pos ha 3))).div_const _
  deriv := by
    intro x hx
    have hd := (C.deriv _ (div_pos hx (pow_pos ha 3))).comp x
      ((hasDerivAt_id' x).div_const (a^3))
    exact (hd.const_mul (a/G)).congr_deriv (by field_simp)
  density := fun _ hx => div_nonneg (C.density _ (div_pos hx (pow_pos ha 3))) (mul_pos hg (pow_pos ha 2)).le
  weak := by
    intro x hx
    have hr := radius_pos hx
    have hh := C.weak _ (div_pos hx (pow_pos ha 3))
    rw [radius_rescale ha (show 0 < x from hx).le] at hh
    convert hh using 1
    field_simp

include ha hg

lemma compact_scale {x : ℝ} (hx : 0 ≤ x) :
    (C.inUnits ha hg).u x = C.u (x/a^3) := by
  unfold u
  rw [radius_rescale ha hx]
  change G * (a/G*C.m (x/a^3))/radius x = 1*C.m (x/a^3)/(radius x/a)
  rw [div_div_eq_mul_div,one_mul,← mul_assoc,mul_div_cancel₀ _ hg.ne',mul_comm a]

theorem regular_scale (h : ContinuousOn C.u (Ici 0)) :
    ContinuousOn (C.inUnits ha hg).u (Ici 0) :=
  (h.comp (continuousOn_id.div_const (a^3)) (fun _ hx => div_nonneg hx (pow_nonneg ha.le 3))).congr
    (fun _ hx => C.compact_scale ha hg hx)

theorem energy_scale :
    (C.inUnits ha hg).energy = ENNReal.ofReal (a/G) * C.energy := by
  rw [energy,energy,ENNReal.mul_iSup]
  refine le_antisymm (iSup_le fun x => le_iSup_of_le (x/a^3) ?_)
    (iSup_le fun y => le_iSup_of_le (y*a^3) ?_)
  · simp only [le_refl,inUnits,ENNReal.ofReal_mul (div_pos ha hg).le,
      ← max_div_div_right (pow_nonneg ha.le 3),zero_div]
  · simp only [le_refl,inUnits,ENNReal.ofReal_mul (div_pos ha hg).le,
      ← max_div_div_right (pow_nonneg ha.le 3),zero_div,mul_div_cancel_right₀ _ (pow_ne_zero 3 ha.ne')]

lemma rescaled {y : ℝ} (hy : 0 < y) :
    let D := C.inUnits ha hg
    D.weight (a^3*y) = C.weight y ∧
    D.A (a^3*y) = C.A y/a^2 ∧ D.B (a^3*y) = C.B y/a^2 := by
  have h1 := C.compact_scale ha hg (show 0 ≤ a^3*y by positivity)
  rw [mul_div_cancel_left₀ _ (pow_ne_zero 3 ha.ne')] at h1
  refine ⟨by simp only [weight,q,h1],?_,?_⟩ <;>
    simp only [A,B,inUnits,mul_div_cancel_left₀ _ (pow_ne_zero 3 ha.ne')] <;>
    field_simp

lemma scale_channel {w f : ℝ → ℝ}
    (hf : ∀ y > 0, f (a^3*y) = w y/a^2) {s : ℝ} (hs : 0 < s) :
    spectrum (C.inUnits ha hg).weight (fun x => |f x|) (a*s) =
    spectrum C.weight (fun x => |w x|) s := by
  unfold spectrum integralPlus
  rw [positive_axis (pow_pos ha 3)]
  apply lintegral_congr_ae
  filter_upwards [ae_restrict_mem measurableSet_Ioi] with y hy
  rw [hf y hy,(C.rescaled ha hg hy).1,abs_div,abs_of_pos (pow_pos ha 2),
    ← ENNReal.ofReal_mul (pow_pos ha 3).le,mul_pow a s 2,
    show a^2*s^2*(|w y|/a^2) = s^2*|w y| by field_simp]
  congr 1
  field_simp

theorem channels_scale {s : ℝ} (hs : 0 < s) :
    (C.inUnits ha hg).DS (a*s) = C.DS s ∧ (C.inUnits ha hg).DO (a*s) = C.DO s :=
  ⟨C.scale_channel ha hg (f := (C.inUnits ha hg).A) (w := C.A)
      (fun _ hy => (C.rescaled ha hg hy).2.1) hs,
    C.scale_channel ha hg (f := (C.inUnits ha hg).B) (w := C.B)
      (fun _ hy => (C.rescaled ha hg hy).2.2) hs⟩

theorem log_invariant :
    logIntegral (C.inUnits ha hg).DS = logIntegral C.DS ∧
    logIntegral (C.inUnits ha hg).DO = logIntegral C.DO :=
  ⟨log_scale ha (fun _ hs => (C.channels_scale ha hg hs).1),
    log_scale ha (fun _ hs => (C.channels_scale ha hg hs).2)⟩

end Cluster

end Radial

end SymmetryOrder

end
