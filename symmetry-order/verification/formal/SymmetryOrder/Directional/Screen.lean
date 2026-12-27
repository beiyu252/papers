import SymmetryOrder.Directional.Gains
import SymmetryOrder.Directional.Lengths
import SymmetryOrder.Rate.Envelope

noncomputable section

open Real MeasureTheory
open scoped ENNReal

namespace SymmetryOrder.Directional.Survey

open Prediction Rate Rate.Directions
open Axes (Six)

/-!
# From a transported gain to the surface reading

Only the old sum and later symmetry gains are sent to the decoder.
The spatial channel is specified by the intrinsic and outward data.
The independent response rule F enters only on the right of the theorem.
-/

variable {X V : Type*} [MeasurableSpace X] [AddCommGroup V] [Module ℝ V]
    {A : Type*} [AddCommGroup A] [Module ℝ A]

def fromGains (s : Screen X) (G i : ℝ) (g : X → Six ℝ → ℝ) :=
  ∫ x, s.R/(2*G)*(s.k x + Axes.sectional (Axes.reconstruct i (g x)) - det (s.Z x)) ∂s.μ

def pattern (r : Rods X V) (t : ℝ) (n : X → V) (U : Experiment A) (x : X) :=
  Axes.S U (Axes.atRod r t x (n x))

def fromLengths (r : Rods X V) (t : ℝ) (n : X → V) (G : ℝ) :=
  let s := r.screen t
  ∫ x, s.R/(2*G) * (s.k x + Axes.sectional (Axes.atRod r t x (n x)) - det (s.Z x)) ∂s.μ

variable {i : ℝ} {U : Experiment A}

theorem earlier (hi : 0 < i)
    (same : ∀ K c, Axes.S U K c + Axes.O U K c = i)
    (K : Six ℝ) : Axes.reconstruct i (Axes.S U K) = K := by
  have h : U.I = i := (Axes.formula U K 0).2.2.symm.trans (same K 0)
  have he : Axes.S U K = Axes.signal i (Axes.read K) :=
    funext fun a => (Axes.formula U K a).1.trans (by rw [h])
  rw [he,Axes.seven hi]

theorem surface (r : Rods X V) (t : ℝ) (n : X → V) (G : ℝ) (hi : 0 < i)
    (same : ∀ K c, Axes.S U K c + Axes.O U K c = i) :
    fromGains (r.screen t) G i (pattern r t n U) = fromLengths r t n G := by
  unfold fromGains fromLengths pattern
  simp_rw [earlier hi same]

theorem gravity (r : Rods X V) (t : ℝ) (n : X → V) (G : ℝ) (h : r.Local)
    {F : Rule} (f : Tests G (r.screen t).R F) :
    fromLengths r t n G = (r.screen t).calibrated F := by
  unfold fromLengths Screen.calibrated
  simp_rw [f.resolve,← Axes.shear_section,Axes.restrict r h t]

theorem static (r : Rods X V) (f : r.room.fixed) (n : X → V) (t : ℝ) (c : Six ℝ) (x : X)
    (P : Experiment A) :
    pattern r t n P x c = P.I/(1+Axes.square (-c)) ∧ Axes.O P (Axes.atRod r t x (n x)) 0 = 0 := by
  have e : Axes.read (0 : Six ℝ) = 0 := by funext k; fin_cases k <;> simp [Axes.read]
  rw [pattern,Axes.fixed r f,(Axes.formula P _ _).1,(Axes.formula P _ _).2.1,
    Axes.signal,Axes.dist,Axes.dist,e,zero_sub,sub_zero]
  simp [Axes.square]

end SymmetryOrder.Directional.Survey
