import ClosingClocks

/-!
# A physical marker for a continuous clock reading

Both preparations live in the same single-excitation space. The
common amplitude and two orthogonal tags are given explicitly.
The measured information and the normal source are derived from
independent devices. The abstract network interface is realized
by concrete finite-rank operators in the local norm closure.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false

namespace Calibration
open Real Moving

open SpatialLimit.Shift
open scoped InnerProductSpace ComplexConjugate
open Intrinsic.Exchange
local instance (priority := high) : StarModule ℝ M := Shift.starScalar M
local instance (priority := high) : NormOneClass M := Shift.normUnit M
local instance (priority := high) : Module ℝ (selfAdjoint M) := Shift.realAction M

structure PairSource where
  a : ℂ
  b : ℂ
  total : ‖a‖^2+‖b‖^2 = 1

namespace PairSource
variable (R : PairSource)

def input (i : Fin 2) : Ray H := by
  refine ⟨R.a • (Lattice.Z:H)+R.b • e i,?_⟩
  have t : ⟪(Lattice.Z:H),e i⟫_ℂ = 0 := by
    rw [← inner_conj_symm,Lattice.no_mark i.isLt,map_zero]
  apply (sq_eq_one_iff.mp ?_).resolve_right
  · exact ne_of_gt (lt_of_lt_of_le (by norm_num) (norm_nonneg _))
  rw [norm_add_sq (𝕜 := ℂ),inner_smul_left,inner_smul_right,t,mul_zero,mul_zero,
    norm_smul,norm_smul,norm_e,Lattice.Z.property]
  simpa using R.total

theorem common (i : Fin 2) :
    Lattice.plate.P (R.input i) = R.a • (Lattice.Z:H) := by
  have t : ⟪(Lattice.Z:H),e i⟫_ℂ = 0 := by
    rw [← inner_conj_symm,Lattice.no_mark i.isLt,map_zero]
  change Intrinsic.Exchange.rank Lattice.Z (R.a • (Lattice.Z:H)+R.b • e i) = _
  rw [Intrinsic.Exchange.image,inner_add_right,inner_smul_right,inner_smul_right,t,Intrinsic.Exchange.value,
    mul_zero,add_zero,mul_one]

theorem marked : Lattice.plate.marked (R.input 0) (R.input 1) := by
  constructor
  · rw [R.common,R.common]
  · rw [R.common,R.common]
    have a (i : Fin 2) : (R.input i:H)-R.a • (Lattice.Z:H) = R.b • e i := by
      simp only [input,add_sub_cancel_left]
    rw [a,a,inner_smul_left,inner_smul_right,orth]
    norm_num

theorem weight (i : Fin 2) : Lattice.plate.weight (R.input i) = ‖R.a‖^2 := by
  rw [Tag.Plate.weight,R.common,norm_smul,Lattice.Z.property,mul_one]

theorem column (i : Fin 2) : Lattice.column (R.input i) ∈ M := by
  change Lattice.column (R.a • (Lattice.Z:H)+R.b • e i) ∈ M
  rw [map_add,map_smul,map_smul]
  exact add_mem (M.smul_mem Lattice.common _) (M.smul_mem (Lattice.local_column _) _)

theorem accessible : Network.Port.sufficient Lattice.interface (R.input 0) (R.input 1) := by
  let a := Tag.score (R.input 0) (R.input 1)
  have m : (a:Shift.Op) ∈ M :=
    sub_mem (Lattice.projection _ (R.column 0)) (Lattice.projection _ (R.column 1))
  let q : selfAdjoint M := ⟨⟨_,m⟩,Subtype.ext a.property⟩
  exact Network.Port.implement _ _ _ q rfl rfl

def sample {b g : ℝ} (h : 0 ≤ b) (p : 0 < g) : Tag.Reading H :=
  ⟨Lattice.plate,R.input 0,R.input 1,R.marked,b,g,h,p⟩

theorem information {b g : ℝ} (h : 0 ≤ b) (p : 0 < g) :
    (R.sample h p).lab.I = (1-(‖R.a‖^2)^2)/2 := by
  simpa only [R.weight] using Lattice.plate.read _ _ R.marked

theorem fraction {b g : ℝ} (h : 0 ≤ b) (p : 0 < g) :
    √(1-2*(R.sample h p).lab.I) = ‖R.a‖^2 := by
  simpa only [R.weight] using Lattice.plate.recover _ _ R.marked

theorem normal {b g : ℝ} (h : 0 ≤ b) (p : 0 < g) :
    (R.sample h p).source = b+(53-24*‖R.a‖^2)*g := by
  rw [Tag.Reading.prediction,R.fraction]
  rfl

end PairSource

end Calibration
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Calibration.PairSource.common
#print axioms SymmetryOrder.Controller.Calibration.PairSource.marked
#print axioms SymmetryOrder.Controller.Calibration.PairSource.weight
#print axioms SymmetryOrder.Controller.Calibration.PairSource.column
#print axioms SymmetryOrder.Controller.Calibration.PairSource.accessible
#print axioms SymmetryOrder.Controller.Calibration.PairSource.information
#print axioms SymmetryOrder.Controller.Calibration.PairSource.fraction
#print axioms SymmetryOrder.Controller.Calibration.PairSource.normal
