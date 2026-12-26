import SymmetryOrder.Quantum.PositiveNorm

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Density

/-!
# Positive trace-class operators are compact

Only a summable diagonal in a single Hilbert basis is needed. The
operator norm of a remainder is bounded by its Hilbert–Schmidt norm.
The index set need not be countable.
-/

open ContinuousLinearMap Real
variable {H ι : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
    {T : H →L[ℂ] H} (hT : T.IsPositive)


lemma upper_opNorm (S : H →L[ℂ] H) (b : HilbertBasis ι ℂ H)
    {B : ℝ} (hb : HasSum (fun i => ‖S (b i)‖^2) B) :
    ‖S‖ ≤ √B := by
  rw [← adjoint.norm_map S]
  apply ContinuousLinearMap.opNorm_le_bound _ (sqrt_nonneg _)
  intro y
  have h := Excitation.parseval (adjoint S y) b
  have le : ‖adjoint S y‖^2 ≤ B*‖y‖^2 := by
    apply hasSum_le _ h (hb.mul_right _)
    intro i
    rw [adjoint_inner_left,mul_comm,← mul_pow]
    exact pow_le_pow_left₀ (norm_nonneg _) (norm_inner_le_norm _ _) _
  have hB : 0 ≤ B := hasSum_le (fun i => sq_nonneg _) hasSum_zero hb
  exact (sq_le_sq₀ (norm_nonneg _) (by positivity)).mp (by rwa [mul_pow,sq_sqrt hB])

variable (T : H →L[ℂ] H) (b : HilbertBasis ι ℂ H)

def part (s : Finset ι) : H →L[ℂ] H :=
  ∑ i ∈ s, (innerSL ℂ (b i)).smulRight (T (b i))

omit [CompleteSpace H] in
lemma compact_part (s : Finset ι) : IsCompactOperator (part T b s) := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    rw [part,Finset.sum_empty]
    exact isCompactOperator_zero
  | @insert i s hi ih =>
    have h : IsCompactOperator ((innerSL ℂ (b i)).smulRight (T (b i))) := by
      apply (isCompactOperator_iff_image_closedBall_subset_compact _ one_pos).mpr
      refine ⟨(fun z : ℂ => z • T (b i)) '' Metric.closedBall 0 1,
        (isCompact_closedBall _ _).image (continuous_id.smul continuous_const),?_⟩
      rintro _ ⟨x,hx,rfl⟩
      refine ⟨inner ℂ (b i) x,?_,rfl⟩
      rw [Metric.mem_closedBall,dist_zero_right] at hx ⊢
      exact (norm_inner_le_norm _ _).trans (by rwa [b.orthonormal.norm_eq_one,one_mul])
    rw [part,Finset.sum_insert hi]
    exact h.add ih

omit [CompleteSpace H] in
lemma part_basis (s : Finset ι) [DecidableEq ι] (i : ι) :
    part T b s (b i) = if i ∈ s then T (b i) else 0 := by
  simp only [part,ContinuousLinearMap.sum_apply,ContinuousLinearMap.smulRight_apply,
    innerSL_apply,orthonormal_iff_ite.mp b.orthonormal,ite_smul,one_smul,zero_smul]
  rw [Finset.sum_ite_eq']

lemma remainder {B : ℝ} (hb : HasSum (fun i => ‖T (b i)‖^2) B) (s : Finset ι) :
    ‖T - part T b s‖ ≤ √(B-∑ i ∈ s, ‖T (b i)‖^2) := by
  classical
  let f := fun i => if i ∈ s then ‖T (b i)‖^2 else 0
  have h : HasSum f (∑ i ∈ s, ‖T (b i)‖^2) := by
    have he : ∑ i ∈ s, f i = ∑ i ∈ s, ‖T (b i)‖^2 :=
      Finset.sum_congr rfl fun i hi => if_pos hi
    rw [← he]
    exact hasSum_sum_of_ne_finset_zero (fun i hi => if_neg hi)
  apply upper_opNorm _ b
  apply (hb.sub h).congr_fun
  intro i
  by_cases hi : i ∈ s <;> simp [part_basis,f,hi]

theorem compact_of_trace (pos : T.IsPositive)
    (tr : Summable (fun i => inner ℂ (b i) (T (b i)))) : IsCompactOperator T := by
  have hb := (columns_summable pos b tr).hasSum
  apply isCompactOperator_of_tendsto (F := part T b) (l := atTop) _
    (Eventually.of_forall (compact_part T b))
  rw [Metric.tendsto_nhds]
  intro ε hε
  have h := ((tendsto_const_nhds (x := ∑' i, ‖T (b i)‖^2)).sub (show Tendsto _ _ _ from hb)).sqrt
  rw [sub_self,sqrt_zero] at h
  filter_upwards [h.eventually (gt_mem_nhds hε)] with s hs
  rw [dist_comm,dist_eq_norm]
  exact (remainder T b hb s).trans_lt hs

end Density

end SymmetryOrder

end
