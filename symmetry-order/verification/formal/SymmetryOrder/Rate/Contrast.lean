import SymmetryOrder.Rate.QuantumRate
import SymmetryOrder.Rate.QuantumProbe
import SymmetryOrder.Prediction.MatrixStates
import Mathlib.Tactic.FinCases

noncomputable section

namespace SymmetryOrder.Rate

open Prediction

/-!
# A contrast can be blind to a nonzero second moment

With a perfect label Z and an anticommuting binary rate U, the
Jordan graph contains the unrestricted optimum for every gain.
An independent copy responds to U² = 1 at every nonzero gain.
-/

variable {A : Type*} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]

theorem blind (p q ω : State A) (Z U : selfAdjoint A)
    (hp : p.ev Z = 1) (hq : q.ev Z = -1)
    (hz : (Z:A)*Z = 1) (hu : (U:A)*U = 1) (hc : (U:A)*Z+(Z:A)*U = 0) (l : ℝ) :
    let P := observe p q
    P.I = 1/2 ∧ coherent P (jordan U) l = 1/2 ∧ remainder P (jordan U) l = 0 ∧
    moment ω 1 U = 1 ∧ reading ω 1 P U l = 1/(2*(1+l^2)) := by
  let P := observe p q
  have hv : jordan U Z = 0 := by
    apply Subtype.ext
    change (1/2:ℝ) • ((U:A)*Z+(Z:A)*U) = (0:A)
    rw [hc,smul_zero]
  have ha : (Z,(0 : selfAdjoint A)) ∈ graph (jordan U) l := by
    change (0 : selfAdjoint A) = l • jordan U Z
    rw [hv,smul_zero]
  have e := P.pair.test _ ha
  rw [P.pooled,P.trial.zero] at e
  have ez : P.trial.gain Z = 1 := by
    change 2*((p.ev Z-q.ev Z)/2)-(p.ev ((Z:A)*Z)+q.ev ((Z:A)*Z))/2 = _
    rw [hp,hq,hz,p.unit,q.unit]
    norm_num
  rw [ez] at e
  have ef := P.pair.nested (graph (jordan U) l) ⊤ le_top
  change coherent P (jordan U) l ≤ P.pair.total at ef
  rw [P.all_scores] at ef
  change coherent P (jordan U) l ≤ P.I at ef
  rw [sub_zero] at e
  change (1:ℝ)/2 ≤ coherent P (jordan U) l at e
  have hI : P.I = 1/2 := by linarith [P.bounds.2]
  have hs : coherent P (jordan U) l = 1/2 := by linarith
  have hm : moment ω 1 U = 1 := by
    simp [moment,weight,show star (U:A) = U from U.property,hu,ω.unit]
  refine ⟨hI,hs,?_,hm,?_⟩
  · linarith [partition P (jordan U) l]
  · rw [reading,(pair_mean _ _ _).1,hm,show (observe p q).I = 1/2 from hI]
    field_simp

namespace Spin
open Matrix

abbrev M := Kraus.Mat (Fin 2)

def basisState (k : Fin 2) : State M where
  ev := {
    toFun := fun m => (m k k).re
    map_zero' := by simp
    map_add' := by intros; simp
  }
  unit := by simp
  positive m := by
    change 0 ≤ ((mᴴ * m) k k).re
    simp only [Matrix.mul_apply,Fin.sum_univ_two,Matrix.conjTranspose_apply,
      Complex.add_re,Complex.mul_re,Complex.star_def,Complex.conj_re,Complex.conj_im]
    nlinarith [sq_nonneg (m 0 k).re,sq_nonneg (m 0 k).im,
      sq_nonneg (m 1 k).re,sq_nonneg (m 1 k).im]

def z : selfAdjoint M :=
  ⟨!![1,0;0,-1],by
    change (!![1,0;0,-1] : M)ᴴ = _
    ext i j
    fin_cases i <;> fin_cases j <;> simp⟩

def x : selfAdjoint M :=
  ⟨!![0,1;1,0],by
    change (!![0,1;1,0] : M)ᴴ = _
    ext i j
    fin_cases i <;> fin_cases j <;> simp⟩

theorem example_spin (l : ℝ) :
    let P := observe (basisState 0) (basisState 1)
    let ω := MatrixStates.white (Fin 2)
    P.I = 1/2 ∧ coherent P (jordan x) l = 1/2 ∧ remainder P (jordan x) l = 0 ∧
      moment ω 1 x = 1 ∧ reading ω 1 P x l = 1/(2*(1+l^2)) := by
  apply blind _ _ _ z
  · simp [basisState,z]
  · simp [basisState,z]
  all_goals
    ext i j
    fin_cases i <;> fin_cases j <;> simp [z,x,Matrix.mul_apply,Fin.sum_univ_two]

end Spin

end SymmetryOrder.Rate
