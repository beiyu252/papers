import ExpansionWork

/-!
# Equal initial clock, ruler, speed and work, unequal derivatives

Every example satisfies the two reduced field equations. Even the
initial positive gap is identical. The frozen-scale responses of
the materials differ, which the conserved score cannot supply.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false

namespace Calibration
open Real Moving

open Force
namespace Expansion
variable {D : Drive} (A : Trial D)

def unit : Band := ⟨0,1,le_rfl,one_pos⟩
def counter := Trial.mk Closing.references (Closing.path 1) (Closing.path 2)
  (Closing.operates 1) (Closing.operates 2)

theorem visible (t : ℝ) (B : Band) (i : Fin 2) (n j : ℕ) :
    0 < counter.measure t B i n j := by
  rw [Trial.signal]
  exact lt_of_lt_of_le (div_pos (Closing.comparison t t).1 (by norm_num))
    (nonnegative (counter.range t)).1

def common := A.measure 0 unit 0 0 0

namespace Index
variable (K : Index)

def value (t : ℝ) := 12*(K.a t)^K.k

theorem accepted {F : Needle} (p : F.Test) (q : Scale.doubles F)
    (t : ℝ) (b : t ∈ window) :
    (K.model.sector A t b).reads F (K.value t) :=
  (K.model.energy A p q (K.field A) b).mpr rfl

theorem common_band :
    (K.model.rulers A).band 0 = A.marker (by norm_num : (0:ℝ) < 12) 0 one_pos := by
  simp only [Frame.band,Round.rulers,model,K.initial.1,dif_pos one_pos,
    Trial.marker,Trial.gain,one_rpow]

theorem common_signal (t : ℝ) (i : Fin 2) (n j : ℕ) :
    A.measure t ((K.model.rulers A).band t) i n j = common A :=
  A.universal _ _ _ _ _ _ _ _ _ _

theorem equal_data :
    K.a 0 = 1 ∧ K.H 0 = 2 ∧ K.value 0 = 12 ∧ deriv K.a 0 = 2 := by
  rw [value,(K.clock start).deriv,K.initial.1,K.initial.2,one_rpow]
  norm_num

include A in
theorem slope : deriv K.value 0 = 24*K.k := by
  have e := K.model.growth A Scale.possible.1 Scale.possible.2 (K.field A)
    (K.accepted A Scale.possible.1 Scale.possible.2) isOpen_Ioi start
  rw [e.deriv]
  change K.k * K.H 0 * K.value 0 = _
  rw [K.initial.2,K.equal_data.2.2.1]
  ring

end Index

def falling : Index := ⟨-1,le_rfl,by norm_num⟩
def level : Index := ⟨0,by norm_num,by norm_num⟩
def rising : Index := ⟨1,by norm_num,le_rfl⟩

theorem three :
    deriv falling.value 0 = -24 ∧ deriv level.value 0 = 0 ∧ deriv rising.value 0 = 24 := by
  rw [falling.slope counter,level.slope counter,rising.slope counter]
  norm_num [falling,level,rising]

theorem impossible (f : ℝ → ℝ → ℝ → ℝ → Band → ℝ) :
    ¬ ∀ K : Index, f (A.measure 0 ((K.model.rulers A).band 0) 0 0 0)
        (K.a 0) (K.H 0) (K.value 0) ((K.model.rulers A).band 0) = deriv K.value 0 := by
  intro e
  have a := e falling
  have b := e rising
  rw [falling.common_signal,falling.common_band,falling.initial.1,falling.initial.2,
    falling.equal_data.2.2.1,three.1] at a
  rw [rising.common_signal,rising.common_band,rising.initial.1,rising.initial.2,
    rising.equal_data.2.2.1,three.2.2] at b
  exact (show (-24:ℝ) ≠ 24 by norm_num) (a.symm.trans b)

end Expansion

end Calibration
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Calibration.Expansion.visible
#print axioms SymmetryOrder.Controller.Calibration.Expansion.Index.accepted
#print axioms SymmetryOrder.Controller.Calibration.Expansion.Index.common_band
#print axioms SymmetryOrder.Controller.Calibration.Expansion.Index.common_signal
#print axioms SymmetryOrder.Controller.Calibration.Expansion.Index.equal_data
#print axioms SymmetryOrder.Controller.Calibration.Expansion.Index.slope
#print axioms SymmetryOrder.Controller.Calibration.Expansion.three
#print axioms SymmetryOrder.Controller.Calibration.Expansion.impossible
