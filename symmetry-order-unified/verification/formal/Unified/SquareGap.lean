import Unified.FieldStates

/-! A quadratic residual criterion for one pair of states. It describes
sufficient subspaces even when minimizers do not exist and the weighted
form has a kernel. -/
noncomputable section
namespace Unified.Cosmos
open Set MeasureTheory

variable {A : Type*} [Ring A] [StarRing A] [Algebra ℝ A] (ω η : Input A)
  {t δ : ℝ} {S : Set A}

def form (ω η : Input A) (t : ℝ) (x y : A) : ℝ :=
  t*ω.read (star x * y) + (1-t)*η.read (y * star x)

def defect (ω η : Input A) (t : ℝ) (x y : A) : ℝ :=
  t*ω.read y - form ω η t x y

theorem diagonal_nonnegative (ht : t ∈ Ioo (0:ℝ) 1) (y : A) :
    0 ≤ form ω η t y y := by
  have h := η.positive (star y)
  rw [star_star] at h
  exact add_nonneg (mul_nonneg ht.1.le (ω.positive _))
    (mul_nonneg (sub_nonneg.mpr ht.2.le) h)

theorem risk_expansion (t : ℝ) (z : A) :
    risk (quantum ω η) t z = t - 2*t*ω.read z + form ω η t z z := by
  rw [risk,opposite]
  simp only [quantum,square,star_sub,star_one,sub_mul,mul_sub,mul_one,one_mul,
    map_sub,ω.unit,ω.realStar,form]
  ring

theorem form_swap (t : ℝ) (x y : A) : form ω η t x y = form ω η t y x := by
  have a := ω.realStar (star x*y)
  have b := η.realStar (y*star x)
  rw [star_mul,star_star] at a b
  rw [form,form,a,b]

theorem increment (t : ℝ) (x y : A) :
    risk (quantum ω η) t (x+y) + 2*defect ω η t x y =
      risk (quantum ω η) t x + form ω η t y y := by
  have h := form_swap ω η t x y
  rw [risk_expansion,risk_expansion,defect]
  simp only [form,star_add,add_mul,mul_add,map_add] at h ⊢
  linarith

variable [StarModule ℝ A]

theorem scalar_increment (t r : ℝ) (x y : A) :
    risk (quantum ω η) t (x + r • y) + 2*r*defect ω η t x y =
      risk (quantum ω η) t x + r^2*form ω η t y y := by
  have h := increment ω η t x (r • y)
  simp only [defect,form,star_smul,star_trivial,smul_mul_assoc,mul_smul_comm,
    map_smul,smul_eq_mul] at h ⊢
  linear_combination h

omit [StarModule ℝ A] in
theorem parabola {d q e : ℝ} (hq : 0 ≤ q)
    (h : ∀ r : ℝ, 2*r*d ≤ e + r^2*q) : d^2 ≤ e*q := by
  rcases hq.eq_or_lt with he|hp
  · subst q
    by_cases hd : d = 0
    · simp [hd]
    have bad := h ((e+1)/(2*d))
    rw [mul_zero,add_zero,show 2*((e+1)/(2*d))*d = e+1 by field_simp] at bad
    linarith
  · have hi := h (d/q)
    field_simp at hi
    linarith

theorem certificate (ht : t ∈ Ioo (0:ℝ) 1) (hd : 0 ≤ δ) (z : A) :
    risk (quantum ω η) t z ≤ bayes (quantum ω η) univ t + δ ↔
      ∀ y, (defect ω η t z y)^2 ≤ δ * form ω η t y y := by
  constructor
  · intro close y
    apply parabola (diagonal_nonnegative ω η ht y)
    intro r
    have bound := bayes_le (quantum ω η) ht (mem_univ (z + r • y))
    linarith [scalar_increment ω η t r z y]
  · intro residual
    rw [← sub_le_iff_le_add]
    apply le_bayes (normalized ω η all_scalars)
    intro x _
    have nonneg := diagonal_nonnegative ω η ht (x-z)
    have i := increment ω η t z (x-z)
    rw [add_sub_cancel] at i
    have j := residual (x-z)
    nlinarith [sq_nonneg (δ - form ω η t (x-z) (x-z))]

theorem exact_solution (ht : t ∈ Ioo (0:ℝ) 1)
    {z : A} (sol : ∀ y, defect ω η t z y = 0) :
    bayes (quantum ω η) univ t = t - t*ω.read z := by
  have eq : risk (quantum ω η) t z = bayes (quantum ω η) univ t := by
    have le := (certificate ω η ht (le_refl 0) z).mpr (fun y => by simp [sol])
    rw [add_zero] at le
    exact le_antisymm le (bayes_le _ ht (mem_univ _))
  rw [← eq,risk_expansion,← sub_eq_zero.mp (show t*ω.read z - form ω η t z z = 0 from sol z)]
  ring

theorem sufficient_decisions (ht : t ∈ Ioo (0:ℝ) 1) (sc : Scalars S) :
    profile (quantum ω η) S t = profile (quantum ω η) univ t ↔
      ∀ ε : ℝ, 0 < ε → ∃ z ∈ S, ∀ y, (defect ω η t z y)^2 ≤ ε * form ω η t y y := by
  rw [profile,profile,sub_right_inj,div_left_inj' (normalizer ht).ne']
  have ok := normalized ω η sc
  constructor
  · intro eq ε he
    obtain ⟨_,⟨z,hz,rfl⟩,lt⟩ := exists_lt_of_csInf_lt
      ((inhabited ok).image (risk (quantum ω η) t))
      (show bayes (quantum ω η) S t < bayes (quantum ω η) univ t + ε by
        rw [eq]; exact lt_add_of_pos_right _ he)
    exact ⟨z,hz,(certificate ω η ht he.le z).mp lt.le⟩
  · intro h
    refine le_antisymm (le_of_forall_pos_le_add fun ε he => ?_)
      (le_bayes ok fun x _ => bayes_le _ ht (mem_univ x))
    obtain ⟨z,hz,r⟩ := h ε he
    exact (bayes_le _ ht hz).trans ((certificate ω η ht he.le z).mpr r)

end Unified.Cosmos
