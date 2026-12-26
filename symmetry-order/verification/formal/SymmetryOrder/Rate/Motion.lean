import SymmetryOrder.Gravity.ProperRound

noncomputable section

open Real

namespace SymmetryOrder.Rate.Shape

/-!
# Two radial metric functions and their jets

Every geometric identity below works with independently prescribed
scale and shape functions. Uniform bounds are used only for stress,
positivity and regularity. The original sinusoid is the real instance.
-/

class Motion (P : Type) where
  a : P → ℝ → ℝ
  a₁ : P → ℝ → ℝ
  a₂ : P → ℝ → ℝ
  b : P → ℝ → ℝ
  b₁ : P → ℝ → ℝ
  b₂ : P → ℝ → ℝ
  ok : P → Prop
  jet : ∀ p t, HasDerivAt (a p) (a₁ p t) t ∧ HasDerivAt (a₁ p) (a₂ p t) t ∧
    HasDerivAt (b p) (b₁ p t) t ∧ HasDerivAt (b₁ p) (b₂ p t) t
  band : ∀ p, ok p → ∀ t,
    (199/200 ≤ a p t ∧ a p t ≤ 201/200) ∧ |a₁ p t| ≤ 1/100 ∧ |a₂ p t| ≤ 1/50 ∧
      |b p t| ≤ 1/200 ∧ |b₁ p t| ≤ 1/200 ∧ |b₂ p t| ≤ 1/200

namespace Original

def scale (ε t : ℝ) := 1+ε*sin (2*t)
def drift (ε t : ℝ) := ε*(2*cos (2*t))
def second (ε t : ℝ) := ε*(-4*sin (2*t))
def f (ε t : ℝ) := ε*sin t
def fp (ε t : ℝ) := ε*cos t
def fpp (ε t : ℝ) := -ε*sin t

theorem derivatives (ε t : ℝ) :
    HasDerivAt (scale ε) (drift ε t) t ∧ HasDerivAt (drift ε) (second ε t) t ∧
    HasDerivAt (f ε) (fp ε t) t ∧ HasDerivAt (fp ε) (fpp ε t) t := by
  have h := (hasDerivAt_id' t).const_mul (2:ℝ)
  unfold scale drift second f fp fpp
  refine ⟨?_,?_,(hasDerivAt_sin t).const_mul ε,?_⟩
  · apply ((h.sin.const_mul ε).const_add 1).congr_deriv
    ring
  · apply ((h.cos.const_mul 2).const_mul ε).congr_deriv
    ring
  · apply ((hasDerivAt_cos t).const_mul ε).congr_deriv
    ring

theorem prod {a b r s : ℝ} (ha : |a| ≤ r) (hb : |b| ≤ s) : |a*b| ≤ r*s := by
  rw [abs_mul]
  exact mul_le_mul ha hb (abs_nonneg _) ((abs_nonneg _).trans ha)

def small (ε : ℝ) := 0 < ε ∧ ε ≤ 1/200
def near (r : ℝ) := 199/200 ≤ r ∧ r ≤ 201/200

variable {ε : ℝ} (h : small ε)
include h

theorem times (t : ℝ) :
    near (scale ε t) ∧ |drift ε t| ≤ 1/100 ∧ |second ε t| ≤ 1/50 ∧
    |f ε t| ≤ 1/200 ∧ |fp ε t| ≤ 1/200 ∧ |fpp ε t| ≤ 1/200 := by
  have e : |ε| ≤ 1/200 := (abs_of_pos h.1).trans_le h.2
  have a := prod e (abs_sin_le_one (2*t))
  have b := prod e (prod (by norm_num : |(2:ℝ)| ≤ 2) (abs_cos_le_one (2*t)))
  have c := prod e (prod (by norm_num : |(-4:ℝ)| ≤ 4) (abs_sin_le_one (2*t)))
  have d := prod e (abs_sin_le_one t)
  have hfp := prod e (abs_cos_le_one t)
  norm_num only at a b c d hfp
  have p := abs_le.mp a
  refine ⟨⟨?_,?_⟩,b,c,d,hfp,?_⟩
  · unfold scale
    linarith
  · unfold scale
    linarith
  · simpa [fpp] using d

end Original

instance wave : Motion ℝ where
  a := Original.scale
  a₁ := Original.drift
  a₂ := Original.second
  b := Original.f
  b₁ := Original.fp
  b₂ := Original.fpp
  ok := Original.small
  jet := Original.derivatives
  band := fun _ h => Original.times h

end SymmetryOrder.Rate.Shape
