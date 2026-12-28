import SymmetryOrder.Intrinsic.OptimalBall
import Mathlib.MeasureTheory.Integral.Prod

noncomputable section

open Set Real MeasureTheory
open scoped ENNReal

namespace SymmetryOrder.Intrinsic.Balls

/-!
# Averaging arbitrary competing assignments over centres

The reference probability σ comes from the independently measured
polar volume. Only σ is required to have the round cap law. No
density or invariance is imposed on the finite competitor μ.
-/

variable {X : Type*} [MeasurableSpace X]

structure Polar (X : Type*) [MeasurableSpace X] where
  incidence : ℝ → Set (X × X)
  reference : Measure X
  probability : IsProbabilityMeasure reference
  joint : ∀ a ∈ range, MeasurableSet (incidence a)
  symmetry : ∀ a ∈ range, ∀ x y, (x,y) ∈ incidence a ↔ (y,x) ∈ incidence a
  angular : ∀ a ∈ range, ∀ x, reference.real {y | (x,y) ∈ incidence a} =
    (2/π) * ∫ u in (0:ℝ)..a, sin u ^ 2

namespace Polar

variable (P : Polar X) (μ : Measure X) [IsFiniteMeasure μ] {a δ : ℝ}

def patch (x : X) (a : ℝ) := {y | (x,y) ∈ P.incidence a}
def mass (a : ℝ) (x : X) := μ.real (P.patch x a)
def hit (a : ℝ) (x y : X) := (P.incidence a).indicator (fun _ => (1:ℝ)) (x,y)

theorem measured (ha : a ∈ range) (x : X) :
    P.reference.real (P.patch x a) = fraction a := by
  rw [integral]
  exact P.angular a ha x

omit [IsFiniteMeasure μ] in
theorem hit_integral (ha : a ∈ range) (x : X) :
    (∫ y, P.hit a x y ∂μ) = P.mass μ a x := by
  have m : MeasurableSet (P.patch x a) := (measurable_const.prodMk measurable_id) (P.joint a ha)
  have e : P.hit a x = (P.patch x a).indicator (fun _ => (1:ℝ)) := by
    funext y
    by_cases h : (x,y) ∈ P.incidence a
    · rw [hit,indicator_of_mem h,indicator_of_mem (show y ∈ P.patch x a from h)]
    rw [hit,indicator_of_notMem h,indicator_of_notMem (show y ∉ P.patch x a from h)]
  rw [e,integral_indicator_const 1 m,smul_eq_mul,mul_one,mass]

theorem pair (ha : a ∈ range) (x y : X) : P.hit a x y = P.hit a y x := by
  by_cases h : (x,y) ∈ P.incidence a
  · rw [hit,hit,indicator_of_mem h,indicator_of_mem ((P.symmetry a ha x y).mp h)]
  rw [hit,hit,indicator_of_notMem h,indicator_of_notMem (mt (P.symmetry a ha x y).mpr h)]

theorem average (ha : a ∈ range) :
    Integrable (P.mass μ a) P.reference ∧
    (∫ x, P.mass μ a x ∂P.reference) = μ.real univ * fraction a := by
  letI := P.probability
  have i : Integrable (Function.uncurry (P.hit a)) (P.reference.prod μ) :=
    (integrable_const (1:ℝ)).indicator (P.joint a ha)
  have e : P.mass μ a = fun x => ∫ y, P.hit a x y ∂μ := funext fun x =>
    (P.hit_integral μ ha x).symm
  rw [e]
  refine ⟨i.integral_prod_left,?_⟩
  rw [integral_integral_swap i]
  have h (y : X) : (∫ x, P.hit a x y ∂P.reference) = fraction a := by
    rw [show (fun x => P.hit a x y) = P.hit a y from funext fun x => P.pair ha x y,
      P.hit_integral P.reference ha]
    exact P.measured ha y
  simp_rw [h]
  rw [integral_const,smul_eq_mul]

def error (δ : ℝ) := ∀ a ∈ range, ∀ x, (1-δ)*target a ≤ P.mass μ a x ∧
  P.mass μ a x ≤ (1+δ)*target a

theorem constrain (h : P.error μ δ) : Fit (μ.real univ) δ := by
  letI := P.probability
  intro a ha
  obtain ⟨i,e⟩ := P.average μ ha
  have l := integral_mono (integrable_const ((1-δ)*target a)) i (fun x => (h a ha x).1)
  have u := integral_mono i (integrable_const ((1+δ)*target a)) (fun x => (h a ha x).2)
  have one : P.reference.real univ = 1 := by simp [measureReal_def]
  simpa only [integral_const,one,one_smul,e] using And.intro l u

theorem minimum (h : P.error μ δ) : optimum ≤ δ :=
  necessary measureReal_nonneg (P.constrain μ h)

theorem tight (h : P.error μ optimum) : μ.real univ = scale :=
  rigidity measureReal_nonneg (P.constrain μ h)

def best := (ENNReal.ofReal scale) • P.reference

instance finite_best : IsFiniteMeasure P.best := by
  letI := P.probability
  constructor
  rw [best,Measure.smul_apply,smul_eq_mul,measure_univ,mul_one]
  exact ENNReal.ofReal_lt_top

theorem attains : P.error P.best optimum := by
  intro a ha x
  have e : P.mass P.best a x = scale * fraction a := by
    rw [mass,best,measureReal_def,Measure.smul_apply,smul_eq_mul,ENNReal.toReal_mul,
      ENNReal.toReal_ofReal scale_pos.le,← measureReal_def,P.measured ha]
  rw [e]
  exact sufficient _ ha

end Polar

end SymmetryOrder.Intrinsic.Balls
