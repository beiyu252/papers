import TwoHistories

/-!
# Consistency of the quantum sources for the changing clock phases

Both preparations are eigenrays of every pulse for every time
sample. This includes the pulse angles different from the reference
quarter turn. The argument passes to all finite scans and their
pointwise limits.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false
variable {A : Type*} [CStarAlgebra A]

namespace Moving
open Real Intrinsic Intrinsic.Spherical
open Cylinder (N)


namespace Instrument
open SpatialLimit.Shift
open scoped InnerProductSpace ComplexConjugate
local instance (priority := high) : StarModule ℝ M := Shift.starScalar M
local instance (priority := high) : NormOneClass M := Shift.normUnit M
local instance (priority := high) : Module ℝ (selfAdjoint M) := Shift.realAction M

open Lattice
open Cylinder (T openAt)
open scoped Classical

def unit (θ : ℝ) := (cos θ:ℂ) + Complex.I*(sin θ:ℂ)

theorem magnitude (θ : ℝ) : (starRingEnd ℂ) (unit θ) * unit θ = 1 := by
  simp only [unit,map_add,map_mul,Complex.conj_ofReal,Complex.conj_I]
  have h : (cos θ:ℂ)^2 + (sin θ:ℂ)^2 = 1 := by exact_mod_cast cos_sq_add_sin_sq θ
  linear_combination h - (sin θ:ℂ)^2 * Complex.I_sq

theorem eigen (θ : ℝ) {j : ℕ} (h : 2 ≤ j) (i : Fin 2) :
    ((ClosedChannel.Pulse.gate (B j) θ : M):Op) (prep i) = (unit θ) • (prep i:H) := by
  change ((cos θ:ℂ) • (1:Op) + (Complex.I*(sin θ:ℂ)) • Lattice.mirror j) (prep i) = _
  rw [ContinuousLinearMap.add_apply,ContinuousLinearMap.smul_apply,
    ContinuousLinearMap.smul_apply,fixed i h,unit,add_smul]
  rfl

theorem held (θ : ℝ) {j : ℕ} (h : 2 ≤ j) (i : Fin 2) (x : M) :
    let g := ClosedChannel.Pulse.gate (B j) θ
    (read (prep i)).ev (star g*x*g) = (read (prep i)).ev x := by
  intro g
  change (⟪(prep i:H),(((star (g:Op))*(x:Op))*(g:Op)) (prep i)⟫_ℂ).re =
    (⟪(prep i:H),(x:Op) (prep i)⟫_ℂ).re
  rw [ContinuousLinearMap.mul_apply,ContinuousLinearMap.mul_apply,Intrinsic.Exchange.move]
  unfold g
  rw [eigen _ h,map_smul,inner_smul_left,inner_smul_right,← mul_assoc,magnitude,one_mul]

variable (R : Path)

theorem same (i a : Fin 2) (n j : ℕ) (x : M) :
    (read (prep i)).ev (star (port R a n j).pulse * x * (port R a n j).pulse) =
      (read (prep i)).ev x := by
  by_cases h : openAt n j
  · rw [Contact.read_pulse,Turn.read,Contact.signed]
    have d : (port R a n j).source.B = B j := by
      change (power n j).B = _
      rw [power,if_pos h]
      rfl
    rw [d]
    exact held _ h.1 i x
  · rw [rests R a h]

theorem finite (i a : Fin 2) (s : ℕ → List ℕ) (n : ℕ) (x : M) :
    (read (prep i)).ev ((setup R a).array.trace s n x) = (read (prep i)).ev x := by
  apply run_fixed
  intro t y
  apply run_fixed
  intro j z
  change (read (prep i)).ev ((setup R a).array.act t j z) = _
  rw [Network.Array.physical]
  exact same R i a t j z

theorem complete (i a : Fin 2) (x : M) :
    let F := (setup R a).array.system le_rfl ((setup R a).isolated (closed R a))
    (read (prep i)).ev (F.pull x) = (read (prep i)).ev x := by
  intro F
  have b := (continuous_read i).continuousAt.tendsto.comp (F.point x)
  exact tendsto_nhds_unique b (by
    apply tendsto_const_nhds.congr'
    exact Eventually.of_forall fun n => (finite R i a (fun _ => List.range n) n x).symm)

theorem distinct (j : ℕ) : speed (Pair.ray π) 0 j < speed (Pair.ray 0) 0 j := by
  rw [speed,speed,stamp,Path.lapse,Path.lapse]
  apply lt_of_pow_lt_pow_left₀ 2 (Cylinder.pos _).le
  rw [Cylinder.square,Cylinder.square]
  have a := Pair.visible 0 |>.mpr rfl
  rw [home,home,a]
  apply add_lt_add_left
  apply pow_lt_pow_left₀ _ _ (by decide)
  · simp only [Pair.ray,Pair.route]
    linarith [pi_pos]
  · simp only [Pair.ray,Pair.route]
    linarith [pi_pos,abs_nonneg ((0:ℝ)/4-π/2+π),Nat.cast_nonneg (α := ℝ) j]

theorem clocks (i : Fin 2) :
    (port (Pair.ray π) i 0 2).frequency * (port (Pair.ray π) i 0 2).h <
      (port (Pair.ray 0) i 0 2).frequency * (port (Pair.ray 0) i 0 2).h := by
  rw [frequency,frequency,freq,if_pos (by decide)]
  exact mul_lt_mul_of_pos_left (mul_lt_mul_of_pos_right (distinct _) (Cylinder.step_pos _))
    (drive_pos _ _)

end Instrument

end Moving
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Moving.Instrument.magnitude
#print axioms SymmetryOrder.Controller.Moving.Instrument.eigen
#print axioms SymmetryOrder.Controller.Moving.Instrument.held
#print axioms SymmetryOrder.Controller.Moving.Instrument.same
#print axioms SymmetryOrder.Controller.Moving.Instrument.finite
#print axioms SymmetryOrder.Controller.Moving.Instrument.complete
#print axioms SymmetryOrder.Controller.Moving.Instrument.distinct
#print axioms SymmetryOrder.Controller.Moving.Instrument.clocks
