import SymmetryOrder.Kasner.Spectrum

noncomputable section

open Real

namespace SymmetryOrder.Kasner.Spectrum

/-!
# The determinant polynomial from three unshifted symmetry gains

Neither the estimator nor the definition of the gain takes the
gravitational observable or a choice of surface as input.
-/

open Directional Directional.Axes Rate

abbrev Input := ℝ × ℝ × ℝ

variable {V : Type*} [AddCommGroup V] [Module ℝ V] (P : Experiment V)

def report (K : Six ℝ) : Input :=
  (S P K 0,S P (shifted K) 0,S P (bend 1 (shear K)) 0)

def mean (i : ℝ) (a : Input) := (1+squared i a.1 - squared i a.2.1)/2
def normSq (i : ℝ) (a : Input) := 15/2*(squared i a.1 - mean i a ^ 2)
def cubic (i : ℝ) (a : Input) := (15*squared i a.2.2 - 2*normSq i a - 2*normSq i a^2)/12
def recover (i : ℝ) (a : Input) := poly (mean i a) (normSq i a) (cubic i a)

variable {i : ℝ} (hi : 0 < i) (law : ∀ K c, S P K c + O P K c = i)
include hi law

theorem unpack (K : Six ℝ) : squared i (S P K 0) = square (read K) := by
  have h : P.I = i := (formula P K 0).2.2.symm.trans (law K 0)
  rw [(formula P K 0).1,h,(calibrated hi _).1]

theorem read_three (K : Six ℝ) :
    mean i (report P K) = theta K ∧
    normSq i (report P K) = Axes.frobenius (shear K) ∧
    cubic i (report P K) = (mat (shear K)).det := by
  have e : mean i (report P K) = theta K := by
    rw [mean]
    dsimp only [report]
    rw [unpack P hi law,unpack P hi law,shift]
    ring
  have f : normSq i (report P K) = Axes.frobenius (shear K) := by
    rw [normSq,e]
    dsimp only [report]
    rw [unpack P hi law,Axes.split]
    ring
  refine ⟨e,f,?_⟩
  rw [cubic,f]
  dsimp only [report]
  rw [unpack P hi law,response (trace_free K)]
  ring

theorem characteristic (K : Six ℝ) (z : ℝ) :
    recover i (report P K) z = (z • (1 : Mat) - mat K).det := by
  obtain ⟨a,b,c⟩ := read_three P hi law K
  rw [recover,a,b,c,polynomial]

end SymmetryOrder.Kasner.Spectrum
