import PhaseField

/-!
# Realizing the quantum network on every admitted motion

Countably many locally finite pulses share each central tick.
The signal test uses an actual causal segment. The elapsed time
is sampled from the moving geometry and is not constant across
different preparations of the classical sector.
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

variable (R : Path)

def cables : Rods where
  loc i := home R + i
  few a b := by
    obtain ⟨n,h⟩ := exists_nat_gt (b-home R)
    refine (finite_lt_nat n).subset ?_
    intro i hi
    have k : (i:ℝ) < n := by linarith [hi.2]
    exact_mod_cast k
  foot := Cylinder.ends
  small := Cylinder.layout.small
  localLinks := Cylinder.layout.localLinks
  left i := home R + i
  right i := home R + i + 1
  width _ := by linarith
  sits i v hv := by
    rcases (Cylinder.belongs _ _).mp hv with h|h <;> simp [h,← add_assoc]

theorem passage {n j : ℕ} (h : openAt n j) :
    R.signal (T.stamp n) (T.stamp (n+1)) (home R + j) (home R + j + 1) := by
  refine ⟨fun t => home R + Cylinder.path n j t,fun _ => (T.step n)⁻¹,?_,?_,?_⟩
  · simp [Cylinder.path]
  · dsimp only
    rw [Cylinder.path,show T.stamp (n+1)-T.stamp n = T.step n from rfl,
      div_self (Cylinder.step_pos n).ne',add_assoc]
  intro t ht
  constructor
  · simpa only [one_div,one_mul] using (((((hasDerivAt_id' t).sub_const (T.stamp n)).div_const
      (T.step n)).const_add (j:ℝ)).const_add (home R)).hasDerivWithinAt
      (s := Icc (T.stamp n) (T.stamp (n+1)))
  · have a := Cylinder.step_pos n
    have b := bound R (Material.Timeline.included T n ht)
    have d : (T.step n)⁻¹ < j := by
      rw [inv_eq_one_div,div_lt_iff₀ a]
      exact (show (1:ℝ) < π by linarith [pi_gt_three]).trans_le (Cylinder.period h)
    apply pow_le_pow_left₀ (inv_nonneg.mpr a.le) _ 2
    have v : (j:ℝ) ≤ Cylinder.path n j t := le_add_of_nonneg_right
      (div_nonneg (sub_nonneg.mpr ht.1) a.le)
    exact le_trans (by linarith only [b,v,d])
      (Cylinder.size (home R + Cylinder.path n j t - R.a t))

def speed (n j : ℕ) := R.lapse (T.stamp n) (home R + j)

def port (i : Fin 2) (n j : ℕ) : Contact M 0 :=
  {pulse i n j with
    h := speed R n j * T.step n
    duration := mul_nonneg (Cylinder.pos _).le (T.step_nn _)}

theorem frequency (i : Fin 2) (n j : ℕ) : (port R i n j).frequency = freq n j :=
  Lattice.frequency i n j

theorem rests (i : Fin 2) {n j : ℕ} (h : ¬openAt n j) (x : M) :
    star (port R i n j).pulse * x * (port R i n j).pulse = x := by
  rw [Contact.read_pulse,Turn.read,Contact.signed,frequency,freq,if_neg h,zero_mul]
  simp [ClosedChannel.Pulse.gate]

def setup (i : Fin 2) : Rig M 0 where
  L := field R i
  K := supply R i
  W := cables R
  T := T
  D := net
  port := port R i
  material n e := by
    change Tube.piece i (T.stamp n) (home R + e - home R) =
      Material.sample (pulse i n e)
    rw [Tube.piece,add_sub_cancel_left,Nat.floor_natCast,Tube.epoch]
  rods _ _ := rfl
  rate := speed R
  clock n j := ⟨_,left_mem_Icc.mpr (T.mono (Nat.le_succ n)),
    _,left_mem_Icc.mpr ((cables R).width j).le,rfl⟩
  tick _ _ := rfl
  area := Lattice.area
  sits := (system i).sits
  matching := (system i).matching
  support := (system i).support
  crosses n j U x hx ha := by
    rw [actual]
    by_cases h : openAt n j
    · exact Or.inl (passage R h)
    · rw [rests R i h] at ha
      exact (ha hx).elim

theorem closed (i : Fin 2) : (setup R i).closed := fun _ _ => rfl

theorem local_test {D : Drive} (h : D.operates R) (i : Fin 2) (x : ℝ) :
    (supply R i).station D x := by
  intro t
  rw [LineField.local_phase,realize,agree]
  change R.current t x = _
  rw [Path.current,(D.equation _).mp h,mul_comm]

def family (i : Fin 2) (D : Drive) : Hybrid.Family M 0 D where
  T := T
  paths := {R | D.operates R}
  rig p := setup p.1 i
  times _ := rfl
  realized p := actual p.1 i
  control p := local_test p.1 p.2 i 0
  sealed p := closed p.1 i

theorem first (i : Fin 2) (D : Drive) : (family i D).start = 0 := stamp
theorem last (i : Fin 2) (D : Drive) : (family i D).finish = 2*π := rfl

theorem switch (i : Fin 2) (p : State M) :
    let Y := family i Pair.drive
    ∃ x y : State (Y.labels Y.start → M),
      Hybrid.S x y = 0 ∧ Hybrid.O x y = 1/2 ∧
        Hybrid.S (x.along (Y.transport le_rfl)) (y.along (Y.transport le_rfl)) = 1/2 ∧
        Hybrid.O (x.along (Y.transport le_rfl)) (y.along (Y.transport le_rfl)) = 0 ∧
        ∃ r s : Y.paths, x = Hybrid.atPhase (Y.index Y.start r) p ∧
          y = Hybrid.atPhase (Y.index Y.start s) p := by
  intro Y
  let r : Y.paths := ⟨Pair.ray 0,Pair.parallel.1⟩
  let s : Y.paths := ⟨Pair.ray π,Pair.parallel.2⟩
  have b : |r.val.a Y.start| = |s.val.a Y.start| :=
    (Pair.visible _).mpr (first i _)
  have c : |r.val.a Y.finish| ≠ |s.val.a Y.finish| := by
    change |(Pair.ray 0).a (2*π)| ≠ |(Pair.ray π).a (2*π)|
    rw [Ne,Pair.visible]
    positivity
  obtain ⟨f,g,h,k⟩ := Y.exchange le_rfl p r s (Pair.distinct _) b c
  exact ⟨_,_,f,g,h,k,r,s,rfl,rfl⟩

end Instrument

end Moving
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Moving.Instrument.passage
#print axioms SymmetryOrder.Controller.Moving.Instrument.frequency
#print axioms SymmetryOrder.Controller.Moving.Instrument.rests
#print axioms SymmetryOrder.Controller.Moving.Instrument.closed
#print axioms SymmetryOrder.Controller.Moving.Instrument.local_test
#print axioms SymmetryOrder.Controller.Moving.Instrument.first
#print axioms SymmetryOrder.Controller.Moving.Instrument.last
#print axioms SymmetryOrder.Controller.Moving.Instrument.switch
