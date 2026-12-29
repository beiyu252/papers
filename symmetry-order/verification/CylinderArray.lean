import LatticePulse

/-!
# Complete causal reach with infinitely many powered contacts per tick

There is no uniform bound on the rate in coordinate time. The clock
and device are calibrated in proper time. Each layer moves arbitrarily
remote local tests. The network recovers the past of every preparation.
Two different preparations also reproduce the same normal source
at all recorded stages and at the terminal limit.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false
variable {A : Type*} [CStarAlgebra A]

namespace Lattice
open SpatialLimit.Shift
open scoped InnerProductSpace ComplexConjugate
local instance (priority := high) : StarModule ℝ M := Shift.starScalar M
local instance (priority := high) : NormOneClass M := Shift.normUnit M
local instance (priority := high) : Module ℝ (selfAdjoint M) := Shift.realAction M


open Real Pointer
open Cylinder (T rate openAt)
open scoped Classical

open Network Route

def area (n j : ℕ) := if openAt n j then Cylinder.ends j else ∅

def system (a : Fin 2) : Network.Array M 0 where
  G := Cylinder.layout
  D := net
  T := T
  port := pulse a
  log j := .pointer (log a j)
  area := area
  sits n j := by
    change area n j ⊆ Cylinder.ends j
    unfold area
    split
    · exact Subset.rfl
    · exact empty_subset _
  matching n i j h := by
    unfold area
    split
    next b =>
      split
      next c => exact Cylinder.apart b c h
      next => simp
    next => simp
  support n j := by
    change (power n j).B ∈ net.atSites (area n j)
    unfold power area
    split
    · exact location j
    · exact one_mem _
  signal n j S x hx hs := by
    by_cases h : openAt n j
    · exact Cylinder.travel h
    · rw [idle a h] at hs
      exact (hs hx).elim
  N _ j := rate j
  future _ _ := Cylinder.future _
  tick _ _ := rfl
  source _ _ := 4*π
  lapse j _ := rate j
  regular _ := ⟨continuousOn_const,continuousOn_const⟩
  reads _ _ := Cylinder.mass.le
  mean _ _ := le_rfl

theorem isolated (a : Fin 2) : (system a).isolated :=
  ⟨Cylinder.covered,fun _ _ => rfl⟩

theorem parallel (a : Fin 2) (n m : ℕ) :
    ∃ j ≥ m, (system a).act n j (P j) ≠ P j := by
  obtain ⟨j,h,k⟩ := Cylinder.many n m
  refine ⟨j,h,?_⟩
  rw [Network.Array.physical]
  exact (gate a k (P j)).trans_ne (moved k.1)

theorem redshift (i : Fin 2) {n j : ℕ} (h : openAt n j) :
    (pulse i n j).frequency * rate j = (2:ℝ)^n/2 := by
  have a := exact_angle i h
  change (pulse i n j).frequency * (rate j*T.step n) = _ at a
  rw [← mul_assoc,Cylinder.step,Endpoint.rem,one_div,inv_pow] at a
  have b : 0 < π*((2:ℝ)^n)⁻¹ := by positivity
  apply mul_right_cancel₀ b.ne'
  rw [a]
  field_simp

theorem unbounded (i : Fin 2) (x : ℝ) :
    ∃ n, ∀ m, ∃ j ≥ m, x < ((system i).port n j).frequency * rate j := by
  have a : Tendsto (fun n : ℕ => (2:ℝ)^n) atTop atTop :=
    tendsto_pow_atTop_atTop_of_one_lt (by norm_num)
  obtain ⟨n,h⟩ := (a.eventually (eventually_gt_atTop (2*x))).exists
  refine ⟨n,fun m => ?_⟩
  obtain ⟨j,b,c⟩ := Cylinder.many n m
  refine ⟨j,b,?_⟩
  change x < (pulse i n j).frequency * rate j
  rw [redshift i c]
  linarith

theorem run_fixed (ω : State M) (f : ℕ → Auto M)
    (h : ∀ n x, ω.ev (f n x) = ω.ev x) (w : List ℕ) (x : M) :
    ω.ev (run f w x) = ω.ev x := by
  induction w with
  | nil => rfl
  | cons n w ih => rw [Route.cons,h,ih]

theorem prepared (i a : Fin 2) (s : ℕ → List ℕ) (n : ℕ) (x : M) :
    (read (prep i)).ev ((system a).trace s n x) = (read (prep i)).ev x := by
  apply run_fixed
  intro t y
  apply run_fixed
  intro j z
  change (read (prep i)).ev ((system a).act t j z) = _
  rw [Network.Array.physical]
  exact unchanged i a t j z

theorem continuous_read (i : Fin 2) : Continuous (read (prep i)).ev := by
  change Continuous (fun x : M => (⟪(prep i:H),(x:Op) (prep i)⟫_ℂ).re)
  have a : Continuous (fun x : M => (x:Op)) := continuous_subtype_val
  exact Complex.continuous_re.comp
    (continuous_const.inner (𝕜 := ℂ) (a.clm_apply continuous_const))

def limit (a : Fin 2) := (system a).system le_rfl (isolated a)

theorem terminal (i a : Fin 2) (x : M) :
    (read (prep i)).ev ((limit a).pull x) = (read (prep i)).ev x := by
  have b := (continuous_read i).continuousAt.tendsto.comp ((limit a).point x)
  exact tendsto_nhds_unique b (by
    apply tendsto_const_nhds.congr'
    exact Eventually.of_forall fun n => (prepared i a (fun _ => List.range n) n x).symm)

theorem recovered (a : Fin 2) :
    Function.Bijective (limit a).pull ∧ determines (limit a).pull ∧ (limit a).preserved :=
  ⟨(system a).bijective le_rfl (isolated a),(system a).history le_rfl (isolated a)⟩

/-- No fitted source is entered into the detector. The setting records
the full normal load on the two pointer outputs, with no reference noise. -/
def meter (a : Fin 2) (n j : ℕ) (r l : ℝ) : Decoder M H where
  u := 0
  passive := le_rfl
  link := system a
  closed := isolated a
  interface := interface
  bench := ⟨0,0,le_rfl⟩
  step := n
  edge := j
  weights _ := 1
  bias := r
  gain := l

def standard {b g : ℝ} (x : 0 ≤ b) (y : 0 < g) : Tag.Reading H :=
  ⟨plate,prep 0,prep 1,marked,b,g,x,y⟩

variable {b g : ℝ} (x : 0 ≤ b) (y : 0 < g)

theorem resolved (a : Fin 2) (n j : ℕ) (r l : ℝ) :
    (meter a n j r l).signal (standard x y) = 3/8 ∧
    (meter a n j r l).error (standard x y) = 0 := by
  constructor
  · rw [Decoder.transmit]
    exact index
  · exact (Port.iff_zero _ _ _).mp accessible

theorem reference :
    (standard x y).source = b+41*g := by
  rw [Tag.Reading.prediction]
  change b+(53-24*√(1-2*(observe (Intrinsic.Exchange.ray (prep 0))
    (Intrinsic.Exchange.ray (prep 1))).I))*g = _
  rw [plate.recover _ _ marked,weight]
  ring

theorem agreement (i a : Fin 2) (n j : ℕ) (r l : ℝ) :
    estimate b g ((meter a n j r l).signal (standard x y)) =
      (power n j).actual (read (prep i)) 0 ↔ b+41*g = 4*π := by
  have c : (meter a n j r l).fits (standard x y) := accessible
  have z : estimate b g ((meter a n j r l).signal (standard x y)) =
      (standard x y).source := ((meter a n j r l).exact_source _).mpr c
  rw [z,reference,(normal i n j).1]

def experiment := observe (read (prep 0)) (read (prep 1))

/-- Each entry here is determined by the two scores at four settings.
The standard may have arbitrary nonnegative bias and positive gain. -/
theorem direct (i a : Fin 2) (n j : ℕ) (r l : ℝ) (q : Bench M) :
    let I := (meter a n j r l).signal (standard x y)
    let reading := q.mean (read (prep i)) experiment I
    reading ((binary j).load (power n j) 0 (fun _ => 1)) = Cylinder.cell.mass ∧
      (reading ((power n j).wired 0 (-1)) - reading ((power n j).wired 0 1))/2 =
        (pulse a n j).frequency := by
  have h := (resolved x y a n j r l).1
  have p : 0 < (meter a n j r l).signal (standard x y) := by rw [h];norm_num
  have u := q.first (read (prep i)) experiment p (h.trans index.symm)
  dsimp only
  rw [u,Meter.normal,(normal i n j).1,Cylinder.mass,u,u,frequency]
  exact ⟨rfl,(normal i n j).2⟩

end Lattice
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Lattice.isolated
#print axioms SymmetryOrder.Controller.Lattice.parallel
#print axioms SymmetryOrder.Controller.Lattice.redshift
#print axioms SymmetryOrder.Controller.Lattice.unbounded
#print axioms SymmetryOrder.Controller.Lattice.run_fixed
#print axioms SymmetryOrder.Controller.Lattice.prepared
#print axioms SymmetryOrder.Controller.Lattice.continuous_read
#print axioms SymmetryOrder.Controller.Lattice.terminal
#print axioms SymmetryOrder.Controller.Lattice.recovered
#print axioms SymmetryOrder.Controller.Lattice.resolved
#print axioms SymmetryOrder.Controller.Lattice.reference
#print axioms SymmetryOrder.Controller.Lattice.agreement
#print axioms SymmetryOrder.Controller.Lattice.direct
