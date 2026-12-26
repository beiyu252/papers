import SymmetryOrder.Rate.Graph

noncomputable section

open Set Filter
open scoped RealInnerProductSpace Topology

namespace SymmetryOrder.Rate

/-!
# A second moment from a family of scales

The finite-resolution sandwich uses only an operator bound.
It does not diagonalize the rate, assume a maximizer in the raw
score space, or treat the rate as its classical mean.
-/

variable {A E : Type*} [AddCommGroup A] [Module ℝ A] [NormedAddCommGroup E]
    [InnerProductSpace ℝ E] {P : Experiment A}

structure Lift (R : Representation P E) (X : A →ₗ[ℝ] A) where
  op : E →L[ℝ] E
  intertwines : ∀ a, op (R.j a) = R.j (X a)

def sample (P : Experiment A) (X : A →ₗ[ℝ] A) (l : ℝ) := remainder P X l/l^2

namespace Lift

variable {R : Representation P E} {X : A →ₗ[ℝ] A} (T : Lift R X)

def moment := ‖T.op R.d‖^2/2

theorem test (l : ℝ) (x : E) :
    remainder P X l ≤ (‖R.d-x‖^2+l^2*‖T.op x‖^2)/2 := by
  have h : closure (Set.range R.j) ⊆
      {z : E | remainder P X l ≤ (‖R.d-z‖^2+l^2*‖T.op z‖^2)/2} := by
    apply closure_minimal _ (isClosed_le continuous_const (by fun_prop))
    rintro _ ⟨a,rfl⟩
    change remainder P X l ≤ (‖R.d-R.j a‖^2+l^2*‖T.op (R.j a)‖^2)/2
    rw [T.intertwines]
    exact R.upper X l a
  exact h (R.dense x)

theorem bound (l : ℝ) (x : E) :
    l^2*‖T.op R.d‖^2 ≤ (1+l^2*‖T.op‖^2)*(‖R.d-x‖^2+l^2*‖T.op x‖^2) := by
  have he : ‖T.op R.d‖ ≤ ‖T.op x‖ + ‖T.op‖*‖R.d-x‖ := by
    have h := T.op.le_opNorm (R.d-x)
    rw [map_sub] at h
    have e := norm_add_le (T.op R.d - T.op x) (T.op x)
    rw [sub_add_cancel] at e
    linarith only [e,h]
  have hsq := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (norm_nonneg _) he 2) (sq_nonneg l)
  linarith only [hsq,sq_nonneg (‖R.d-x‖-l^2*‖T.op‖*‖T.op x‖)]

theorem sandwich {l : ℝ} (hl : l ≠ 0) :
    T.moment/(1+l^2*‖T.op‖^2) ≤ sample P X l ∧ sample P X l ≤ T.moment := by
  have hp : 0 < l^2 := sq_pos_of_ne_zero hl
  have hd : 0 < 1+l^2*‖T.op‖^2 := by positivity
  unfold sample moment
  rw [le_div_iff₀ hp,div_le_iff₀ hp]
  constructor
  · apply R.lower
    intro a
    rw [Representation.loss,← T.intertwines]
    have hb := T.bound l (R.j a)
    field_simp
    linarith
  · have ht := T.test l R.d
    rw [sub_self,norm_zero] at ht
    linarith

theorem limit : Tendsto (sample P X) (𝓝[≠] (0:ℝ)) (𝓝 T.moment) := by
  have hc : ContinuousAt (fun l : ℝ => T.moment/(1+l^2*‖T.op‖^2)) 0 :=
    by fun_prop (disch := positivity)
  have h : Tendsto (fun l : ℝ => T.moment/(1+l^2*‖T.op‖^2)) (𝓝[≠] 0) (𝓝 T.moment) := by
    simpa using hc.continuousWithinAt (s := {0}ᶜ) |>.tendsto
  apply tendsto_of_tendsto_of_tendsto_of_le_of_le' h tendsto_const_nhds
  · filter_upwards [self_mem_nhdsWithin] with l hl using (T.sandwich hl).1
  · filter_upwards [self_mem_nhdsWithin] with l hl using (T.sandwich hl).2

end Lift

end SymmetryOrder.Rate
