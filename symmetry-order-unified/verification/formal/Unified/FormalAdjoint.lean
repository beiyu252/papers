import Unified.TraceDivergence

/-! The Einstein operator is formally self-adjoint in the trace-reversed
pairing. A compact change by a field equation vanishes on every solution. -/
noncomputable section
namespace Unified.Einstein
open Finset

variable {E : Type*} [AddCommGroup E] [Module ℝ E] {d : Axis → E →ₗ[ℝ] E}
  (B : Testing d)

theorem box_pair {x : E} (hx : x ∈ B.tests) (y : E) :
    B.pair (box d x) y = B.pair x (box d y) := by
  simp only [box,map_sum,LinearMap.sum_apply,map_smul,LinearMap.smul_apply]
  refine sum_congr rfl fun i _ => ?_
  rw [B.parts i _ (B.stable i x hx),B.parts i _ hx,neg_neg]

theorem box_trace (h : TensorField E) :
    contraction (boxTwo d h) = box d (contraction h) := by
  simp only [contraction,boxTwo,box,map_sum,map_smul,smul_sum]
  rw [sum_comm]
  refine sum_congr rfl fun i _ => sum_congr rfl fun j _ => ?_
  rw [smul_comm]

theorem tensor_box_pair {f : TensorField E} (hf : TestTensor B f) (h : TensorField E) :
    probe B (boxTwo d f) h = probe B f (boxTwo d h) := by
  have v : contraction f ∈ B.tests :=
    B.tests.sum_mem fun i _ => B.tests.smul_mem (sign i) (hf i i)
  rw [probe,probe,box_trace,box_trace,box_pair B v]
  congr 1
  refine sum_congr rfl fun i _ => sum_congr rfl fun j _ => ?_
  rw [boxTwo,boxTwo,box_pair B (hf i j)]

theorem einstein_pair {f : TensorField E} (hf : TestTensor B f)
    (sf : SymmetricField f) {h : TensorField E} (sh : SymmetricField h) :
    probe B (einstein d f) h = probe B f (einstein d h) := by
  rw [einstein,einstein,probe_sub,probe_symm B f,probe_sub,
    probe_symm B (boxTwo _ h),probe_symm B (gauge _ (transverse _ h)),
    tensor_box_pair B hf,gauge_adjoint B hf sf,gauge_dual B (divergence_test B hf) h sh,
    vect_symm B (transverse d h)]

theorem on_solutions (a : TensorField E) {f : TensorField E}
    (hf : TestTensor B f) (sf : SymmetricField f)
    {h : TensorField E} (sh : SymmetricField h) (sol : einstein d h = 0) :
    probe B (a - einstein d f) h = probe B a h := by
  rw [probe_sub,einstein_pair B hf sf sh,sol]
  simp [probe,plain,contraction]

end Unified.Einstein
