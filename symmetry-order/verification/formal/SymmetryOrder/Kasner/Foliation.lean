import SymmetryOrder.Rate.ClosedTotal

noncomputable section

open Real Set

namespace SymmetryOrder.Kasner.Graph

/-!
# The periodic graph sweep

For fixed x its lift is strictly increasing and covers one entire
period. Both endpoints are regular and identified on the torus.
-/

def h (v : ℝ) := (1-cos v)/2
def lift (x v : ℝ) := v+h v*sin x
def slope (x v : ℝ) := h v*cos x

theorem bounds (v : ℝ) : 0 ≤ h v ∧ h v ≤ 1 := by
  unfold h
  constructor <;> linarith only [cos_le_one v,neg_one_le_cos v]

theorem start : h 0 = 0 := by norm_num [h]
theorem middle : h π = 1 := by norm_num [h]
theorem last : h (2*π) = 0 := by norm_num [h]

theorem dx (x v : ℝ) : HasDerivAt (fun z => lift z v) (slope x v) x :=
  ((Real.hasDerivAt_sin x).const_mul (h v)).const_add v

theorem dv (x v : ℝ) :
    HasDerivAt (lift x) (1+(sin v/2)*sin x) v ∧ 1/2 ≤ 1+(sin v/2)*sin x := by
  have he := (hasDerivAt_id' v).add
    ((((Real.hasDerivAt_cos v).const_sub 1).div_const 2).mul_const (sin x))
  rw [neg_neg] at he
  refine ⟨he,?_⟩
  have h₁ := abs_mul (sin v) (sin x)
  have h₂ : |sin v * sin x| ≤ 1 := by
    rw [h₁]
    simpa only [one_mul] using mul_le_mul (abs_sin_le_one v) (abs_sin_le_one x)
      (abs_nonneg _) zero_le_one
  linarith only [(abs_le.mp h₂).1]

theorem periodic (x v : ℝ) :
    lift x (v+2*π) = lift x v+2*π ∧ lift (x+2*π) v = lift x v := by
  simp [lift,h]
  ring

theorem covers (x : ℝ) :
    ∀ z ∈ Icc 0 (2*π), ∃! v, v ∈ Icc 0 (2*π) ∧ lift x v = z := by
  have h0 : 0 ≤ 2*π := by positivity
  have c : ContinuousOn (lift x) (Icc 0 (2*π)) :=
    (continuous_iff_continuousAt.mpr fun v => (dv x v).1.continuousAt).continuousOn
  have m : StrictMonoOn (lift x) (Icc 0 (2*π)) := by
    apply strictMonoOn_of_deriv_pos (convex_Icc _ _) c
    intro v _
    rw [(dv x v).1.deriv]
    linarith only [(dv x v).2]
  have a := c.surjOn_Icc (left_mem_Icc.mpr h0) (right_mem_Icc.mpr h0)
  rw [show lift x 0 = 0 by simp [lift,start],show lift x (2*π) = 2*π by simp [lift,last]] at a
  intro z hz
  obtain ⟨v,hv,he⟩ := a hz
  exact ⟨v,⟨hv,he⟩,fun y hy => m.injOn hy.1 hv (hy.2.trans he.symm)⟩

def level (y v : ℝ) := y * h v ^ 2

theorem nonneg {y : ℝ} (hy : 0 ≤ y) (v : ℝ) : 0 ≤ level y v :=
  mul_nonneg hy (sq_nonneg _)

theorem rise {y : ℝ} (hy : 0 ≤ y) : MonotoneOn (level y) (Icc 0 π) := by
  intro x hx z hz e
  apply mul_le_mul_of_nonneg_left _ hy
  exact pow_le_pow_left₀ (bounds x).1
    (div_le_div_of_nonneg_right (sub_le_sub_left (antitoneOn_cos hx hz e) _) (by norm_num)) _

theorem fall {y : ℝ} (hy : 0 ≤ y) : AntitoneOn (level y) (Icc π (2*π)) := by
  intro x hx z hz e
  have g (u : ℝ) (hu : u ∈ Icc π (2*π)) : 2*π-u ∈ Icc 0 π :=
    ⟨by linarith only [hu.2],by linarith only [hu.1]⟩
  have a := rise hy (g z hz) (g x hx) (by linarith only [e])
  simpa only [level,h,cos_two_pi_sub] using a

end SymmetryOrder.Kasner.Graph
