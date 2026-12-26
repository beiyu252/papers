import SymmetryOrder.Quantum.UnitaryAction

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Density.HS

/-!
# Strong continuity of conjugation

Testing against finitely many columns is continuous. Uniform convergence
gives all inner products. Together with the fixed norm this gives strong
continuity, with no assumption of operator-norm continuity on the group.
-/

open Levels.State Excitation
variable {J H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
    (b : HilbertBasis J ℂ H) (X : Columns J H)

variable {G : Type*} [TopologicalSpace G] (U : G → H ≃ₗᵢ[ℂ] H)
    (hU : ∀ v, Continuous fun g => U g v)
include hU

omit [CompleteSpace H] in
lemma inverse_continuous (v : H) : Continuous fun g => (U g).symm v := by
  apply continuous_iff_continuousAt.mpr
  intro a
  apply tendsto_iff_dist_tendsto_zero.mpr
  have h := (continuous_const.dist (hU ((U a).symm v)) :
    Continuous (fun g => dist v (U g ((U a).symm v)))).tendsto a
  simp only [LinearIsometryEquiv.apply_symm_apply,dist_self] at h
  apply h.congr'
  filter_upwards with g
  rw [← (U g).isometry.dist_eq ((U g).symm v) ((U a).symm v),
    LinearIsometryEquiv.apply_symm_apply]

omit [CompleteSpace H] in
lemma moving {z : G → H} (hz : Continuous z) :
    Continuous fun g => U g (z g) := by
  apply continuous_iff_continuousAt.mpr
  intro a
  apply tendsto_iff_dist_tendsto_zero.mpr
  have h := (tendsto_iff_dist_tendsto_zero.mp (hz.tendsto a)).add
    (tendsto_iff_dist_tendsto_zero.mp ((hU (z a)).tendsto a))
  rw [zero_add] at h
  refine squeeze_zero (fun g => dist_nonneg) (fun g => ?_) h
  simpa only [(U g).isometry.dist_eq] using
    dist_triangle (U g (z g)) (U g (z a)) (U a (z a))

theorem entry (i : J) : Continuous fun g => V b (U g) X i :=
  moving U hU ((operator b X).continuous.comp (inverse_continuous U hU (b i)))

theorem weak (Y : Columns J H) : Continuous fun g => inner ℂ Y (V b (U g) X) := by
  classical
  let z : Finset J → Columns J H := fun s => ∑ i ∈ s, lp.single 2 i (Y i)
  have hz : Tendsto z atTop (𝓝 Y) := lp.hasSum_single (by norm_num) Y
  let f := fun (s : Finset J) (g : G) => inner ℂ (z s) (V b (U g) X)
  have hf (s) : Continuous (f s) := by
    simp only [f,z,sum_inner,lp.inner_single_left]
    exact continuous_finset_sum s fun i _ => continuous_const.inner (entry b X U hU i)
  have hc : TendstoUniformly f (fun g => inner ℂ Y (V b (U g) X)) atTop := by
    rw [Metric.tendstoUniformly_iff]
    intro ε hε
    have ht := (tendsto_iff_dist_tendsto_zero.mp hz).mul_const ‖X‖
    rw [zero_mul] at ht
    filter_upwards [ht.eventually (gt_mem_nhds hε)] with s hs g
    rw [dist_eq_norm,show f s g = inner ℂ (z s) (V b (U g) X) from rfl,
      ← inner_sub_left]
    apply (norm_inner_le_norm _ _).trans_lt
    rw [(V b (U g)).norm_map,← dist_eq_norm,dist_comm]
    exact hs
  exact hc.continuous (Eventually.of_forall hf)

theorem strong : Continuous fun g => V b (U g) X := by
  apply continuous_iff_continuousAt.mpr
  intro a
  apply tendsto_iff_dist_tendsto_zero.mpr
  let F := fun g => V b (U g) X
  have hn : Continuous (fun g => dist (F g) (F a)^2) := by
    simp_rw [dist_comm (F _) (F a)]
    simp only [dist_eq_norm,norm_sub_sq (𝕜 := ℂ),F,LinearIsometry.norm_map]
    exact (continuous_const.sub (continuous_const.mul
      (Complex.continuous_re.comp (weak b X U hU (F a))))).add continuous_const
  have ht := (hn.tendsto a).sqrt
  simpa only [Real.sqrt_sq dist_nonneg,dist_self,zero_pow (by decide : 2 ≠ 0),Real.sqrt_zero] using ht

end Density.HS

end SymmetryOrder

end
