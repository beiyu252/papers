import SymmetryOrder.Intrinsic.Angular

noncomputable section

open Set Real Filter Topology

namespace SymmetryOrder.Intrinsic.Balls

/-!
# The sharp price of reconciling two calibration regimes

All quantities are divided by the positive hemisphere mass. The
total mass M is arbitrary. Its small-ball constraint and its
hemisphere constraint push in opposite directions.
-/

def Fit (M δ : ℝ) : Prop := ∀ a ∈ range,
    (1-δ)*target a ≤ M*fraction a ∧ M*fraction a ≤ (1+δ)*target a

variable {M δ : ℝ}

theorem near (hM : 0 ≤ M) (f : Fit M δ) :
    1-δ ≤ M*(2/(3*π)) := by
  have near0 : ∀ᶠ x : ℝ in 𝓝[>] 0, x ∈ range :=
    Ioc_mem_nhdsGT (by positivity : (0:ℝ) < π/2)
  have h : ∀ᶠ x : ℝ in 𝓝[>] 0, (1-δ)*cos x ≤ M*(2/(3*π)) := by
    filter_upwards [near0] with x hx
    have a := mul_le_mul_of_nonneg_left (f x hx).1
      (cos_nonneg_of_mem_Icc (show x ∈ Icc (-(π/2)) (π/2) by
        exact ⟨le_trans (by linarith [pi_pos]) hx.1.le,hx.2⟩))
    have b := mul_le_mul_of_nonneg_left (sandwich hx).1 hM
    apply le_of_mul_le_mul_right _ (pos hx)
    linarith only [a,b]
  have lim : Tendsto (fun x => (1-δ)*cos x) (𝓝[>] 0) (𝓝 ((1-δ)*cos 0)) :=
    (show Continuous (fun x => (1-δ)*cos x) by fun_prop).continuousWithinAt
  simpa only [cos_zero,mul_one] using le_of_tendsto lim h

theorem interval (hM : 0 ≤ M) (f : Fit M δ) :
    (3*π/2)*(1-δ) ≤ M ∧ M ≤ 2*(1+δ) := by
  have a := near hM f
  rw [← mul_div_assoc,le_div_iff₀ (by positivity)] at a
  have b := (f _ hemisphere).2
  rw [equator,half] at b
  constructor <;> linarith only [a,b]

theorem necessary (hM : 0 ≤ M) (f : Fit M δ) : optimum ≤ δ := by
  obtain ⟨a,b⟩ := interval hM f
  rw [optimum,div_le_iff₀ (by positivity)]
  linarith only [a,b]

theorem scale_pos : 0 < scale := by unfold scale; positivity

theorem sufficient : Fit scale optimum := by
  intro a ha
  have x : 1-optimum = scale*(2/(3*π)) := by unfold optimum scale; field_simp; ring
  have y : 1+optimum = scale*(1/2) := by unfold optimum scale; field_simp; ring
  rw [x,y,mul_assoc,mul_assoc scale (1/2:ℝ)]
  exact ⟨mul_le_mul_of_nonneg_left (sandwich ha).2 scale_pos.le,
    mul_le_mul_of_nonneg_left (upper ha) scale_pos.le⟩

theorem rigidity (hM : 0 ≤ M) (f : Fit M optimum) : M = scale := by
  obtain ⟨a,b⟩ := interval hM f
  have x : 3*π/2*(1-optimum) = scale := by unfold optimum scale; field_simp; ring
  have y : 2*(1+optimum) = scale := by unfold optimum scale; field_simp; ring
  exact le_antisymm (b.trans_eq y) (x.symm.trans_le a)

end SymmetryOrder.Intrinsic.Balls
