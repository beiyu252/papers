import Unified.TracePair

/-! The constraint is equivalent to insensitivity to all pure gauges,
provided the scalar pairing separates test components. -/
noncomputable section
namespace Unified.Einstein
open Finset

variable {E : Type*} [AddCommGroup E] [Module ℝ E] {d : Axis → E →ₗ[ℝ] E}
  (B : Testing d)

def TestTensor (f : TensorField E) : Prop := ∀ i j, f i j ∈ B.tests

theorem divergence_test {f : TensorField E} (hf : TestTensor B f) (j : Axis) :
    transverse d f j ∈ B.tests := by
  exact B.tests.sum_mem fun i _ => B.tests.smul_mem (sign i) (B.stable i _ (hf i j))

theorem vect_divergence (f : TensorField E) (w : VectorField E) :
    vect B (transverse d f) w =
      ∑ i, ∑ j, sign i * sign j * B.pair (d i (f i j)) (w j) := by
  simp only [vect,transverse,map_sum,LinearMap.sum_apply,map_smul,LinearMap.smul_apply,
    smul_eq_mul,mul_sum]
  rw [sum_comm]
  refine sum_congr rfl fun i _ => sum_congr rfl fun j _ => ?_
  ring

theorem gauge_adjoint {f : TensorField E} (hf : TestTensor B f) (sym : SymmetricField f)
    (w : VectorField E) :
    probe B f (gauge d w) = -2 * vect B (transverse d f) w := by
  rw [probe_gauge B f sym,vect_divergence]
  have eq : ∑ i, ∑ j, sign i * sign j * B.pair (d i (f i j)) (w j) =
      -(∑ i, ∑ j, sign i * sign j * B.pair (f i j) (d i (w j))) := by
    simp only [← sum_neg_distrib]
    refine sum_congr rfl fun i _ => sum_congr rfl fun j _ => ?_
    rw [B.parts i _ (hf i j),mul_neg]
  rw [eq]
  ring

theorem gauge_dual {w : VectorField E} (hw : ∀ i, w i ∈ B.tests)
    (f : TensorField E) (sym : SymmetricField f) :
    probe B (gauge d w) f = -2 * vect B (transverse d f) w := by
  rw [probe_symm,probe_gauge B f sym,vect_divergence]
  have eq : ∑ i, ∑ j, sign i * sign j * B.pair (f i j) (d i (w j)) =
      -(∑ i, ∑ j, sign i * sign j * B.pair (d i (f i j)) (w j)) := by
    simp only [← sum_neg_distrib]
    refine sum_congr rfl fun i _ => sum_congr rfl fun j _ => ?_
    rw [B.symmetric (f i j),B.parts i _ (hw j),B.symmetric (w j),mul_neg]
  rw [eq]
  ring

theorem gauge_constraint {f : TensorField E} (hf : TestTensor B f) (sym : SymmetricField f)
    (sep : ∀ x ∈ B.tests, (∀ y, B.pair x y = 0) → x = 0) :
    (∀ w, probe B f (gauge d w) = 0) ↔ transverse d f = 0 := by
  constructor
  · intro h
    funext j
    refine sep _ (divergence_test B hf j) fun y => ?_
    let w : VectorField E := fun i => if i = j then y else 0
    have nz : sign j ≠ 0 := by unfold sign; split <;> norm_num
    have eq : vect B (transverse d f) w = sign j * B.pair (transverse d f j) y := by
      rw [vect,sum_eq_single j]
      · simp [w]
      · intro i _ hi
        simp [w,hi]
      · simp
    have z := h w
    rw [gauge_adjoint B hf sym,eq] at z
    exact (mul_eq_zero.mp ((mul_eq_zero.mp z).resolve_left (by norm_num))).resolve_left nz
  · intro he w
    rw [gauge_adjoint B hf sym,he]
    simp [vect]

end Unified.Einstein
