import SymmetryOrder.Intrinsic.DustSpace

noncomputable section

open Set Real Filter Topology MeasureTheory
open scoped ENNReal

namespace SymmetryOrder.Intrinsic.Spherical.Dust

open Prediction Rate
open Directional.Berger Index

/-!
# A whole noncompact example with a constant positive measured mass

The material density goes to zero at the interface. Every exterior
shell has increasing angular scale and decreasing radial scale.
The interior is measured by the same two-bias survey.
-/

variable {t x : ℝ} (h : 0 < t)
include h

theorem regular : (system.slice t).centre := by
  have j : R t 0 = 0 := by simp [R,shape,poly]
  have a : Tendsto (R t) (𝓝[>] 0) (𝓝 0) := by
    simpa only [j] using ((dx_R h 0).continuousAt.continuousWithinAt
      (s := Ioi 0)).tendsto
  have c := ((dx_U h 0).continuousAt.continuousWithinAt (s := Ioi 0)).tendsto
  refine ⟨j,a,?_,?_⟩
  · simpa only [zero_mul] using a.mul c
  change Tendsto (fun x => R t x*B t x) (𝓝[>] 0) (𝓝 1)
  refine tendsto_const_nhds.congr' ?_
  filter_upwards [self_mem_nhdsWithin] with x hx
  exact (mul_inv_cancel₀ (geometry h (mem_Ioi.mp hx)).1.ne').symm

theorem active : system.active t :=
  ⟨⟨regular h,fun _ p => position h p,fun _ p => interior h p⟩,fun _ p => proper_time h p⟩

theorem outer : (system.slice t).surrounding 1 :=
  ⟨one_pos,fun _ p => vacuum h (one_pos.trans p) p⟩

theorem isolated : system.isolated t :=
  ⟨1,(lt_mem_nhds h).mono (fun _ p => outer p)⟩

theorem moving (p : 1 < x) :
    0 < U t x ∧ H t x = -U t x/2 ∧ (jet t x 0).round ≠ 0 := by
  have a := (positive h x).2
  have e := source h (one_pos.trans p)
  rw [exterior t p] at e
  refine ⟨a,?_,?_⟩
  · apply mul_right_cancel₀ a.ne'
    linarith
  rw [(flat t x 0).2.1]
  positivity

theorem shell_value (k : 0 < x) (G : ℝ) :
    (system.slice t).value G x = 2*(shape x)^3/(9*G) := by
  have p := (geometry h k).1
  have d : (jet t x 0).l = 1/(R t x)^2 := rfl
  change Jet.mass G (R t x) (R t x*(jet t x 0).u) (R t x*(jet t x 0).b) = _
  rw [(jet t x 0).form p d,(flat t x 0).2.1,R,U,← cube h x]
  have w := (positive h x).1
  by_cases n : G = 0
  · simp [n]
  field_simp
  ring

theorem net {G : ℝ} (g : 0 < G) :
    system.energy G t = 2*(8/15)^3/(9*G) ∧ 0 < system.energy G t := by
  have b : system.energy G t = 2*(8/15)^3/(9*G) := by
    change (system.slice t).entire (system.A t) G = _
    rw [Body.Line.entire,(system.slice t).total (active h).1 (outer h) g
      (by norm_num : (1:ℝ) < 2),shell_value h (by norm_num : (0:ℝ) < 2)]
    norm_num [shape]
  exact ⟨b,by rw [b]; positivity⟩

theorem measured_cost (G : ℝ) :
    Measurable ((system.slice t).cost (system.A t) G) := by
  have a : Continuous (R t) := continuous_iff_continuousAt.mpr fun x => (dx_R h x).continuousAt
  have b : Continuous (U t) := continuous_iff_continuousAt.mpr fun x => (dx_U h x).continuousAt
  have c : Continuous (root t) :=
    continuous_iff_continuousAt.mpr fun x => (dx_root h x).continuousAt
  have k : Continuous slope :=
    continuous_iff_continuousAt.mpr fun x => (matching x).continuousAt
  have m : Continuous (A t) := by unfold A; fun_prop
  have n : Measurable (H t) := by unfold H; fun_prop
  have w : Measurable (B t) := by unfold B; fun_prop
  have e : (system.slice t).cost (system.A t) G = fun x =>
      A t x*(R t x)^3*(B t x*(U t x^2 + 2*(H t x*U t x)))/(2*G) := by
    funext x
    change A t x * (R t x)^3 *
      ((jet t x 0).b*(jet t x 0).einstein T T -
        (jet t x 0).u*(jet t x 0).einstein X T)/(2*G) = _
    obtain ⟨_,s,y,j,_⟩ := flat t x 0
    rw [(jet t x 0).actual_values.1,(jet t x 0).actual_values.2.2.1,s,y,j,
      mul_zero,mul_zero,sub_zero]
    rfl
  rw [e]
  fun_prop

end SymmetryOrder.Intrinsic.Spherical.Dust
