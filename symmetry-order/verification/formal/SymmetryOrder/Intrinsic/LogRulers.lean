import SymmetryOrder.Intrinsic.Complete
import SymmetryOrder.Intrinsic.QuantumSignals

noncomputable section

open MeasureTheory Set Filter Topology

namespace SymmetryOrder.Intrinsic.Operator

open Directional Prediction
open Directional.Axes (Six)

/-!
# Operator log lengths

The log-length signals are bounded self-adjoint operators in a
common history representation. A fixed history state is used to
evaluate them at all times. The rates at different instants need not commute.
The lapse here is a positive real clock field.
-/

structure Geometry (A X V : Type*) [CStarAlgebra A] where
  logs : ℝ → X → V → selfAdjoint A
  lapse : ℝ → X → ℝ
  clock : ∀ t x, 0 < lapse t x
  axis : (X → V → selfAdjoint A) → X → Fin 6 → V
  spatial : (X → V → selfAdjoint A) → X → Six (selfAdjoint A)
  amplitude : (X → V → selfAdjoint A) → X → A

namespace Geometry

variable {A X V : Type*} [CStarAlgebra A] (R : Geometry A X V)

def rod (t : ℝ) (x : X) (i : Fin 6) (s : ℝ) :=
  R.logs s x (R.axis (R.logs t) x i)

def ready (t : ℝ) := ∀ x i, DifferentiableAt ℝ (R.rod t x i) t
def speeds (t : ℝ) (x : X) : Six (selfAdjoint A) :=
  fun i => (R.lapse t x)⁻¹ • deriv (R.rod t x i) t
def tensor (t : ℝ) (x : X) := Axes.decode (R.speeds t x)
def field (t : ℝ) (x : X) := curvature (R.spatial (R.logs t) x) (R.tensor t x)
def volume (t : ℝ) := R.amplitude (R.logs t)
def fixed (J : Set ℝ) := ∀ s ∈ J, ∀ t ∈ J, ∀ x v, R.logs s x v = R.logs t x v

theorem exact_tensor {t : ℝ} (h : R.ready t) (x : X) (K : Six (selfAdjoint A)) :
    R.tensor t x = K ↔ ∀ i, HasDerivAt (R.rod t x i) (R.lapse t x • Axes.read K i) t := by
  constructor
  · intro e i
    rw [← e,tensor,Axes.onto,speeds,smul_inv_smul₀ (R.clock t x).ne']
    exact (h x i).hasDerivAt
  intro f
  have p : R.speeds t x = Axes.read K := by
    funext i
    rw [speeds,(f i).deriv,inv_smul_smul₀ (R.clock t x).ne']
  rw [tensor,p,Axes.inverse]

variable {J : Set ℝ} (o : IsOpen J) (f : R.fixed J)
include o f

theorem stopped {t : ℝ} (ht : t ∈ J) (x : X) : R.tensor t x = 0 := by
  have e : R.speeds t x = 0 := by
    funext i
    have h : R.rod t x i =ᶠ[𝓝 t] (fun _ => R.rod t x i t) := by
      filter_upwards [o.mem_nhds ht] with s hs
      rw [rod,rod,f s hs t ht]
    rw [speeds,h.deriv_eq]
    simp
  rw [tensor,e]
  funext i
  fin_cases i <;> simp [Axes.decode,Axes.mean,Axes.diag,Axes.cross]

theorem rigid {s t : ℝ} (hs : s ∈ J) (ht : t ∈ J) :
    R.volume s = R.volume t ∧ R.field s = R.field t := by
  have h : R.logs s = R.logs t := funext fun x => funext fun v => f s hs t ht x v
  refine ⟨congrArg R.amplitude h,?_⟩
  funext x
  rw [field,field,R.stopped o f hs,R.stopped o f ht,h]

end Geometry
end SymmetryOrder.Intrinsic.Operator
