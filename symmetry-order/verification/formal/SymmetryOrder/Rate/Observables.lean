import SymmetryOrder.Rate.Reflection
import SymmetryOrder.Rate.Slice
import SymmetryOrder.Prediction.States
import Mathlib.Data.Real.Sqrt
import Mathlib.Algebra.Module.Rat

noncomputable section

namespace SymmetryOrder.Rate

open Real Prediction

/-!
# Real scalings follow from positivity, even for merely additive states

No norm on the algebra, matrix representation, faithful density,
trace or finite dimension is used.
-/

theorem real_map (f : ℝ →+ ℝ) (hf : ∀ t, 0 ≤ t → 0 ≤ f t) (t : ℝ) :
    f t = t*f 1 := by
  have m : Monotone f := by
    intro u v h
    rw [← sub_nonneg,← map_sub]
    exact hf _ (sub_nonneg.mpr h)
  have e (q : ℚ) : f (q:ℝ) = q*f 1 := by
    simpa only [Rat.smul_def,mul_one] using map_rat_smul f q (1:ℝ)
  rcases (hf 1 one_pos.le).eq_or_lt with h|h
  · obtain ⟨q,hq⟩ := exists_rat_lt t
    obtain ⟨r,hr⟩ := exists_rat_gt t
    have l := m hq.le
    have u := m hr.le
    rw [e,← h,mul_zero] at l u
    rw [← h,mul_zero]
    exact le_antisymm u l
  · apply le_antisymm
    · by_contra! ht
      obtain ⟨q,hl,hu⟩ := exists_rat_btwn ((lt_div_iff₀ h).mpr ht)
      exact (not_le.mpr ((lt_div_iff₀ h).mp hu)) ((m hl.le).trans_eq (e q))
    · by_contra! ht
      obtain ⟨q,hl,hu⟩ := exists_rat_btwn ((div_lt_iff₀ h).mpr ht)
      exact (not_le.mpr ((div_lt_iff₀ h).mp hl)) ((e q).symm.trans_le (m hu.le))

variable {A : Type*} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]
    (p q : State A)

theorem scale_square (a : A) (t : ℝ) :
    p.ev (t • (star a * a)) = t*p.ev (star a * a) := by
  let f : ℝ →+ ℝ := {
    toFun r := p.ev (r • (star a * a))
    map_zero' := by simp
    map_add' := by intro x y; rw [add_smul,map_add]
  }
  have hf : ∀ x, 0 ≤ x → 0 ≤ f x := by
    intro x hx
    have h := p.positive (√x • a)
    rw [star_smul,star_trivial,smul_mul_assoc,mul_smul_comm,smul_smul,
        Real.mul_self_sqrt hx] at h
    exact h
  have e := real_map f hf t
  change p.ev (t • (star a * a)) = t*p.ev ((1:ℝ) • (star a * a)) at e
  rwa [one_smul] at e

theorem scale_sa {a : A} (ha : star a = a) (t : ℝ) :
    p.ev (t • a) = t*p.ev a := by
  have e := scale_square p (1+a) t
  have u := scale_square p 1 t
  have v := scale_square p a t
  simp only [star_add,star_one,ha,add_mul,mul_add,one_mul,mul_one,smul_add,map_add] at e u v
  linarith

def observe : Experiment (selfAdjoint A) where
  trial := State.trial p q
  linear r a := by
    change (p.ev (r • (a:A)) - q.ev (r • (a:A)))/2 = r*((p.ev a-q.ev a)/2)
    rw [scale_sa p a.property r,scale_sa q a.property r]
    ring
  quadratic r a := by
    change (p.ev ((r • (a:A))*(r • (a:A))) + q.ev ((r • (a:A))*(r • (a:A))))/2 =
      r^2*((p.ev ((a:A)*a)+q.ev ((a:A)*a))/2)
    have h : star ((a:A)*a) = (a:A)*a := by rw [star_mul,show star (a:A) = a from a.property]
    rw [smul_mul_assoc,mul_smul_comm,smul_smul,scale_sa p h,scale_sa q h]
    ring
  positive a := div_nonneg (add_nonneg (p.quadratic a) (q.quadratic a)) (by norm_num)

theorem quadratic : Quadratic (observe p q) := by
  intro x y
  simp only [observe,State.trial,AddSubgroup.coe_add,AddSubgroup.coe_sub,sub_mul,
    mul_sub,add_mul,mul_add,map_add,map_sub]
  ring

theorem polar : Polar (observe p q) := by
  intro x y a b
  let s := (x:A)*y+(y:A)*x
  have hs : star s = s := by
    simp only [s,star_add,star_mul,show star (x:A) = x from x.property,
      show star (y:A) = y from y.property,add_comm]
  have he : (a • (x:A))*(b • (y:A))+(b • (y:A))*(a • (x:A)) = (a*b) • s := by
    simp only [smul_mul_assoc,mul_smul_comm,smul_smul,mul_comm b a,s,smul_add]
  change (p.ev ((a • (x:A))*(b • (y:A))+(b • (y:A))*(a • (x:A))) +
    q.ev ((a • (x:A))*(b • (y:A))+(b • (y:A))*(a • (x:A))))/4 =
    a*b*((p.ev s+q.ev s)/4)
  rw [he,scale_sa p hs,scale_sa q hs]
  ring

end SymmetryOrder.Rate
