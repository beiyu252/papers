import Unified.RationalDecisions
import Unified.FieldStates

/-! The decision subspace contains the unique optimal score exactly at
a lossless prior. No optimizer is assumed on the restricted side. -/
noncomputable section
namespace Unified.PriorObstruction
open Set Cosmos Divergence

variable {I : Type*} [Fintype I]

def discrete (p : I → ℝ) (hp : ∀ i, 0 < p i) (one : ∑ i, p i = 1) : Input (I → ℝ) where
  read := {
    toFun x := ∑ i, x i * p i
    map_add' := by intros; simp [add_mul,Finset.sum_add_distrib]
    map_smul' := by intros; simp [Finset.mul_sum,mul_assoc]
  }
  unit := by simpa using one
  realStar x := by simp
  positive x := Finset.sum_nonneg fun i _ =>
    mul_nonneg (mul_self_nonneg (x i)) (hp i).le

structure Table (I : Type*) [Fintype I] where
  q : ℝ
  a : I → ℝ
  qp : 0 < q
  ap : ∀ i, 0 < a i
  normalize : ∑ i, a i * q = 1
  flat : ∑ _ : I, q = 1

variable (P : Table I) {t : ℝ}

def actual : Input (I → ℝ) :=
  discrete (fun i => P.a i * P.q) (fun i => mul_pos (P.ap i) P.qp) P.normalize

def white : Input (I → ℝ) := discrete (fun _ => P.q) (fun _ => P.qp) P.flat

def data := quantum (actual P) (white P)

def weight (P : Table I) (t : ℝ) (i : I) := t*(P.a i*P.q)+(1-t)*P.q

theorem weight_min (ht : t ∈ Ioo (0:ℝ) 1) (i : I) :
    (1-t)*P.q ≤ weight P t i :=
  le_add_of_nonneg_left (mul_pos ht.1 (mul_pos (P.ap i) P.qp)).le

theorem expected (t : ℝ) (z : I → ℝ) :
    risk (data P) t z = ∑ i, errorAt (P.a i * P.q) P.q t (z i) := by
  simp only [data,risk,quantum,square,actual,white,discrete,LinearMap.coe_mk,AddHom.coe_mk,
    Pi.mul_apply,Pi.sub_apply,Pi.one_apply,star_trivial,errorAt,sq,
    Finset.mul_sum,Finset.sum_add_distrib]

theorem excess (ht : t ∈ Ioo (0:ℝ) 1) (z : I → ℝ) :
    risk (data P) t z = risk (data P) t (score P.a t) +
      ∑ i, weight P t i*(z i-score P.a t i)^2 := by
  rw [expected,expected,← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun i _ => ?_
  have eq : score P.a t i = fraction (P.a i * P.q) P.q t := by
    rw [score,fraction,← mul_assoc,← add_mul,mul_div_mul_right _ _ P.qp.ne']
  rw [eq,scalar_gap (mul_pos (P.ap i) P.qp).le P.qp.le ht,
    (scalar_min (mul_pos (P.ap i) P.qp).le P.qp.le ht).1]
  rfl

theorem optimum (ht : t ∈ Ioo (0:ℝ) 1) :
    bayes (data P) univ t = risk (data P) t (score P.a t) := by
  apply le_antisymm (bayes_le _ ht (mem_univ _))
  refine le_bayes (normalized (actual P) (white P) all_scalars) fun z _ => ?_
  rw [show risk (quantum (actual P) (white P)) t z = risk (data P) t z by rfl,excess P ht z]
  exact le_add_of_nonneg_right (Finset.sum_nonneg fun i _ =>
    mul_nonneg ((mul_pos (sub_pos.mpr ht.2) P.qp).le.trans (weight_min P ht i)) (sq_nonneg _))

theorem exact_test (ht : t ∈ Ioo (0:ℝ) 1) (S : Submodule ℝ (I → ℝ)) (one : 1 ∈ S) :
    profile (data P) S t = profile (data P) univ t ↔ score P.a t ∈ S := by
  rw [profile,profile,sub_right_inj,div_left_inj' (normalizer ht).ne',optimum P ht]
  have ok : Calibrated (data P) S :=
    normalized (actual P) (white P) (fun r => S.smul_mem r one)
  have hp := mul_pos (sub_pos.mpr ht.2) P.qp
  constructor
  · intro e
    apply S.closed_of_finiteDimensional.closure_subset
    apply Metric.mem_closure_iff.mpr
    intro ε he
    have b : bayes (data P) S t < risk (data P) t (score P.a t) + (1-t)*P.q*ε^2 := by
      rw [e]
      exact lt_add_of_pos_right _ (mul_pos hp (pow_pos he _))
    obtain ⟨_,⟨z,hz,rfl⟩,lt⟩ := exists_lt_of_csInf_lt ((inhabited ok).image (risk (data P) t)) b
    rw [excess P ht z,add_lt_add_iff_left] at lt
    refine ⟨z,hz,(dist_pi_lt_iff he).mpr fun i => ?_⟩
    rw [dist_comm,Real.dist_eq]
    apply abs_lt_of_sq_lt_sq _ he.le
    apply lt_of_mul_lt_mul_left _ hp.le
    exact lt_of_le_of_lt ((mul_le_mul_of_nonneg_right (weight_min P ht i) (sq_nonneg _)).trans
      (Finset.single_le_sum (f := fun j => weight P t j*(z j-score P.a t j)^2)
        (fun j _ => mul_nonneg (hp.le.trans (weight_min P ht j)) (sq_nonneg _))
        (Finset.mem_univ i))) lt
  · intro h
    exact le_antisymm (bayes_le _ ht h)
      ((optimum P ht).symm.le.trans (le_bayes ok (fun z _ => bayes_le _ ht (mem_univ z))))

end Unified.PriorObstruction
