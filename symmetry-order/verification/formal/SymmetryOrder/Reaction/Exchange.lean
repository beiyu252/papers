import SymmetryOrder.Reaction.Precession
import SymmetryOrder.Reaction.Pauli
import SymmetryOrder.Intrinsic.BlindPast

noncomputable section

open Real Set Topology Filter
open scoped ContDiff

namespace SymmetryOrder.Reaction.Release

open Intrinsic.Delay

/-!
# A closed Einstein–scalar–qubit system

The scalar has kinetic energy. The entire interaction potential
comes from a volume dependent qubit Hamiltonian. Removing the
qubit removes both its stress and its force on the scalar.
-/

def level (r : Tri) := (3/4:ℝ) + r.2.2/2
def drive (x : ℝ) := axis (3*V x/4) (V x/2)
def generator (a x : ℝ) := Cell.scaled (a^3) (drive x)
def e (x y : ℝ) (r : Tri) := y^2/2+(drive x).mean r
def p (x y : ℝ) (r : Tri) := y^2/2-(drive x).mean r

theorem mean (x : ℝ) (r : Tri) : (drive x).mean r = level r * V x := by
  simp [drive,Meter.mean,inner3,axis,level]
  ring

theorem lower (x : ℝ) : 36 ≤ V x := by
  nlinarith [potential x,(amplitude x).1]

theorem source (x y : ℝ) {r : Tri} (h : ball r) :
    9 ≤ (drive x).mean r ∧ |p x y r| ≤ e x y r := by
  have t : 1/4 ≤ level r := by
    unfold level
    linarith [(abs_le.mp (bounds h).2.2).1]
  have u : 9 ≤ (drive x).mean r := by
    rw [mean]
    nlinarith [lower x]
  refine ⟨u,?_⟩
  rw [abs_le,e,p]
  constructor <;> nlinarith [sq_nonneg y]

theorem virtual_scalar (a x : ℝ) (r : Tri) :
    HasDerivAt (fun z => (generator a z).mean r) (a^3*level r*deriv V x) x := by
  simp only [generator,Cell.scale_mean,mean,(dV x).deriv,mul_assoc]
  exact ((dV x).const_mul (level r)).const_mul _

theorem virtual_volume (n x : ℝ) (r : Tri) :
    HasDerivAt (fun m => (Cell.scaled m (drive x)).mean r) ((drive x).mean r) n := by
  simp only [Cell.scale_mean]
  simpa only [one_mul] using (hasDerivAt_id' n).mul_const ((drive x).mean r)

structure Closed (a h x y : ℝ → ℝ) (r : ℝ → Tri) : Prop where
  size : ∀ t, 0 < a t
  state : ∀ t, ball (r t)
  geometry : ∀ t, HasDerivAt a (h t * a t) t
  scalar : ∀ t, HasDerivAt x (y t) t
  constraint : ∀ t, 3*h t^2 = e (x t) (y t) (r t)
  space : ∀ t, HasDerivAt h (-(3*h t^2+p (x t) (y t) (r t))/2) t
  force : ∀ t, HasDerivAt y (-3*h t*y t-level (r t)*deriv V (x t)) t
  spin : ∀ t, HasDerivAt r (turn (generator (a t) (x t)).v (r t)) t

section Work

variable {a h x y : ℝ → ℝ} {r : ℝ → Tri} (q : Closed a h x y r)
include q

theorem fixed_level (s t : ℝ) : level (r s) = level (r t) := by
  have z (w : ℝ) : HasDerivAt (fun u => (r u).2.2) 0 w := by
    simpa [turn,wedge,generator,drive,axis,Cell.scaled] using sndD (sndD (q.spin w))
  unfold level
  rw [Flow.steady isOpen_univ isPreconnected_univ
    (fun u _ => z u) (mem_univ s) (mem_univ t)]

theorem exchange (t : ℝ) :
    HasDerivAt (fun u => (drive (x u)).mean (r u)) (level (r t)*deriv V (x t)*y t) t := by
  have z : (fun u => (drive (x u)).mean (r u)) = (fun u => level (r t)*V (x u)) := by
    funext u
    rw [mean,fixed_level q u t]
  rw [z,(dV _).deriv,mul_assoc]
  exact ((dV (x t)).comp t (q.scalar t)).const_mul _

theorem continuity (t : ℝ) :
    HasDerivAt (fun u => e (x u) (y u) (r u)) (-3*h t*(y t)^2) t := by
  convert (((q.force t).pow 2).div_const 2).add (exchange q t) using 1
  norm_num
  ring

theorem pressure_work (t : ℝ) :
    HasDerivAt (fun u => a u^3*e (x u) (y u) (r u))
      (-p (x t) (y t) (r t) * (3*h t*a t^3)) t := by
  convert ((q.geometry t).pow 3).mul (continuity q t) using 1
  norm_num [p,e]
  ring

theorem essential (t : ℝ) : 3*h t^2 ≠ (y t)^2/2 := by
  have v := (source (x t) (y t) (q.state t)).1
  rw [q.constraint t,e]
  linarith

end Work
end SymmetryOrder.Reaction.Release
