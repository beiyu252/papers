import SymmetryOrder.Intrinsic.BallSections
import SymmetryOrder.Intrinsic.Sphere
import SymmetryOrder.Intrinsic.AverageCap

noncomputable section

open Set MeasureTheory Real Metric
open scoped RealInnerProductSpace ENNReal

namespace SymmetryOrder.Intrinsic.Balls.Cone

/-!
# Exact minimax result on the round three-sphere

The competitors are all finite nonnegative Borel measures.
The spherical reference and its cap law are constructed here.
-/

theorem pole_cut {a : ℝ} (ha : a ∈ Balls.range) : split ⁻¹' cut a = fan pole a := by
  have h : 0 ≤ cos a := cos_nonneg_of_mem_Icc
    ⟨le_trans (by linarith [pi_pos]) ha.1.le,ha.2⟩
  ext z
  have e : ⟪pole.val,z⟫ = (split z).1 := by simp [pole,EuclideanSpace.inner_single_left,split]
  have s : (cos a*‖z‖)^2 ≤ (split z).1^2 ↔
      cos a ^ 2 * ‖(split z).2‖ ^ 2 ≤ ((split z).1 * sin a) ^ 2 := by
    rw [mul_pow,norm_rule,mul_pow,sin_sq]
    constructor <;> intro h' <;> linarith only [h']
  rw [cut,preimage_inter,unit_ball,fan,mem_inter_iff,mem_inter_iff,
    mem_preimage,mem_setOf_eq,mem_setOf_eq,e]
  apply and_congr_right
  intro _
  have p := mul_nonneg h (norm_nonneg z)
  constructor
  · rintro ⟨b,c⟩
    exact (sq_le_sq₀ p b).mp (s.mpr c)
  intro b
  exact ⟨p.trans b,s.mp (pow_le_pow_left₀ p b 2)⟩

theorem fraction_fan (c : Sky) {a : ℝ} (ha : a ∈ Balls.range) :
    volume.real (fan c a) = fraction a * volume.real (closedBall (0:Four) 1) := by
  have e := volume_cut ha
  rw [measureReal_def,← preserving.measure_preimage (measurable_cut a).nullMeasurableSet,
    pole_cut ha,measureReal_def,box_volume] at e
  rw [measureReal_def,iso c pole]
  exact e

def roundSpace : Polar Sky where
  incidence := incidence
  reference := sky
  probability := probability
  joint a _ := incidence_test a
  symmetry a _ x y := by simp only [incidence,mem_setOf_eq,real_inner_comm x.val y.val]
  angular a ha x := by
    rw [raw,fraction_fan x ha,← integral]
    have e : volume.real (closedBall (0:Four) 1) ≠ 0 := by
      rw [measureReal_def,← size]
      exact (ENNReal.toReal_pos positive finite).ne'
    field_simp

theorem minimax :
    (∀ (μ : Measure Sky) [IsFiniteMeasure μ] (δ : ℝ), roundSpace.error μ δ → optimum ≤ δ) ∧
    roundSpace.error roundSpace.best optimum ∧
    (∀ (μ : Measure Sky) [IsFiniteMeasure μ], roundSpace.error μ optimum →
      μ.real univ = scale) :=
  ⟨fun μ _ _ => roundSpace.minimum μ,roundSpace.attains,fun μ _ => roundSpace.tight μ⟩

end SymmetryOrder.Intrinsic.Balls.Cone
