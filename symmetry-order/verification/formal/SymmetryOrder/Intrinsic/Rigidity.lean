import SymmetryOrder.Intrinsic.Interior

noncomputable section

open Set MeasureTheory Real Metric
open scoped ENNReal

namespace SymmetryOrder.Intrinsic.Balls.Cone

/-!
# Uniqueness, including competitors with atoms or singular parts

An almost optimal measure differs from an explicit multiple of
round volume by a positive remainder of controlled total size.
At equality the remainder vanishes on every Borel set.
-/

instance compactSky : CompactSpace Sky := by
  apply isCompact_iff_compactSpace.mp
  simpa only [Metric.sphere,dist_zero_right] using isCompact_sphere (0:Four) 1

variable {δ : ℝ} (μ : Measure Sky) [IsFiniteMeasure μ]

def base (δ : ℝ) := ENNReal.ofReal (floorMass δ) • roundSpace.reference

instance finite_base : IsFiniteMeasure (base δ) := by
  letI := roundSpace.probability
  constructor
  rw [base,Measure.smul_apply,smul_eq_mul,measure_univ,mul_one]
  exact ENNReal.ofReal_lt_top

theorem amount (hδ : δ ≤ 1) (s : Set Sky) :
    (base δ).real s = floorMass δ * roundSpace.reference.real s := by
  have h : 0 ≤ floorMass δ := mul_nonneg (by positivity) (sub_nonneg.mpr hδ)
  rw [base,measureReal_def,Measure.smul_apply,smul_eq_mul,ENNReal.toReal_mul,
    ENNReal.toReal_ofReal h]
  rfl

theorem dominates (b : roundSpace.error μ δ) (hδ : δ ≤ 1)
    {s : Set Sky} (hs : MeasurableSet s) : base δ s ≤ μ s := by
  rw [hs.measure_eq_iSup_isCompact (base δ),s.measure_eq_iInf_isOpen μ]
  apply iSup_le
  intro K
  apply iSup_le
  intro h
  apply iSup_le
  intro hK
  refine le_iInf fun U => le_iInf fun j => le_iInf fun hU => ?_
  apply (ENNReal.toReal_le_toReal (measure_ne_top _ _) (measure_ne_top _ _)).mp
  rw [← measureReal_def,amount hδ]
  exact interior μ b hK hU (h.trans j)

theorem stability (b : roundSpace.error μ δ) (hδ : δ ≤ 1)
    {s : Set Sky} (hs : MeasurableSet s) :
    μ.real s - floorMass δ * roundSpace.reference.real s ∈
      Icc 0 ((3*π+4)/2*(δ-optimum)) := by
  have t {u : Set Sky} (hu : MeasurableSet u) :
      floorMass δ * roundSpace.reference.real u ≤ μ.real u := by
    rw [← amount hδ]
    exact (ENNReal.toReal_le_toReal (measure_ne_top _ _) (measure_ne_top _ _)).mpr
      (dominates μ b hδ hu)
  refine ⟨sub_nonneg.mpr (t hs),?_⟩
  letI := roundSpace.probability
  have r := t hs.compl
  have e : roundSpace.reference.real univ = 1 := by simp [measureReal_def]
  rw [measureReal_compl hs,measureReal_compl hs,e] at r
  have top := (interval measureReal_nonneg (roundSpace.constrain μ b)).2
  have q : (3*π+4)*optimum = 3*π-4 := by rw [optimum]; field_simp
  unfold floorMass at *
  linarith only [top,r,q]

theorem unique (b : roundSpace.error μ optimum) : μ = roundSpace.best := by
  have h : optimum ≤ 1 := by rw [optimum,div_le_iff₀ (by positivity)]; linarith
  have e : base optimum = roundSpace.best := by
    have g : floorMass optimum = scale := by unfold floorMass optimum scale; field_simp; ring
    rw [base,Polar.best,g]
  rw [← e]
  ext s hs
  apply (ENNReal.toReal_eq_toReal_iff' (measure_ne_top _ _) (measure_ne_top _ _)).mp
  change μ.real s = (base optimum).real s
  rw [amount h]
  have w := stability μ b h hs
  rw [sub_self,mul_zero,Set.Icc_self,Set.mem_singleton_iff] at w
  exact sub_eq_zero.mp w

theorem optimum_iff : roundSpace.error μ optimum ↔ μ = roundSpace.best :=
  ⟨unique μ, fun e => e.symm ▸ roundSpace.attains⟩

end SymmetryOrder.Intrinsic.Balls.Cone
