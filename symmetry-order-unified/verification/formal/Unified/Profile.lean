import Unified.LogGap
import Unified.Reconstruction

/-! Relating the entropy deficit along a line to the product of
the diluted probabilities and to the reconstruction polynomial. -/
noncomputable section
namespace Unified.Hybrid
open Finset Polynomial Sampling
open SymmetryOrder.Probe (Prob)

variable {I : Type} [Fintype I] [Nonempty I] {p q : I → ℝ}

def product (p : I → ℝ) (r : ℝ) := ∏ i, dilute p r i

theorem product_pos (hp : Prob p) {r : ℝ} (hr : r ∈ Set.Ico (0:ℝ) 1) :
    0 < product p r := prod_pos fun i _ => dilute_positive hp.1 hr i

omit [Nonempty I] in
theorem product_eval (p : I → ℝ) {r : ℝ} (hr : 0 < r) :
    product p r = r^(Fintype.card I) * (poly p univ).eval (shift (weight I) r) := by
  unfold product poly
  rw [eval_prod]
  have e (i : I) : dilute p r i = r*((X + C (p i)).eval (shift (weight I) r)) := by
    rw [eval_add,eval_X,eval_C]
    unfold dilute shift
    field_simp
    ring
  simp only [e,prod_mul_distrib,prod_const,card_univ]

theorem product_unique {v : ℝ} (hv : v ∈ Set.Ioc (0:ℝ) 1)
    (e : ∀ r ∈ Set.Ioo 0 v, product p r = product q r) : poly p univ = poly q univ := by
  have inc : Set.Ioo 0 v ⊆ Set.Ioo (0:ℝ) 1 := fun _ h => ⟨h.1,h.2.trans_le hv.2⟩
  apply Polynomial.eq_of_infinite_eval_eq
  refine Set.Infinite.mono ?_
    ((Set.Ioo_infinite hv.1).image ((shift_inj (weight_pos I)).mono inc))
  rintro _ ⟨r,h,rfl⟩
  have a := e r h
  rw [product_eval p h.1,product_eval q h.1] at a
  exact mul_left_cancel₀ (pow_ne_zero _ h.1.ne') a

theorem entropy_product (hp : Prob p) {r : ℝ} (hr : r ∈ Set.Ico (0:ℝ) 1) :
    alongEntropy p r - r * alongSlope p r =
    (Real.log (Fintype.card I) + weight I * Real.log (product p r)) / Real.log 2 := by
  have mass : ∑ i, (p i - weight I) = 0 := by
    rw [sum_sub_distrib,hp.2,sum_const,card_univ,nsmul_eq_mul,
      weight,mul_inv_cancel₀ (by positivity),sub_self]
  have e (i : I) :
      dilute p r i * Real.log (dilute p r i) -
      r * ((Real.log (dilute p r i) + 1) * (p i - weight I)) =
      weight I * Real.log (dilute p r i) - r*(p i - weight I) := by
    unfold dilute
    ring
  unfold alongEntropy alongSlope bits product
  rw [Real.log_prod _ _ (fun i _ => (dilute_positive hp.1 hr i).ne'),
    ← mul_div_assoc,← sub_div,add_sub_assoc,mul_sum,← sum_sub_distrib]
  simp only [e,sum_sub_distrib,← mul_sum,mass,mul_zero,sub_zero]

end Unified.Hybrid
