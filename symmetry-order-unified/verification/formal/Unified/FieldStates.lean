import Unified.DecisionRisk

/-! Algebraic input data on a possibly infinite-dimensional star algebra.
Only the real part of a state is needed. The second square has the reverse
order. No trace, density matrix, faithful vector or tensor factor is used. -/
noncomputable section
namespace Unified.Cosmos
open Set MeasureTheory
open scoped ENNReal

structure Input (A : Type*) [Ring A] [StarRing A] [Algebra ℝ A] where
  read : A →ₗ[ℝ] ℝ
  unit : read 1 = 1
  realStar : ∀ x, read (star x) = read x
  positive : ∀ x, 0 ≤ read (star x * x)

variable {A : Type*} [Ring A] [StarRing A] [Algebra ℝ A]
  (ω η : Input A) {S : Set A}

def square (ω : Input A) (x : A) : ℝ := ω.read (star x * x)

def quantum (ω η : Input A) : Errors A where
  miss z := square ω (1-z)
  alarm z := square η (star z)
  left z := ω.positive (1-z)
  right z := η.positive (star z)

theorem opposite (z : A) : (quantum ω η).alarm z = η.read (z * star z) := by
  simp only [quantum,square,star_star]

def Scalars (S : Set A) : Prop := ∀ r : ℝ, r • (1 : A) ∈ S

omit [StarRing A] in
theorem all_scalars : Scalars (univ : Set A) := fun _ => trivial

variable [StarModule ℝ A]

theorem scale_square (r : ℝ) : square ω (r • (1 : A)) = r^2 := by
  simp [square,star_smul,ω.unit,pow_two]

theorem normalized (h : Scalars S) : Calibrated (quantum ω η) S := by
  intro t
  refine ⟨t • (1 : A),h t,?_,?_⟩
  · change square ω (1-t • (1 : A)) = _
    rw [← scale_square ω (1-t),sub_smul,one_smul]
  · change square η (star (t • (1 : A))) = _
    rw [star_smul,star_trivial,star_one,scale_square]

theorem mixture_formula {a b : ℝ} (hab : a+b=1) (x y : A) :
    square ω (a • x + b • y) + a*b*square ω (x-y) =
      a*square ω x + b*square ω y := by
  simp only [square,star_add,star_smul,star_trivial,add_mul,mul_add,star_sub,sub_mul,mul_sub,
    smul_mul_assoc,mul_smul_comm,map_add,map_smul,map_sub,smul_eq_mul]
  linear_combination (a * ω.read (star x * x) + b * ω.read (star y * y)) * hab

theorem mixture_bound {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (hab : a+b=1) (x y : A) :
    square ω (a • x + b • y) ≤ a*square ω x + b*square ω y := by
  rw [← mixture_formula ω hab]
  exact le_add_of_nonneg_right (mul_nonneg (mul_nonneg ha hb) (ω.positive _))

theorem combine_errors {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (hab : a+b=1) (x y : A) :
    (quantum ω η).miss (a • x + b • y) ≤ a*(quantum ω η).miss x + b*(quantum ω η).miss y ∧
    (quantum ω η).alarm (a • x + b • y) ≤ a*(quantum ω η).alarm x + b*(quantum ω η).alarm y := by
  constructor
  · have e : 1 - (a • x + b • y) = a • (1-x) + b • (1-y) := by
      rw [smul_sub,smul_sub,sub_add_sub_comm,← add_smul,hab,one_smul]
    simp only [quantum,e]
    exact mixture_bound ω ha hb hab _ _
  · simp only [quantum,star_add,star_smul,star_trivial]
    exact mixture_bound η ha hb hab _ _

omit [StarModule ℝ A] in
theorem square_continuous [TopologicalSpace A] [ContinuousStar A] [ContinuousMul A]
    (cont : Continuous ω.read) : Continuous (square ω) :=
  cont.comp (continuous_id.star.mul continuous_id)

omit [StarModule ℝ A] in
theorem cost_continuity [TopologicalSpace A] [ContinuousStar A] [ContinuousMul A]
    [ContinuousSub A] (co : Continuous ω.read) (ce : Continuous η.read) :
    Continuous (quantum ω η).miss ∧ Continuous (quantum ω η).alarm :=
  ⟨(square_continuous ω co).comp (continuous_const.sub continuous_id),
   (square_continuous η ce).comp continuous_id.star⟩

end Unified.Cosmos
