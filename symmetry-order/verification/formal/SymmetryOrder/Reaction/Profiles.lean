import SymmetryOrder.Reaction.TailTest

noncomputable section

open Real Filter Topology Set

namespace SymmetryOrder.Reaction.Tail

open Intrinsic Intrinsic.Spherical Intrinsic.Spherical.Dust Cloud

/-!
# Two everywhere occupied noncompact geometries
-/

def wide : Profile where
  f x := x
  d _ := 1
  centre := rfl
  derivative x _ := hasDerivAt_id' x
  regular _ _ := differentiableAt_const _
  inc _ _ := one_pos
  pos _ h := h

theorem smooth (x : ℝ) : HasDerivAt (fun y => y/√(1+y^2)) (1/(√(1+x^2))^3) x := by
  have h : 0 < 1+x^2 := by positivity
  have g := Real.sqrt_pos.mpr h
  have a := (((hasDerivAt_id' x).pow 2).const_add 1).sqrt h.ne'
  convert (hasDerivAt_id' x).div a g.ne' using 1
  norm_num
  field_simp
  nlinarith [sq_sqrt h.le]

def thin : Profile where
  f x := x/√(1+x^2)
  d x := 1/(√(1+x^2))^3
  centre := by simp
  derivative x _ := smooth x
  regular x _ := by
    have h : 0 < 1+x^2 := by positivity
    exact (differentiableAt_const _).div
      (((((hasDerivAt_id' x).pow 2).const_add 1).sqrt h.ne').pow 3).differentiableAt
      (pow_ne_zero 3 (Real.sqrt_pos.mpr h).ne')
  inc _ _ := by positivity
  pos _ h := by positivity

theorem thin_eq {x : ℝ} (hx : 0 < x) : (√((x⁻¹)^2+1))⁻¹ = thin.f x := by
  have a : (x⁻¹)^2+1 = (1+x^2)/x^2 := by field_simp
  rw [a,Real.sqrt_div (by positivity),Real.sqrt_sq hx.le,inv_div]
  rfl

theorem finite_profile : Tendsto thin.f atTop (𝓝 1) := by
  have b : Tendsto (fun x : ℝ => (x⁻¹)^2+1) atTop (𝓝 1) := by
    simpa only [zero_pow (by decide : 2 ≠ 0),zero_add] using
      ((tendsto_inv_atTop_zero (𝕜 := ℝ)).pow 2).add_const 1
  have q := b.sqrt
  rw [Real.sqrt_one] at q
  have a := q.inv₀ one_ne_zero
  rw [inv_one] at a
  exact a.congr' ((eventually_gt_atTop (0:ℝ)).mono (fun _ h => thin_eq h))

namespace Profile

variable (P : Profile) {c t G : ℝ} (h : 0 < time c t)

theorem increasing : MonotoneOn P.f (Ioi 0) := by
  refine monotoneOn_of_hasDerivWithinAt_nonneg (f' := P.d) (convex_Ioi _)
    (fun x hx => (P.derivative x (mem_Ioi.mp hx).le).continuousAt.continuousWithinAt) ?_ ?_
  · exact fun x hx => (P.derivative x (mem_Ioi.mp (interior_subset hx)).le).hasDerivWithinAt
  exact fun x hx => (P.inc x (interior_subset hx)).le

theorem unbounded (s : ℝ) : Tendsto (P.radius s) atTop atTop := by
  have r : Tendsto (root s) atTop atTop :=
    (tendsto_rpow_atTop (by norm_num : (0:ℝ) < 1/3)).comp
      (tendsto_atTop_add_const_left _ _ (tendsto_pow_atTop (by decide)))
  have a := ((tendsto_pow_atTop (by decide : 2 ≠ 0)).comp r).const_mul_atTop (P.pos 1 one_pos)
  refine tendsto_atTop_mono' _ ?_ a
  filter_upwards [eventually_gt_atTop (1:ℝ)] with x hx
  exact mul_le_mul_of_nonneg_right (P.increasing (mem_Ioi.mpr one_pos) (mem_Ioi.mpr (one_pos.trans hx)) hx.le)
    (sq_nonneg _)

include h in
theorem read_limit {L : ℝ} (m : Tendsto (P.mass c G) atTop (𝓝 L)) (g : 0 < G) :
    P.integrable c t G ∧ (P.model c).energy G t = L := by
  apply Tail.finite _ (P.active h).1 g
  refine m.congr' ?_
  filter_upwards [eventually_gt_atTop (0:ℝ)] with x hx
  exact (P.enclosed h hx G).symm

end Profile

variable {c t G : ℝ} (h : 0 < time c t) (w : 0 < c) (g : 0 < G)

include h g

theorem finite_mass :
    thin.integrable c t G ∧ (thin.model c).energy G t = c^2*2/(9*G) := by
  refine thin.read_limit h ?_ g
  have e := ((finite_profile.pow 3).const_mul (c^2*2)).div_const (9*G)
  simpa only [one_pow,mul_one] using e

include w in
theorem divergent :
    Tendsto (((wide.model c).slice t).value G) atTop atTop ∧ ¬wide.integrable c t G := by
  have a : Tendsto (wide.mass c G) atTop atTop :=
    ((tendsto_pow_atTop (by decide : 3 ≠ 0)).const_mul_atTop
      (show 0 < c^2*2 by positivity)).atTop_div_const (show 0 < 9*G by positivity)
  have r : Tendsto (((wide.model c).slice t).value G) atTop atTop := by
    refine a.congr' ?_
    filter_upwards [eventually_gt_atTop (0:ℝ)] with x hx
    exact (wide.enclosed h hx G).symm
  exact ⟨r,infinite _ (wide.active h).1 r⟩

end SymmetryOrder.Reaction.Tail
