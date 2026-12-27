import SymmetryOrder.Directional.Pauli
import SymmetryOrder.Directional.Cofactor

noncomputable section

open Real

namespace SymmetryOrder.Directional.Filtered

open Prediction Rate
open Axes (Six)

namespace Twin

open Pauli Rate.Spin

/-!
# Centered two-level realizations

Every entry is a signed multiple of a single Pauli observable.
One can therefore prove lower bounds already on a commuting family.
-/

def embed (K : Six ℝ) : Six (selfAdjoint M) := fun i => K i • x

theorem project (K : Six ℝ) (i : Fin 6) :
    Axes.read (embed K) i = Axes.read K i • x := by
  fin_cases i <;> norm_num [Axes.read,embed,Axes.pack,smul_smul,add_smul,sub_smul]

theorem variance (a : ℝ) : moment state 1 (a • x) = a^2 := by
  have sq : moment state 1 x = 1 := by
    simp [moment,weight,show star (x:M) = x from x.property,algebra.1,state.unit]
  rw [homogeneous,sq,mul_one]

theorem unbiased (K : Six ℝ) (i : Fin 6) : state.ev (Axes.read (embed K) i) = 0 := by
  rw [project]
  change state.ev (Axes.read K i • (x:M)) = 0
  rw [scale_sa state x.property,means.1,mul_zero]

theorem total (K : Six ℝ) :
    second state 1 (Axes.read (embed K)) = Axes.square (Axes.read K) := by
  unfold second Axes.square
  simp_rw [project,variance]

theorem every_shift (K c : Six ℝ) :
    second state 1 (shift (Axes.read (embed K)) c) =
      Axes.square (Axes.read K) + Axes.square c := by
  rw [offsets state _ (unbiased K),total]

theorem marked (K : Six ℝ) :
    QShape.diagonal state 1 (plane (embed K)) = K 0*K 1-K 3^2 := by
  have plus : (K 0) • x + (K 1) • x = (K 0+K 1) • x := (add_smul ..).symm
  have minus : (K 0) • x - (K 1) • x = (K 0-K 1) • x := (sub_smul ..).symm
  simp only [QShape.diagonal,plane,embed,plus,minus,smul_smul,variance]
  ring

def lin (w : Six ℝ) (z : Six (selfAdjoint M)) := ∑ j, w j • z j
def mixTwo (w : Fin 2 → Six ℝ) : Six ℝ →ₗ[ℝ] (Fin 2 → ℝ) where
  toFun k i := ∑ j, w i j * k j
  map_add' u v := by ext i; simp [mul_add,Finset.sum_add_distrib]
  map_smul' r u := by
    ext i
    simp [Finset.mul_sum,mul_left_comm]

theorem evaluate (w : Fin 2 → Six ℝ) (i : Fin 2) (K : Six ℝ) :
    lin (w i) (Axes.read (embed K)) = (mixTwo w (Axes.read K) i) • x := by
  simp only [lin,project,smul_smul,mixTwo,LinearMap.coe_mk,AddHom.coe_mk,Finset.sum_smul]

end Twin

end SymmetryOrder.Directional.Filtered
