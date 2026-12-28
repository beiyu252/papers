import SymmetryOrder.Intrinsic.Nonlinear
import Mathlib.Analysis.SpecialFunctions.Log.Deriv
import Mathlib.MeasureTheory.Measure.MeasureSpace

noncomputable section

open Set Real MeasureTheory Filter Topology

namespace SymmetryOrder.Intrinsic

open Directional.Axes

/-!
# Marked lengths on a volume, with no chosen surfaces

A geometry protocol reads the same length field at all sites. The
volume, orthonormal axes and intrinsic curvature use the full
spatial field. A marked vector is frozen in taking its derivative.
The clock may depend on both time and position.
-/

structure Rulers (X V : Type*) [MeasurableSpace X] where
  length : ℝ → X → V → ℝ
  lapse : ℝ → X → ℝ
  clock : ∀ t x, 0 < lapse t x
  axis : (X → V → ℝ) → X → Fin 6 → V
  curvature : (X → V → ℝ) → X → Six ℝ
  volume : (X → V → ℝ) → Measure X

namespace Rulers

variable {X V : Type*} [MeasurableSpace X] (R : Rulers X V)

def spatial (t : ℝ) := R.curvature (R.length t)
def measure (t : ℝ) := R.volume (R.length t)
def rod (t : ℝ) (x : X) (i : Fin 6) (s : ℝ) :=
  R.length s x (R.axis (R.length t) x i)
def ready (t : ℝ) : Prop := ∀ x i, 0 < R.rod t x i t ∧ DifferentiableAt ℝ (R.rod t x i) t

def speeds (t : ℝ) (x : X) : Six ℝ := fun i =>
  deriv (fun s => log (R.rod t x i s)) t / R.lapse t x

def tensor (t : ℝ) (x : X) := Directional.Axes.decode (R.speeds t x)
def measured (t : ℝ) (x : X) := gauss (R.spatial t x) (R.tensor t x)

theorem formula {t : ℝ} (h : R.ready t) (x : X) (i : Fin 6) :
    R.speeds t x i = deriv (R.rod t x i) t / (R.lapse t x * R.rod t x i t) := by
  obtain ⟨hp,hd⟩ := h x i
  rw [speeds,(hd.hasDerivAt.log hp.ne').deriv]
  ring

theorem exact_tensor {t : ℝ} (h : R.ready t) (x : X) (K : Six ℝ) :
    R.tensor t x = K ↔ ∀ i, HasDerivAt (R.rod t x i)
      (Directional.Axes.read K i * (R.lapse t x * R.rod t x i t)) t := by
  constructor
  · intro e i
    rw [← e,tensor,onto,R.formula h]
    have a := R.clock t x
    obtain ⟨b,hd⟩ := h x i
    rw [div_mul_cancel₀ _ (by positivity)]
    exact hd.hasDerivAt
  intro f
  have eq : R.speeds t x = Directional.Axes.read K := by
    funext i
    rw [R.formula h,(f i).deriv,mul_div_cancel_right₀ _ (mul_pos (R.clock t x) (h x i).1).ne']
  rw [tensor,eq,inverse]

def fixed (J : Set ℝ) : Prop :=
  ∀ s ∈ J, ∀ t ∈ J, ∀ x v, R.length s x v = R.length t x v

variable {J : Set ℝ} (o : IsOpen J) (f : R.fixed J)

include o f in
theorem stopped {t : ℝ} (ht : t ∈ J) (x : X) : R.tensor t x = 0 := by
  have e : R.speeds t x = 0 := by
    funext i
    have h : (fun s => log (R.rod t x i s)) =ᶠ[𝓝 t] (fun _ => log (R.rod t x i t)) := by
      filter_upwards [o.mem_nhds ht] with s hs
      rw [rod,rod,f s hs t ht]
    rw [speeds,h.deriv_eq]
    simp
  rw [tensor,e]
  funext i
  fin_cases i <;> simp [Directional.Axes.decode,mean,diag,cross]

include o f in
theorem rigid {s t : ℝ} (hs : s ∈ J) (ht : t ∈ J) :
    R.measure s = R.measure t ∧ R.measured s = R.measured t := by
  have h : R.length s = R.length t := funext fun x => funext fun v => f s hs t ht x v
  refine ⟨congrArg R.volume h,?_⟩
  funext x
  rw [measured,measured,R.stopped o f hs,R.stopped o f ht,spatial,spatial,h]

end Rulers

end SymmetryOrder.Intrinsic
