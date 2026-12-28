import SymmetryOrder.Intrinsic.NullTest
import SymmetryOrder.Directional.Conservation

noncomputable section

open Real

namespace SymmetryOrder.Intrinsic

open Directional Directional.Axes Rate

/-!
# Nonlinear symmetry and order gains

At the transmitter only the rates enter setting. The offset wire
is independently programmable. C is measured by spatial instruments.
The receiver needs neither the input tensor nor a history label.
-/

def setting (H : Six ℝ) := (3:ℝ) • cof H
def counter (C : Six ℝ) (a : ℝ) : Six ℝ := fun i => -3 * Axes.read C i - a

def infer (G k i plus minus : ℝ) :=
  (√(max (squared i plus) (squared i minus)) - k) / (8*π*G)

variable {V : Type*} [AddCommGroup V] [Module ℝ V] (P : Experiment V)

def sym (H c : Six ℝ) := S P (setting H) c
def ord (H c : Six ℝ) := O P (setting H) c
def gain (H c : Six ℝ) := sym P H c + ord P H c

theorem sum (H c : Six ℝ) : gain P H c = P.I := (formula P (setting H) c).2.2

theorem separate (C H : Six ℝ) (a : ℝ) :
    Axes.read (setting H) - counter C a = biased (gauss C H) a := by
  funext i
  simp only [Pi.sub_apply,counter,setting,read_three,biased,rays,read_sum]
  ring

theorem predictions (C H : Six ℝ) (a : ℝ) :
    let d := (trace3 (gauss C H)+a)^2+spread (gauss C H)
    sym P H (counter C a) = P.I/(1+d) ∧
    ord P H (counter C a) = d * P.I/(1+d) := by
  dsimp only
  rw [sym,ord,(formula P _ _).1,(formula P _ _).2.1,signal,Axes.dist,separate,scalar]
  exact ⟨rfl,rfl⟩

def screen (G k i : ℝ) (C H : Six ℝ) :=
  infer G k i (sym P H (counter C k)) (sym P H (counter C (-k)))

variable {i : ℝ} (hi : 0 < i) (law : ∀ H c, gain P H c = i)
include hi law

theorem recover (C H : Six ℝ) (a : ℝ) :
    squared i (sym P H (counter C a)) = (trace3 (gauss C H)+a)^2 + spread (gauss C H) := by
  have h : P.I = i := (sum P 0 0).symm.trans (law 0 0)
  rw [sym,(formula P _ _).1,h,congrFun (calibrated hi _).2,Axes.dist,separate,scalar]

theorem decode (G : ℝ) {k : ℝ} (hk : 0 ≤ k) (C H : Six ℝ) :
    screen P G k i C H = density G k (gauss C H) := by
  rw [screen,infer,recover P hi law,recover P hi law,max_pair hk]
  rfl

theorem agreement {G k : ℝ} (hg : 0 < G) (hk : 0 ≤ k) {L : Bank}
    (h : Tests L) (C H : Six ℝ) (e : ℝ) :
    pass L G k (gauss C H) e ↔ e = screen P G k i C H := by
  rw [decode P hi law G hk,physical hg hk h]

end SymmetryOrder.Intrinsic
