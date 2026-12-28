import SymmetryOrder.Intrinsic.Euclidean

noncomputable section

open Set MeasureTheory Real Metric
open scoped RealInnerProductSpace ENNReal

namespace SymmetryOrder.Intrinsic.Balls.Cone

/-!
# A probability on actual unit directions

Sample a point from the solid four-ball using ordinary volume and
normalize its direction. The arbitrary value at the centre is null.
-/

abbrev Sky := {x : Four // ‖x‖ = 1}

def pole : Sky := ⟨EuclideanSpace.single 0 1,by rw [EuclideanSpace.norm_single,norm_one]⟩
def direction (u : Four) : Sky :=
  if h : u = 0 then pole else ⟨‖u‖⁻¹ • u,by
    rw [norm_smul,Real.norm_eq_abs,abs_of_nonneg (by positivity),inv_mul_cancel₀ (norm_ne_zero_iff.mpr h)]⟩

theorem direct {u : Four} (h : u ≠ 0) : (direction u).val = ‖u‖⁻¹ • u := by
  rw [direction,dif_neg h]

theorem measurable : Measurable direction := by
  apply Measurable.subtype_mk
  change Measurable (fun u => (direction u).val)
  have e : (fun u => (direction u).val) = fun u => if u = 0 then pole.val else ‖u‖⁻¹ • u := by
    funext u
    by_cases h : u = 0
    · simp [direction,h]
    simp [direct h,h]
  rw [e]
  exact Measurable.ite (measurableSet_singleton 0) measurable_const (by fun_prop)

def incidence (a : ℝ) : Set (Sky × Sky) :=
  {p | cos a ≤ ⟪p.1.val,p.2.val⟫}

def fan (c : Sky) (a : ℝ) : Set Four :=
  closedBall 0 1 ∩ {z | cos a * ‖z‖ ≤ ⟪c.val,z⟫}

theorem incidence_test (a : ℝ) : MeasurableSet (incidence a) :=
  measurableSet_le measurable_const (by fun_prop)

theorem fan_test (c : Sky) (a : ℝ) : MeasurableSet (fan c a) :=
  measurableSet_closedBall.inter (measurableSet_le (by fun_prop) (by fun_prop))

theorem iso (c d : Sky) (a : ℝ) : volume (fan c a) = volume (fan d a) := by
  let T : Four ≃ₗᵢ[ℝ] Four := (Submodule.span ℝ {c.val-d.val})ᗮ.reflection
  have eq : T c.val = d.val := Submodule.reflection_sub (c.property.trans d.property.symm)
  have e : T ⁻¹' fan d a = fan c a := by
    ext z
    simp only [fan,mem_preimage,mem_inter_iff,mem_setOf_eq,mem_closedBall,dist_zero_right,
      T.norm_map,← eq,T.inner_map_map]
  rw [← T.measurePreserving.measure_preimage (fan_test d a).nullMeasurableSet,e]

def points : Measure Four := volume.restrict (closedBall 0 1)
def sky : Measure Sky := (points univ)⁻¹ • points.map direction

theorem size : points univ = volume (closedBall (0:Four) 1) := by simp [points]
theorem finite : points univ ≠ ⊤ := by rw [size]; exact measure_closedBall_lt_top.ne
theorem positive : points univ ≠ 0 := by
  rw [size]
  exact (measure_closedBall_pos (μ := volume) _ one_pos).ne'

theorem probability : IsProbabilityMeasure sky := by
  constructor
  rw [sky,Measure.smul_apply,smul_eq_mul,Measure.map_apply measurable .univ,preimage_univ,
    ENNReal.inv_mul_cancel positive finite]

theorem raw (c : Sky) (a : ℝ) :
    sky.real {y | (c,y) ∈ incidence a} =
      (volume.real (closedBall (0:Four) 1))⁻¹ * volume.real (fan c a) := by
  have h : MeasurableSet {y | (c,y) ∈ incidence a} :=
    (measurable_const.prodMk measurable_id) (incidence_test a)
  have e : volume ((direction ⁻¹' {y | (c,y) ∈ incidence a}) ∩ closedBall 0 1) =
      volume (fan c a) := by
    apply measure_congr
    filter_upwards [compl_mem_ae_iff.mpr (measure_singleton (μ := volume) (0:Four))] with z hz
    have h₀ : z ≠ 0 := hz
    have hp : 0 < ‖z‖ := norm_pos_iff.mpr h₀
    change (cos a ≤ ⟪c.val,(direction z).val⟫ ∧ z ∈ closedBall 0 1) =
      (z ∈ closedBall 0 1 ∧ cos a * ‖z‖ ≤ ⟪c.val,z⟫)
    rw [direct h₀,real_inner_smul_right,le_inv_mul_iff₀ hp,and_comm,mul_comm ‖z‖]
  rw [measureReal_def,sky,Measure.smul_apply,smul_eq_mul,Measure.map_apply measurable h,
    points,Measure.restrict_apply (measurable h),e,ENNReal.toReal_mul,ENNReal.toReal_inv]
  simp [measureReal_def]

end SymmetryOrder.Intrinsic.Balls.Cone
