import SymmetryOrder.Quantum.Ancilla

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Kraus

/-!
# The dual unit ball of the trace norm

The norming functionals are all operator contractions (see `test_iff`).
The input and the test matrix need not be Hermitian.
-/

open Probe
variable {ι α : Type*} [Fintype ι] [Fintype α]

def traceUnit (X : Mat ι) := ∀ Y, test Y → ‖trace (Y*X)‖ ≤ 1

lemma traceUnit_zero : traceUnit (0 : Mat ι) := by
  intro Y _
  simp

lemma scaled_test {X : Mat ι} (hx : traceUnit X) {Y : Mat ι} {r : ℝ} (hr : 0 ≤ r)
    (hy : ∀ x y, ‖star x ⬝ᵥ Y *ᵥ y‖ ≤ r*(len x * len y)) :
    ‖trace (Y*X)‖ ≤ r := by
  by_contra! h
  obtain ⟨s,hs,ht⟩ := exists_between h
  have hp := hr.trans_lt hs
  have hh : test ((s:ℂ)⁻¹ • Y) := by
    intro x y
    rw [Matrix.smul_mulVec,dotProduct_smul,smul_eq_mul,norm_mul,norm_inv,Complex.norm_real,
      Real.norm_eq_abs,abs_of_pos hp,inv_mul_le_iff₀ hp]
    exact (hy x y).trans (mul_le_mul_of_nonneg_right hs.le
      (mul_nonneg (len_nonneg x) (len_nonneg y)))
  have h' := hx _ hh
  rw [Matrix.smul_mul,trace_smul,smul_eq_mul,norm_mul,norm_inv,Complex.norm_real,
    Real.norm_eq_abs,abs_of_pos hp,inv_mul_le_iff₀ hp,mul_one] at h'
  exact ht.not_ge h'

lemma cycle_dual (A B X Y : Mat ι) :
    trace (Y*(A*X*Bᴴ)) = trace (Bᴴ*Y*A*X) := by
  rw [← Matrix.mul_assoc,trace_mul_cycle]
  simp only [Matrix.mul_assoc]

lemma sandwich {A B X Y : Mat ι} (hx : traceUnit X) (hy : test Y)
    {a b : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (hA : bounds A a) (hB : bounds B b) :
    ‖trace (Y*(A*X*Bᴴ))‖ ≤ a*b := by
  rw [cycle_dual]
  apply scaled_test hx (mul_nonneg ha hb)
  intro x y
  rw [← Matrix.mulVec_mulVec,← Matrix.mulVec_mulVec,adjoint_vec]
  refine (hy _ _).trans ?_
  rw [show a*b*(len x*len y) = (b*len x)*(a*len y) by ring]
  exact mul_le_mul (hB x) (hA y) (len_nonneg _) (mul_nonneg hb (len_nonneg x))

lemma traceUnit_rotate {U X : Mat ι} (hu : bounds U 1) (hx : traceUnit X) :
    traceUnit (rotate U X) := by
  intro Y hy
  exact (sandwich hx hy zero_le_one zero_le_one hu hu).trans_eq (one_mul _)

variable [DecidableEq ι]

theorem traceUnit_channel {K : α → Mat ι} (tp : TP K) {X : Mat ι} (hx : traceUnit X) :
    traceUnit (channel K X) := by
  intro Y hy
  have hd : test (∑ a, (K a)ᴴ * Y * K a) := by
    intro x y
    simp only [Matrix.sum_mulVec,dotProduct_sum,← Matrix.mulVec_mulVec,adjoint_vec]
    refine (norm_sum_le _ _).trans ((Finset.sum_le_sum fun _ _ => hy _ _).trans ?_)
    have h := Real.sum_mul_le_sqrt_mul_sqrt Finset.univ
      (fun i => len (K i *ᵥ x)) (fun i => len (K i *ᵥ y))
    simp only [len_sq,tp_length tp] at h
    exact h
  rw [channel,Matrix.mul_sum,trace_sum]
  simp only [cycle_dual]
  rw [← trace_sum,← Matrix.sum_mul]
  exact hx _ hd

omit [DecidableEq ι] in
lemma principal_error {A U X Y : Mat ι} {r : ℝ}
    (hx : traceUnit X) (hy : test Y) (hr : 0 ≤ r)
    (ha : bounds A 1) (hu : bounds U 1) (hd : bounds (A-U) r) :
    ‖trace (Y*(A*X*Aᴴ-U*X*Uᴴ))‖ ≤ 2*r := by
  have he : A*X*Aᴴ-U*X*Uᴴ = (A-U)*X*Aᴴ + U*X*(A-U)ᴴ := by
    rw [conjTranspose_sub,Matrix.sub_mul,Matrix.sub_mul,Matrix.mul_sub]
    abel
  rw [he,Matrix.mul_add,trace_add]
  refine (norm_add_le _ _).trans ?_
  linarith only [sandwich hx hy hr zero_le_one hd ha,sandwich hx hy zero_le_one hr hu hd]

theorem trace_error [DecidableEq α] {K : α → Mat ι} (tp : TP K) (a : α)
    {U X Y : Mat ι} {r : ℝ} (hu : Uᴴ*U = 1) (hr : 0 ≤ r) (hd : bounds (K a-U) r)
    (t : α → ℝ) (ht : ∀ i, 0 ≤ t i) (hk : ∀ i, bounds (K i) (Real.sqrt (t i)))
    (hx : traceUnit X) (hy : test Y) :
    ‖trace (Y*(channel K X - rotate U X))‖ ≤
      2*r + ∑ i ∈ Finset.univ.erase a, t i := by
  unfold channel rotate
  rw [← Finset.add_sum_erase _ _ (Finset.mem_univ a),add_sub_right_comm,Matrix.mul_add,trace_add]
  refine (norm_add_le _ _).trans (add_le_add
    (principal_error hx hy hr (tp_bound tp a) (bound_unit hu) hd) ?_)
  rw [Matrix.mul_sum,trace_sum]
  refine (norm_sum_le _ _).trans (Finset.sum_le_sum fun i _ => ?_)
  have h := sandwich hx hy (Real.sqrt_nonneg _) (Real.sqrt_nonneg _)
    (hk i) (hk i)
  rwa [Real.mul_self_sqrt (ht _)] at h

end Kraus

end SymmetryOrder

end
