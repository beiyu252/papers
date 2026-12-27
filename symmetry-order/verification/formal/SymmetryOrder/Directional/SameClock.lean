import SymmetryOrder.Directional.ProperTime
import SymmetryOrder.Directional.Unbounded
import SymmetryOrder.Directional.Ensemble

noncomputable section

open Real Set Filter Topology

namespace SymmetryOrder.Directional.Taub

open Berger

/-!
# Opposite shear events on one proper-time interval

The positive continuation of the lapse is used only to define
an invertible local time coordinate. The field equations are
evaluated where this continuation equals the physical lapse.
-/

def seed (r : ℝ) : Orbit :=
  ⟨a (length r),b (length r) (parameter r),U (length r) (parameter r),
    V (length r) (parameter r)⟩

theorem calibrated {r : ℝ} (hr : r ≠ 0) :
    ∃ v : Orbit, v.snapshot 0 = (1,1,r,transverse r) ∧
      ∀ᶠ t in 𝓝 (0:ℝ), At v.a v.b v.U v.V 1 0 t := by
  let μ := parameter r
  let L := length r
  have hl : 0 < L := one_div_pos.mpr (sqrt_pos.mpr (positive _))
  have hf : 0 < f μ r := (region hr).symm ▸ div_pos (positive r) (by norm_num)
  have hq : 0 < q μ r := sqrt_pos.mpr hf
  let δ := q μ r / 2
  have hd : 0 < δ := half_pos hq
  let n := fun s => L/(2*max (q μ s) δ)
  have pn (s : ℝ) : 0 < max (q μ s) δ := lt_of_lt_of_le hd (le_max_right _ _)
  have cq : Continuous (q μ) :=
    (continuous_iff_continuousAt.mpr fun s => (first μ s).continuousAt).sqrt
  have cn : Continuous n := continuous_const.div
    (continuous_const.mul (cq.max continuous_const))
    (fun t => (mul_pos two_pos (pn t)).ne')
  have e : ∀ᶠ t in 𝓝 r, At (seed r).a (seed r).b (seed r).U (seed r).V (n t) 0 t := by
    filter_upwards [(open_region μ).mem_nhds hf,cq.continuousAt.eventually
      (lt_mem_nhds (half_lt_self hq))] with t ht hq'
    change δ < q μ t at hq'
    have he : n t = N L μ t := by unfold n N;rw [max_eq_left hq'.le]
    rw [he]
    exact vacuum hl ht
  obtain ⟨k,hk,sol⟩ := Orbit.synchronize cn (fun t => div_pos hl (mul_pos two_pos (pn t)))
    (seed r) e
  refine ⟨(seed r).pull k,?_,sol⟩
  simp only [Orbit.snapshot,Orbit.pull,Function.comp_apply,hk,seed]
  obtain ⟨_,ha,hb,hu,hv⟩ := event hr
  rw [ha,hb,hu,hv]

def label (r : ℝ) (x : Bool) := if x then -1/r else r

theorem apart {r : ℝ} (hr : r ≠ 0) : Function.Injective (label r) := by
  have h : r ≠ -1/r := by
    intro e
    have m := (eq_div_iff hr).mp e
    nlinarith [sq_nonneg r]
  intro x y e
  cases x <;> cases y
  · rfl
  · exact (h e).elim
  · exact (h e.symm).elim
  · rfl

end SymmetryOrder.Directional.Taub
