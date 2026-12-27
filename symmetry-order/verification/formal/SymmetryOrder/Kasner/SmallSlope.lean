import SymmetryOrder.Kasner.IntegralBounds
import SymmetryOrder.Kasner.Endpoints

noncomputable section

open Real Set Filter Topology

namespace SymmetryOrder.Kasner.Leaf

/-!
# Leading terms at small physical slope, without differentiating an integral
-/

theorem small_f : Tendsto F (𝓝[>] 0) (𝓝 1) := by
  have e : Tendsto (fun x : ℝ => 1+x) (𝓝[>] 0) (𝓝 1) := by
    have a : ContinuousAt (fun x : ℝ => 1+x) 0 := continuousAt_const.add continuousAt_id
    simpa only [add_zero] using tendsto_nhdsWithin_of_tendsto_nhds (s := Ioi 0) a.tendsto
  apply tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds e
  · filter_upwards [self_mem_nhdsWithin] with x hx using lower (le_of_lt hx)
  · filter_upwards [self_mem_nhdsWithin] with x hx using (near (le_of_lt hx)).1

theorem small_j : Tendsto J (𝓝[>] 0) (𝓝 (1/2)) := by
  have e : Tendsto (fun x : ℝ => J 0/(1+x)) (𝓝[>] 0) (𝓝 (1/2)) := by
    have a : ContinuousAt (fun x : ℝ => J 0/(1+x)) 0 :=
      continuousAt_const.div (continuousAt_const.add continuousAt_id) (by norm_num)
    simpa [jzero] using tendsto_nhdsWithin_of_tendsto_nhds (s := Ioi 0) a.tendsto
  apply tendsto_of_tendsto_of_tendsto_of_le_of_le' e tendsto_const_nhds
  · filter_upwards [self_mem_nhdsWithin] with x hx using (near (le_of_lt hx)).2.1
  · filter_upwards [self_mem_nhdsWithin] with x hx
    exact (near (le_of_lt hx)).2.2.trans_eq jzero

theorem small_a : Tendsto (fun y => A y / y) (𝓝[>] 0) (𝓝 (3/8)) := by
  have h : Tendsto slope (𝓝[>] 0) (𝓝 (3/8)) := by
    have e := (((tendsto_const_nhds (x := (3:ℝ))).mul small_f.sqrt).mul small_j).div_const 4
    norm_num at e
    exact e
  apply tendsto_of_tendsto_of_tendsto_of_le_of_le' h tendsto_const_nhds
  · filter_upwards [self_mem_nhdsWithin] with x hx
    have h₁ := tangent (y := 0) le_rfl (le_of_lt hx)
    rw [azero] at h₁
    exact (le_div_iff₀ hx).mpr (by linarith only [h₁])
  · filter_upwards [self_mem_nhdsWithin] with x hx
    have h₂ := tangent (z := 0) (le_of_lt hx) le_rfl
    rw [azero,slope,zero,jzero,sqrt_one] at h₂
    exact (div_le_iff₀ hx).mpr (by linarith only [h₂])

theorem small_b : Tendsto (fun y => B y / y) (𝓝[>] 0) (𝓝 (1/2)) := by
  have e := small_f.sqrt.mul small_j
  rw [sqrt_one,one_mul] at e
  apply e.congr'
  filter_upwards [self_mem_nhdsWithin] with x hx
  have h : 0 < x := hx
  dsimp only [B]
  field_simp

end SymmetryOrder.Kasner.Leaf
