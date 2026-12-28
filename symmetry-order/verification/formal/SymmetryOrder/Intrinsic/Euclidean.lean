import Mathlib.MeasureTheory.Measure.Haar.InnerProductSpace
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.Analysis.InnerProductSpace.Projection.Reflection

noncomputable section

open Set MeasureTheory Real Metric
open scoped RealInnerProductSpace ENNReal

namespace SymmetryOrder.Intrinsic.Balls.Cone

/-!
# Lebesgue disintegration along a Cartesian coordinate

The Euclidean norm of a pair below is computed in dimension four.
The product norm on the split space is not used for the four-ball.
-/

abbrev Four := EuclideanSpace ℝ (Fin 4)
abbrev Three := EuclideanSpace ℝ (Fin 3)

def split (u : Four) : ℝ × Three := (u 0, WithLp.toLp 2 (fun i => u i.succ))

theorem preserving : MeasurePreserving split volume (volume.prod volume) := by
  have a := (volume_preserving_piFinSuccAbove (n := 3) (fun _ => ℝ) 0).comp
    (PiLp.volume_preserving_ofLp (Fin 4))
  have b := (MeasurePreserving.id (volume : Measure ℝ)).prod
    (PiLp.volume_preserving_toLp (Fin 3))
  exact b.comp a

theorem norm_rule (u : Four) : ‖u‖^2 = (split u).1^2 + ‖(split u).2‖^2 := by
  rw [EuclideanSpace.norm_sq_eq,Fin.sum_univ_succ,EuclideanSpace.norm_sq_eq]
  simp [split]

def box : Set (ℝ × Three) := {z | z.1^2 + ‖z.2‖^2 ≤ 1}

theorem box_measurable : MeasurableSet box :=
  measurableSet_le (by fun_prop) measurable_const

theorem unit_ball : split ⁻¹' box = closedBall 0 1 := by
  ext u
  rw [Set.mem_preimage,box,Set.mem_setOf_eq,← norm_rule,Metric.mem_closedBall,dist_zero_right]
  simpa only [one_pow] using (sq_le_sq₀ (norm_nonneg u) zero_le_one)

theorem box_volume : (volume.prod volume) box = volume (closedBall (0:Four) 1) := by
  rw [← preserving.measure_preimage box_measurable.nullMeasurableSet,unit_ball]

def slices (D : Set (ℝ × Three)) (x : ℝ) := volume.real (Prod.mk x ⁻¹' D)
def factor := volume.real (ball (0:Three) 1)

theorem disintegrate {D : Set (ℝ × Three)} (m : MeasurableSet D) (sub : D ⊆ box) :
    Integrable (slices D) ∧ (volume.prod volume).real D = ∫ x, slices D x := by
  have b : (volume.prod volume) D ≠ ⊤ := (lt_of_le_of_lt (measure_mono sub)
    (by rw [box_volume]; exact measure_closedBall_lt_top)).ne
  have i : Integrable (D.indicator (fun _ => (1:ℝ))) (volume.prod volume) :=
    (integrable_indicator_iff m).2 (integrableOn_const b)
  have e (x : ℝ) : (∫ y : Three, D.indicator (fun _ => (1:ℝ)) (x,y)) = slices D x := by
    have h : MeasurableSet (Prod.mk x ⁻¹' D) := (measurable_const.prodMk measurable_id) m
    have f : (fun y => D.indicator (fun _ => (1:ℝ)) (x,y)) =
        (Prod.mk x ⁻¹' D).indicator (fun _ => 1) := by
      funext y
      by_cases hc : (x,y) ∈ D
      · rw [indicator_of_mem hc,indicator_of_mem (show y ∈ Prod.mk x ⁻¹' D from hc)]
      rw [indicator_of_notMem hc,indicator_of_notMem (show y ∉ Prod.mk x ⁻¹' D from hc)]
    rw [f,integral_indicator_const 1 h,smul_eq_mul,mul_one]
    rfl
  have h := i.integral_prod_left
  have j := integral_prod _ i
  simp_rw [e] at h j
  rw [integral_indicator_const 1 m,smul_eq_mul,mul_one] at j
  exact ⟨h,j⟩

theorem section_ball {D : Set (ℝ × Three)} {x r : ℝ} (hr : 0 ≤ r)
    (h : ∀ y, (x,y) ∈ D ↔ ‖y‖ ≤ r) : slices D x = r^3 * factor := by
  have e : Prod.mk x ⁻¹' D = closedBall 0 r := by
    ext y
    rw [Set.mem_preimage,Metric.mem_closedBall,dist_zero_right,h]
  rw [slices,e,Measure.addHaar_real_closedBall volume _ hr,finrank_euclideanSpace_fin]
  rfl

theorem section_zero {D : Set (ℝ × Three)} {x : ℝ} (h : ∀ y, (x,y) ∉ D) : slices D x = 0 := by
  have e : Prod.mk x ⁻¹' D = ∅ := Set.eq_empty_of_forall_notMem h
  simp [slices,e]

end SymmetryOrder.Intrinsic.Balls.Cone
