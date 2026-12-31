import Mathlib.Analysis.Complex.Trigonometric
import Unified.BoundedPrimitive
import Mathlib.Analysis.SpecialFunctions.ExpDeriv

/-!
Real frequency waves in two variables. For a fixed translate in time
and a fixed translate in the second variable their difference has a
bounded primitive whenever the time-zero frequencies are stationary.
-/
noncomputable section
namespace Unified.Phases

def angle (t : ℝ) := Complex.exp ((t : ℂ) * Complex.I)

theorem angle_zero : angle 0 = 1 := by simp [angle]

theorem angle_add (a b : ℝ) : angle (a+b) = angle a * angle b := by
  rw [angle,Complex.ofReal_add,add_mul,Complex.exp_add]
  rfl

theorem angle_neg (t : ℝ) : angle (-t) = (angle t)⁻¹ := by
  rw [angle,Complex.ofReal_neg,neg_mul,Complex.exp_neg]
  rfl

theorem angle_int (n : ℤ) (t : ℝ) : angle (n * t) = angle t ^ n := by
  rw [angle,Complex.ofReal_mul,Complex.ofReal_intCast,mul_assoc,Complex.exp_int_mul]
  rfl

theorem angle_norm (t : ℝ) : ‖angle t‖ = 1 := Complex.norm_exp_ofReal_mul_I t

theorem angle_analytic (t : ℝ) : AnalyticAt ℝ angle t :=
  (analyticAt_cexp.restrictScalars (𝕜 := ℝ)).comp
    ((Complex.ofRealCLM.analyticAt t).fun_mul (analyticAt_const (v := Complex.I)))

theorem angle_deriv {f : ℝ → ℝ} {t p : ℝ} (h : HasDerivAt f p t) :
    HasDerivAt (fun u => angle (f u)) (angle (f t) * (p * Complex.I)) t :=
  (h.ofReal_comp.mul_const Complex.I).cexp

def wave (p q t s : ℝ) := angle (p * t + q * s)

theorem wave_mul (p q u v : ℝ) : wave p q * wave u v = wave (p+u) (q+v) := by
  funext t s
  simp only [Pi.mul_apply,wave,← angle_add]
  congr 1
  ring

theorem wave_unit : wave 0 0 = 1 := by
  funext t s
  simp [wave,angle_zero]

theorem wave_rate (p q a b t : ℝ) :
    HasDerivAt (fun u => wave p q (u-a) b) (wave p q (t-a) b * (p * Complex.I)) t := by
  apply angle_deriv
  simpa only [mul_one] using (((hasDerivAt_id' t).sub_const a).const_mul p).add_const (q*b)

theorem wave_primitive (p q a b : ℝ) (h : p = 0 → q = 0) :
    Primitive (fun t => wave p q (t-a) 0 - wave p q t b) := by
  by_cases e : p = 0
  · simp only [e,h e,wave,zero_mul,sub_self]
    exact Primitive.zero
  apply Primitive.eigen (mul_ne_zero (Complex.ofReal_ne_zero.mpr e) Complex.I_ne_zero)
  · refine ⟨1+1,fun t => ?_⟩
    exact (norm_sub_le _ _).trans (by simp only [wave,angle_norm,le_refl])
  intro t
  have d : HasDerivAt (fun u => wave p q u b) (wave p q t b * (p * Complex.I)) t := by
    simpa only [sub_zero] using wave_rate p q 0 b t
  rw [sub_mul]
  exact (wave_rate p q a 0 t).sub d

end Unified.Phases
