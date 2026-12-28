import SymmetryOrder.Intrinsic.Tidal
import SymmetryOrder.Intrinsic.ShellLaw

noncomputable section

open Set Real Filter Topology

namespace SymmetryOrder.Intrinsic.Spherical.Tidal

open Prediction Rate
open Directional.Berger Index

/-!
# Getting the two derivatives from neighbouring measurements

The angular channel uses signed gains. Two short sweeps give actual
derivatives of its readout. No mass derivative is measured.
-/

structure Event where
  R : ℝ
  j : Jet
  pos : 0 < R
  length : j.l = 1/R^2

def angularSignal (R u b : ℝ → ℝ) (s : ℝ) := 1/(R s)^2 + u s^2 - b s^2

theorem rate {R u b : ℝ → ℝ} {s a x y : ℝ} (h : 0 < R s)
    (r : HasDerivAt R (a*R s) s) (f : HasDerivAt u x s) (g : HasDerivAt b y s) :
    HasDerivAt (angularSignal R u b)
      (-2*a*(1/R s^2)+2*u s*x-2*b s*y) s := by
  have n : (R^2) s ≠ 0 := by change (R s)^2 ≠ 0; positivity
  have e := ((((r.pow 2).inv n).add (f.pow 2)).sub (g.pow 2))
  have w : angularSignal R u b = (R^2)⁻¹ + u^2 - b^2 := by
    funext z
    change 1/R z^2 + u z^2 - b z^2 = (R z^2)⁻¹ + u z^2 - b z^2
    rw [one_div]
  rw [w]
  convert e using 1
  simp only [Pi.pow_apply,Nat.cast_ofNat]
  field_simp
  ring

variable {V : Type*} [AddCommGroup V] [Module ℝ V]

structure Probe (V : Type*) [AddCommGroup V] [Module ℝ V] (e : Event) where
  sample : ℝ → Event
  origin : sample 0 = e
  apparatus : ℝ → Experiment V

namespace Probe

variable {e : Event} (A : Probe V e)

def tuned (i : ℝ) := ∀ t H c, gain (A.apparatus t) H c = i
def trace (i : ℝ) (s : ℝ) := message (A.apparatus s) i (A.sample s).j

def aligned (a x y : ℝ) :=
  HasDerivAt (fun s => (A.sample s).R) (a*e.R) 0 ∧
  HasDerivAt (fun s => (A.sample s).j.u) x 0 ∧
  HasDerivAt (fun s => (A.sample s).j.b) y 0

def time := A.aligned e.j.u e.j.Tu e.j.Tb
def space := A.aligned e.j.b e.j.Xu e.j.Xb

variable {i : ℝ} (hi : 0 < i) (t : A.tuned i)
include hi t

theorem output (s : ℝ) : A.trace i s = (A.sample s).j.round :=
  angular _ hi (t s) _

theorem slope {a x y : ℝ} (r : A.aligned a x y) :
    HasDerivAt (A.trace i) (-2*a*e.j.l+2*e.j.u*x-2*e.j.b*y) 0 := by
  obtain ⟨h,f,g⟩ := r
  have l : A.trace i = angularSignal (fun s => (A.sample s).R)
      (fun s => (A.sample s).j.u) (fun s => (A.sample s).j.b) := by
    funext s
    rw [A.output hi t,Jet.round,angularSignal,(A.sample s).length]
  rw [l]
  have p : 0 < (A.sample 0).R := (A.sample 0).pos
  have y' : HasDerivAt (fun s => (A.sample s).R) (a*(A.sample 0).R) 0 := by
    rw [A.origin]
    exact h
  have z := rate p y' f g
  rw [A.origin,← e.length] at z
  exact z

variable (B : Probe V e)

def amount (G i : ℝ) :=
  weigh G (A.trace i 0) (deriv (A.trace i) 0) (deriv (B.trace i) 0)

theorem read (w : B.tuned i) (a : A.time) (b : B.space) (v : emptyOrbit e.j) (G : ℝ) :
    A.amount B G i = Jet.mass G e.R (e.R*e.j.u) (e.R*e.j.b) := by
  rw [amount,A.output hi t,A.origin,(A.slope hi t a).deriv,(B.slope hi w b).deriv]
  exact exact_mass v e.pos e.length G

end Probe
end SymmetryOrder.Intrinsic.Spherical.Tidal
