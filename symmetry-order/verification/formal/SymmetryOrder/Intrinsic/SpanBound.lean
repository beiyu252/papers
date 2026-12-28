import SymmetryOrder.Intrinsic.Outgoing
import Mathlib.Analysis.InnerProductSpace.StarOrder
import Mathlib.LinearAlgebra.Finsupp.LSum
import Mathlib.Analysis.CStarAlgebra.ContinuousFunctionalCalculus.Order

noncomputable section

open scoped InnerProductSpace

namespace SymmetryOrder.Intrinsic.Exchange.Span

/-!
# A common bound independent of the number of amplitudes

Arbitrary finite linear combinations of range vectors suffice.
The estimate is obtained by adjoining a second operator whose
square completes X*X to a scalar. The system Hilbert space and
the indexing set are unrestricted.
-/

variable {I E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
    [CompleteSpace E] (K : I → Op E)

def Silent : Prop := ∀ i j, ∃ c : ℂ, ∀ u : Ray E, ⟪K i u,K j u⟫_ℂ = c

def mix (X : Op E) : (I →₀ E) →ₗ[ℂ] E :=
  Finsupp.lsum ℂ (fun i => (K i*X).toLinearMap)

omit [CompleteSpace E] in
theorem single (X : Op E) (i : I) (x : E) :
    mix K X (Finsupp.single i x) = K i (X x) := by
  rw [mix,Finsupp.lsum_single]
  rfl

omit [CompleteSpace E] in
theorem linear (X Y : Op E) (v : I →₀ E) :
    mix K (X+Y) v = mix K X v + mix K Y v := by
  induction v using Finsupp.induction_linear with
  | zero => simp
  | add _ _ p q => rw [map_add,map_add,map_add,p,q]; abel
  | single i x => rw [single,single,single,ContinuousLinearMap.add_apply,map_add]

omit [CompleteSpace E] in
theorem scale (b : ℝ) (v : I →₀ E) :
    mix K (b • (1:Op E)) v = (b:ℂ) • mix K 1 v := by
  induction v using Finsupp.induction_linear with
  | zero => simp
  | add _ _ p q => rw [map_add,map_add,p,q,smul_add]
  | single i x =>
    rw [single,single,ContinuousLinearMap.smul_apply,← Complex.coe_smul b,
      map_smul]

variable (h : Silent K)
include h

theorem scalar (i j : I) : ∃ z : ℂ, star (K i)*K j = z • (1:Op E) := by
  obtain ⟨z,hz⟩ := h i j
  refine ⟨z,(scalar_iff _ _ _).mpr ?_⟩
  intro x
  by_cases e : x = 0
  · simp [e]
  obtain ⟨u,r,rfl⟩ := rescale x e
  rw [map_smul,map_smul,inner_smul_left,inner_smul_right,inner_smul_left,inner_smul_right,
    hz,value]
  ring

theorem pair (X Y : Op E) (u v : I →₀ E) :
    ⟪mix K X u,mix K Y v⟫_ℂ = ⟪mix K 1 u,mix K (star X*Y) v⟫_ℂ := by
  induction u using Finsupp.induction_linear with
  | zero => simp
  | add _ _ p q => rw [map_add,map_add,inner_add_left,inner_add_left,p,q]
  | single i x =>
    induction v using Finsupp.induction_linear with
    | zero => simp
    | add _ _ p q => rw [map_add,map_add,inner_add_right,inner_add_right,p,q]
    | single j y =>
      obtain ⟨z,e⟩ := scalar K h i j
      simp only [single,ContinuousLinearMap.one_apply]
      rw [← product,← product (K i),e,ContinuousLinearMap.smul_apply,
        ContinuousLinearMap.smul_apply,ContinuousLinearMap.one_apply,ContinuousLinearMap.one_apply,
        inner_smul_right,inner_smul_right,product]

theorem bound (X : Op E) (u : I →₀ E) :
    ‖mix K X u‖ ≤ ‖X‖*‖mix K 1 u‖ := by
  have a : star X * X ≤ ‖X‖^2 • (1:Op E) := by
    simpa only [Algebra.algebraMap_eq_smul_one,CStarRing.norm_star_mul_self,pow_two]
      using (IsSelfAdjoint.star_mul_self X).le_algebraMap_norm_self
  obtain ⟨D,d⟩ := CStarAlgebra.nonneg_iff_eq_star_mul_self.mp (sub_nonneg.mpr a)
  have e := sub_eq_iff_eq_add.mp d
  have t : ⟪mix K D u,mix K D u⟫_ℂ + ⟪mix K X u,mix K X u⟫_ℂ =
      (‖X‖^2:ℝ) • ⟪mix K 1 u,mix K 1 u⟫_ℂ := by
    rw [pair K h D,pair K h X,← inner_add_right,← linear,← e,scale,inner_smul_right,
      Complex.real_smul]
  have w := congrArg Complex.re t
  rw [Complex.real_smul,Complex.mul_re,Complex.ofReal_re,Complex.ofReal_im,zero_mul,
    sub_zero,Complex.add_re,square,square,square] at w
  rw [← sq_le_sq₀ (norm_nonneg _) (by positivity),mul_pow]
  linarith [sq_nonneg ‖mix K D u‖]

end SymmetryOrder.Intrinsic.Exchange.Span
