import SymmetryOrder.Gravity.Intrinsic
import SymmetryOrder.Gravity.FiniteInformation

noncomputable section

open Filter Set MeasureTheory Real
open scoped Topology ENNReal NNReal

namespace SymmetryOrder.Radial

/-!
# Realizing cluster profiles as intrinsic spatial data

The derivative of q with respect to the volume coordinate is computed
from the mass profile. This also connects the noncompact example to the
energy read directly from the spatial metric.
-/

namespace Cluster

variable {G : ℝ} (C : Cluster G)

def dq (x : ℝ) := -((3*C.p x-C.m x/x)*G/(3*radius x*C.q x))

lemma q_cont (hu : ContinuousOn C.u (Ici 0)) : ContinuousOn C.q (Ici 0) :=
  (continuousOn_const.sub (continuousOn_const.mul hu)).sqrt

lemma q_deriv {x : ℝ} (hx : 0 < x) : HasDerivAt C.q (C.dq x) x := by
  have hr := radius_pos hx
  have hq := C.q_pos hx
  have hw : 0 < 1-2*C.u x := by linarith [C.u_lt hx]
  have hu := ((C.deriv x hx).const_mul G).div (radius_derivative hx) hr.ne'
  convert (((hu.const_mul 2).const_sub 1).sqrt hw.ne') using 1
  change C.dq x = -(2*((G*C.p x*radius x-G*C.m x*(radius x/(3*x)))/radius x^2))/
    (2*C.q x)
  unfold dq
  field_simp

theorem einstein {x : ℝ} (hx : 0 < x) :
    tangent C.q x + 2 * radial C.q C.dq x = 6 * G * C.p x := by
  have hr := radius_pos hx
  have hq := C.q_pos hx
  rw [tangent,(C.curvature_split hx).1]
  unfold radial dq curvature
  field_simp
  ring

def realize (hu : ContinuousOn C.u (Ici 0)) : Slice G where
  grav := C.grav
  q := C.q
  dq := C.dq
  center := by simp [q,u,C.center]
  cq := C.q_cont hu
  cd := by
    apply ContinuousOn.neg
    apply ContinuousOn.div
    · exact (((continuousOn_const.mul C.cp).sub
        ((C.cm.mono Ioi_subset_Ici_self).div continuousOn_id
          (fun _ hx => ne_of_gt hx))).mul continuousOn_const)
    · exact (continuousOn_const.mul radius_cont.continuousOn).mul
        ((C.q_cont hu).mono Ioi_subset_Ici_self)
    · intro x hx
      have := C.q_pos hx
      have := radius_pos hx
      positivity
  diff := fun _ hx => C.q_deriv hx
  orient := fun _ hx => C.q_pos hx
  weak := fun _ hx => by linarith [C.q_sq hx,C.u_lt hx]
  matter := fun _ hx => by rw [C.einstein hx]; have := C.grav; have := C.density _ hx; positivity

theorem realized (hu : ContinuousOn C.u (Ici 0)) {x : ℝ} (hx : 0 < x) :
    (C.realize hu).cluster.m x = C.m x ∧ (C.realize hu).cluster.p x = C.p x := by
  have hg := C.grav
  have hr := radius_pos hx
  constructor
  · change radius x*(1-C.q x^2)/(2*G) = _
    rw [C.q_sq hx,u]
    field_simp
    ring
  · change (tangent C.q x + 2*radial C.q C.dq x)/(6*G) = _
    rw [C.einstein hx]
    field_simp

theorem realized_energy (hu : ContinuousOn C.u (Ici 0)) :
    (C.realize hu).gravitating = C.energy := by
  rw [(C.realize hu).energy_identity, ← (C.realize hu).cluster.mass_integral,← C.mass_integral]
  exact integralPlus_congr (fun _ hx => (C.realized hu hx).2)

theorem realized_curve (hu : ContinuousOn C.u (Ici 0)) :
    (C.realize hu).measured = C.total := by
  funext s
  rw [(C.realize hu).measured_eq]
  unfold total DS DO
  congr 1 <;> apply integralPlus_congr <;> intro x hx <;> dsimp only [A,B,weight] <;>
    rw [(C.realize hu).q_eq hx,(C.realized hu hx).2]
  · rfl
  rw [(C.realized hu hx).1]
  rfl

def tangentialPressure (x : ℝ) := C.rho x * C.speedSq x / 2

theorem dominant_energy {x : ℝ} (hx : 0 < x) :
    0 ≤ C.rho x ∧ 0 ≤ C.tangentialPressure x ∧ |C.tangentialPressure x| ≤ C.rho x := by
  have h : 0 ≤ C.rho x := by
    have := C.density x hx
    unfold rho
    positivity
  obtain ⟨h1,h2⟩ := C.speed_bounds hx
  have ht : 0 ≤ C.tangentialPressure x := by unfold tangentialPressure; positivity
  refine ⟨h,ht,?_⟩
  rw [abs_of_nonneg ht, tangentialPressure]
  nlinarith [mul_le_mul_of_nonneg_left h2.le h]

/-- A radial ray has infinite proper length, measured from any positive radius. -/
theorem radial_completeness {a : ℝ} (ha : 0 < a) :
    Tendsto (fun b : ℝ => ∫ r in Icc a b, C.weight (r^3)) atTop atTop := by
  refine tendsto_atTop_mono' atTop ?_ (tendsto_atTop_add_const_right atTop (-a) tendsto_id)
  filter_upwards [eventually_ge_atTop a] with b hab
  have hc : ContinuousOn (fun r : ℝ => C.weight (r^3)) (Icc a b) :=
    C.w_cont.comp (continuousOn_id.pow 3)
      (fun _ h => pow_pos (lt_of_lt_of_le ha h.1) 3)
  have h := setIntegral_mono_on (integrableOn_const (μ := volume) (s := Icc a b)
    (C := (1:ℝ)) measure_Icc_lt_top.ne) hc.integrableOn_Icc measurableSet_Icc
    (fun _ h => C.w_lo (pow_pos (lt_of_lt_of_le ha h.1) 3))
  change b + -a ≤ _
  rw [← sub_eq_add_neg]
  simpa [measureReal_def,Real.volume_Icc,ENNReal.toReal_ofReal (sub_nonneg.mpr hab)] using h

end Cluster

namespace LogStar

lemma u_formula {x : ℝ} (hx : 0 ≤ x) : star.u x = Z x / (16*L x) := by
  rcases hx.eq_or_lt with h|h
  · subst x
    simp [Cluster.u,star,m,Z,radius]
  have := radius_pos h
  have := L_pos x
  change 1 * m x / radius x = _
  rw [mass_expression h]
  field_simp

lemma regular : ContinuousOn star.u (Ici 0) := by
  have hL : Continuous L := by
    exact continuous_const.add ((continuous_const.add (radius_cont.pow 2)).log
      fun x => by positivity)
  have hZ : Continuous Z :=
    (radius_cont.pow 2).div (continuous_const.add (radius_cont.pow 2)) (fun x => by positivity)
  exact (hZ.div (continuous_const.mul hL) (fun x => by have := L_pos x; positivity)).continuousOn.congr
    (fun _ hx => u_formula hx)

def space := star.realize regular

theorem geometric_counterexample :
    space.measured = star.total ∧ space.gravitating = ∞ ∧
    Tendsto (estimate 1 space.measured) atTop (𝓝 ∞) := by
  have hm : space.gravitating = ∞ := (star.realized_energy regular).trans infinite_energy
  exact ⟨star.realized_curve regular,hm,hm ▸ space.measured_limit⟩

end LogStar

end SymmetryOrder.Radial

end
