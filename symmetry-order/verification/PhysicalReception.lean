import ClockScanner

/-!
# Limits at a physically reachable detector

The start distribution may have infinite support. The same
conclusions hold for any uniformly tight family of start laws and
arbitrary bounded-time causal couplings. Escaping pulses still
test the non-uniform spatial limit outside this class.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false

namespace Calibration
open Real Moving

open SpatialLimit.Shift
local instance (priority := high) : StarModule ℝ M := Shift.starScalar M
local instance (priority := high) : NormOneClass M := Shift.normUnit M
local instance (priority := high) : Module ℝ (selfAdjoint M) := Shift.realAction M

open Sampling
namespace Trial
variable {D : Drive} (A : Trial D) (i : Fin 2)
   (t : ℕ → ℕ → ℝ) (B : ℕ → ℕ → Band)
   {P Q : ℕ → Detector} {T : ℝ}

theorem retained (p : tight P) (h : ∀ n, route (A.array i).G T (P n) (Q n)) :
    Tendsto (fun n => (Q n).mean (A.symmetry i t B n)) atTop (𝓝 A.score) ∧
    Tendsto (fun n => (Q n).mean (A.order i t B n)) atTop (𝓝 0) := by
  have a := (Sampling.equivalent _).mp (A.secure i) T P Q p h (A.order i t B)
    (A.limited i t B) (A.quiet i t B)
  refine ⟨?_,a⟩
  simp only [A.balance_scan i t B]
  have b : Tendsto (fun _ : ℕ => A.score) atTop (𝓝 A.score) := tendsto_const_nhds
  simpa only [sub_zero] using b.sub a

theorem from_one (Q : ℕ → Detector) (P : Detector)
    (h : ∀ n, route (A.array i).G T P (Q n)) :
    Tendsto (fun n => (Q n).mean (A.symmetry i t B n)) atTop (𝓝 A.score) ∧
    Tendsto (fun n => (Q n).mean (A.order i t B n)) atTop (𝓝 0) :=
  A.retained i t B (fixed _) h

theorem precision (T : ℝ) (k : ℕ) :
    ∃ m, ∀ (n : ℕ), m ≤ 2^n → ∀ p q, route (A.array i).G T p q →
      q.mean (A.order i t B n) ≤ A.score*p.tail k := by
  obtain ⟨m,a⟩ := Sampling.uniform _ (A.secure i) T k
  exact ⟨m,fun n z p q u => (A.tail_bound i t B q z).trans
    (mul_le_mul_of_nonneg_left (a _ _ u) A.score_range.1)⟩

theorem escapes (p : tight P) (T : ℝ) :
    ¬ ∀ n, route (A.array i).G T (P n) (Detector.point (Lattice.site n)) :=
  fun a => lost Lattice.further (Sampling.transport _ (A.secure i) p a)

theorem impossible_flash (T : ℝ) (v : ℕ) :
    ∀ᶠ n in atTop, ¬(A.array i).G.Reach v T (Lattice.site n) := by
  obtain ⟨m,a⟩ := ((A.array i).G.finite_ball (A.secure i) (finite_singleton v) T).bddAbove
  filter_upwards [Lattice.further.eventually (eventually_gt_atTop m)] with n h
  exact fun b => h.not_ge (a (show Lattice.site n ∈ (A.array i).G.ball {v} T from
    ⟨v,mem_singleton _,b⟩))

end Trial

end Calibration
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Calibration.Trial.retained
#print axioms SymmetryOrder.Controller.Calibration.Trial.from_one
#print axioms SymmetryOrder.Controller.Calibration.Trial.precision
#print axioms SymmetryOrder.Controller.Calibration.Trial.escapes
#print axioms SymmetryOrder.Controller.Calibration.Trial.impossible_flash
