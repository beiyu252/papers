import SymmetryOrder.Rate.Moment

noncomputable section

open Set Filter
open scoped RealInnerProductSpace Topology

namespace SymmetryOrder.Rate.Representation

/-!
# A dense domain with no uniform operator norm

The optimal contrast is a domain vector. Only at that vector do
we require a representative of the composed adjoint. The finite
scale estimate follows by completing two squares.
-/

variable {A E : Type*} [AddCommGroup A] [Module ℝ A] [NormedAddCommGroup E]
    [InnerProductSpace ℝ E] {P : Experiment A} (R : Representation P E)
    (X : A →ₗ[ℝ] A) {b : A} {h : E} (hd : R.j b = R.d)
    (ha : ∀ a, inner ℝ (R.j (X b)) (R.j (X a)) = inner ℝ h (R.j a))

include hd ha

theorem complete_squares (l : ℝ) (a : A) :
    2*R.loss X l a - l^2*‖R.j (X b)‖^2 + l^4*‖h‖^2 =
    ‖R.d-R.j a-l^2 • h‖^2+l^2*‖R.j (X b)-R.j (X a)‖^2 := by
  have e := ha b
  rw [hd,real_inner_self_eq_norm_sq] at e
  rw [loss,norm_sub_sq_real (R.d-R.j a),norm_sub_sq_real (R.j (X b)),
    norm_smul,Real.norm_eq_abs,abs_of_nonneg (sq_nonneg l),
    real_inner_smul_right,real_inner_comm h,inner_sub_right,ha,e]
  ring

theorem domain_bound {l : ℝ} (hl : l ≠ 0) :
    ‖R.j (X b)‖^2/2-l^2*‖h‖^2/2 ≤ sample P X l ∧ sample P X l ≤ ‖R.j (X b)‖^2/2 := by
  have hp := sq_pos_of_ne_zero hl
  rw [sample,le_div_iff₀ hp,div_le_iff₀ hp]
  constructor
  · apply R.lower
    intro a
    have he := R.complete_squares X hd ha l a
    linarith only [he,sq_nonneg ‖R.d-R.j a-l^2 • h‖,
      mul_nonneg (sq_nonneg l) (sq_nonneg ‖R.j (X b)-R.j (X a)‖)]
  · have e := R.upper X l b
    rw [loss,hd,sub_self,norm_zero] at e
    linarith

theorem domain_limit :
    Tendsto (sample P X) (𝓝[≠] 0) (𝓝 (‖R.j (X b)‖^2/2)) := by
  let f (l : ℝ) := ‖R.j (X b)‖^2/2-l^2*‖h‖^2/2
  have hc : ContinuousAt f 0 := by unfold f; fun_prop
  have hf : Tendsto f (𝓝[≠] 0) (𝓝 (‖R.j (X b)‖^2/2)) := by
    simpa [f] using hc.continuousWithinAt (s := {0}ᶜ) |>.tendsto
  apply tendsto_of_tendsto_of_tendsto_of_le_of_le' hf tendsto_const_nhds
  · filter_upwards [self_mem_nhdsWithin] with l hl using (R.domain_bound X hd ha hl).1
  · filter_upwards [self_mem_nhdsWithin] with l hl using (R.domain_bound X hd ha hl).2

end SymmetryOrder.Rate.Representation
