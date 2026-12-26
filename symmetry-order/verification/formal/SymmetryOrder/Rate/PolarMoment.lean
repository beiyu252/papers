import SymmetryOrder.Rate.ArcTest

noncomputable section

open Real Set MeasureTheory Filter Topology
open scoped ENNReal

namespace SymmetryOrder.Rate.Shape.Sharp

/-!
# Even powers of the scalar product

A rank-one product of endpoint tests factors by independence. The
induction expands one coordinate at a time. Keeping the polar term
alone gives a lower bound by a square for every even moment.
-/

variable {X : Type*} [MeasurableSpace X]

def tensor (f : X → ℝ) (w : X × X) := f w.1 * f w.2
def dot (c : Fin 4 → X → ℝ) (w : X × X) := ∑ i, tensor (c i) w

structure UnitTest (f : X → ℝ) : Prop where
  measurable : Measurable f
  bound : ∀ x, |f x| ≤ 1

variable {f g : X → ℝ}

theorem UnitTest.mul (a : UnitTest f) (b : UnitTest g) :
    UnitTest (fun x => f x * g x) :=
  ⟨a.measurable.mul b.measurable, fun x => by
    rw [abs_mul]
    exact (mul_le_of_le_one_right (abs_nonneg _) (b.bound x)).trans (a.bound x)⟩

theorem UnitTest.pow (a : UnitTest f) (n : ℕ) : UnitTest (fun x => f x ^ n) :=
  ⟨a.measurable.pow_const n,fun x => by
    rw [abs_pow]
    exact pow_le_one₀ (abs_nonneg _) (a.bound x)⟩

theorem UnitTest.int (a : UnitTest f) (μ : Measure X) [IsFiniteMeasure μ] :
    Integrable f μ :=
  (integrable_const (1:ℝ)).mono' a.measurable.aestronglyMeasurable
    (ae_of_all _ fun x => by simpa only [Real.norm_eq_abs] using a.bound x)

theorem UnitTest.mean (a : UnitTest f) (μ : Measure X) [IsProbabilityMeasure μ] :
    |∫ x, f x ∂μ| ≤ 1 := by
  have h := integral_mono (a.int μ).abs (integrable_const 1) a.bound
  exact abs_integral_le_integral_abs.trans (by simpa using h)

variable (μ : Measure X) [IsProbabilityMeasure μ] {c : Fin 4 → X → ℝ}

theorem positive_kernel (hc : ∀ i, UnitTest (c i)) (n : ℕ) (hf : UnitTest f) :
    Integrable (fun w => tensor f w * dot c w ^ n) (μ.prod μ) ∧
    (∫ x, f x * c 0 x ^ n ∂μ)^2 ≤ ∫ w, tensor f w * dot c w ^ n ∂μ.prod μ := by
  induction n generalizing f with
  | zero =>
    simp only [pow_zero,mul_one,tensor]
    exact ⟨(hf.int μ).mul_prod (hf.int μ),le_of_eq (by rw [integral_prod_mul,sq])⟩
  | succ n ih =>
    let U (i : Fin 4) (w : X × X) := tensor (fun x => f x * c i x) w * dot c w ^ n
    have hi (i) (_h : i ∈ (Finset.univ : Finset (Fin 4))) :
        Integrable (U i) (μ.prod μ) := (ih (hf.mul (hc i))).1
    have eq : (fun w => tensor f w * dot c w ^ (n+1)) = fun w => ∑ i, U i w := by
      funext w
      rw [pow_succ,← mul_assoc,dot,Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro i _
      unfold U dot tensor
      ring
    rw [eq]
    refine ⟨integrable_finset_sum _ hi,?_⟩
    rw [integral_finset_sum _ hi]
    have pos (i : Fin 4) (_h : i ∈ (Finset.univ : Finset (Fin 4))) :
        0 ≤ ∫ w, U i w ∂μ.prod μ := (sq_nonneg _).trans (ih (hf.mul (hc i))).2
    refine le_trans ?_ (Finset.single_le_sum pos (Finset.mem_univ 0))
    have e : (fun x => f x * c 0 x ^ (n+1)) = fun x => f x * c 0 x * c 0 x ^ n := by
      funext x
      rw [pow_succ]
      ring
    rw [e]
    exact (ih (hf.mul (hc 0))).2

end SymmetryOrder.Rate.Shape.Sharp
