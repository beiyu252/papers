import Unified.AxisContrast
import Unified.Undersampling

/-! One generator works for every schedule, even though the
initial state is chosen after the times are prescribed. -/
noncomputable section
namespace Unified.Lower

open Set Filter Topology Matrix SymmetryOrderLaw Contact Module Incidence
open scoped Matrix.Norms.Operator ComplexOrder

variable {I : Type} [Fintype I] [DecidableEq I]

def generator (a b : I) : End ℝ (Mat I) :=
  speed + ((total I).comp speed).smulRight (contrast a b)

def weight (I : Type) [Fintype I] (C : ℝ) : ℝ := (C * Fintype.card I : ℝ)⁻¹

def base (X : Mat I) (C t : ℝ) := C • (1 : Mat I) + spin t X

def sampleState (a b : I) (X : Mat I) (C t z : ℝ) :=
  weight I C • (base X C t + z • contrast a b)

def orbit (a b : I) (X : Mat I) (C w t : ℝ) :=
  sampleState a b X C t (amplitude X w t)

def reference (X : Mat I) (C t : ℝ) := weight I C • base X C t

variable {a b : I} {X : Mat I} {C w t : ℝ}

theorem velocity (a b : I) (X : Mat I) (C t z : ℝ) :
    generator a b (sampleState a b X C t z) =
    weight I C • (speed (spin t X) + slope X t • contrast a b) := by
  have e : speed (base X C t + z • contrast a b) = speed (spin t X) := by
    rw [base,map_add,map_add,map_smul,map_smul,speed_identity,speed_contrast,
      smul_zero,smul_zero,zero_add,add_zero]
  rw [sampleState,map_smul]
  change weight I C • (speed _ + total I (speed _) • contrast a b) = _
  rw [e]
  rfl

theorem reference_ode (X : Mat I) (C : ℝ) : Follows speed (reference X C) := by
  intro t
  change HasDerivAt (reference X C) (speed (weight I C • base X C t)) t
  rw [map_smul,base,map_add,map_smul,speed_identity,smul_zero,zero_add]
  exact ((spin_follows X t).const_add (C • (1 : Mat I))).const_smul (weight I C)

theorem orbit_ode (a b : I) (X : Mat I) (C w : ℝ) :
    Follows (generator a b) (orbit a b X C w) := by
  intro t
  have h := spin_follows X t
  have d : HasDerivAt (amplitude X w) (slope X t) t :=
    ((total I).toContinuousLinearMap.hasFDerivAt.comp_hasDerivAt t h).add_const w
  change HasDerivAt (orbit a b X C w) (generator a b (sampleState _ _ _ _ _ _)) t
  rw [velocity]
  exact ((h.const_add (C • (1 : Mat I))).add
    (d.smul_const (contrast a b))).const_smul (weight I C)

theorem at_sample (a b : I) (C : ℝ) (h : amplitude X w t = 0) :
    orbit a b X C w t = reference X C t := by
  rw [orbit,h,sampleState,zero_smul,add_zero]
  rfl

theorem drift_sample (a b : I) (C w : ℝ) (h : slope X t = 0) :
    deriv (orbit a b X C w) t = deriv (reference X C) t := by
  rw [(orbit_ode _ _ _ _ _ t).deriv,(reference_ode _ _ t).deriv]
  rw [orbit,velocity,h,zero_smul,add_zero,reference,map_smul,base,map_add,map_smul,
    speed_identity,smul_zero,zero_add]

end Unified.Lower
