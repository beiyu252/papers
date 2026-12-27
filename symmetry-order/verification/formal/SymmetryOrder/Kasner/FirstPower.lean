import SymmetryOrder.Kasner.SmallSlope
import SymmetryOrder.Kasner.Limits

noncomputable section

open Real Set Filter Topology

namespace SymmetryOrder.Kasner.Powers

/-!
# Early-time exponent and coefficient
-/

variable (P : Powers)

theorem small_angle : Tendsto P.tilt (𝓝[>] 0) (𝓝[>] 0) := by
  apply tendsto_nhdsWithin_iff.mpr
  constructor
  · have h := Real.continuousAt_rpow_const 0 P.growth (.inr P.growth_pos.le)
    have e := tendsto_nhdsWithin_of_tendsto_nhds (s := Ioi 0) h.tendsto
    simpa only [Real.zero_rpow P.growth_pos.ne'] using e
  · filter_upwards [self_mem_nhdsWithin] with x hx using P.tilt_pos hx

theorem near :
    Tendsto (fun y => change P y/y) (𝓝[>] 0) (𝓝 ((4*P.r-P.p)/8)) := by
  have e := (Leaf.small_a.const_mul P.p).add (Leaf.small_b.const_mul (P.r-P.p))
  rw [show P.p*(3/8)+(P.r-P.p)*(1/2) = (4*P.r-P.p)/8 by ring] at e
  apply e.congr
  intro y
  unfold change
  ring

theorem early_limit (G : ℝ) :
    Tendsto (fun t : ℝ => P.energy G t * t^P.decay) (𝓝[>] 0)
      (𝓝 (P.factor G*((4*P.r-P.p)/8))) := by
  apply ((P.near.comp P.small_angle).const_mul (P.factor G)).congr'
  filter_upwards [self_mem_nhdsWithin] with x hx
  dsimp only [Function.comp_def]
  rw [← mul_div_assoc,← P.times G hx,mul_div_cancel_right₀ _ (P.tilt_pos hx).ne']

theorem early_pos {G : ℝ} (hg : 0 < G) : 0 < P.factor G*((4*P.r-P.p)/8) := by
  apply mul_pos (P.factor_pos hg)
  linarith only [P.order,P.pos]

end SymmetryOrder.Kasner.Powers
