import SymmetryOrder.Rate.Contrast

noncomputable section

namespace SymmetryOrder.Rate.Spin

open Prediction Matrix

/-!
# Filter then rate versus rate then filter

The state has diagonal weights 3/4 and 1/4. B is 2I+Z.
Both orderings are positive readouts. They need not coincide.
-/

def biased : State M where
  ev := {
    toFun m := (3*(basisState 0).ev m + (basisState 1).ev m)/4
    map_zero' := by simp
    map_add' a b := by rw [map_add,map_add]; ring
  }
  unit := by
    change (3*(basisState 0).ev 1 + (basisState 1).ev 1)/4 = _
    rw [(basisState 0).unit,(basisState 1).unit]
    norm_num
  positive a := div_nonneg (add_nonneg
    (mul_nonneg (by norm_num) ((basisState 0).positive a)) ((basisState 1).positive a))
    (by norm_num)

def B : M := 1+1+(z:M)

theorem witness :
    weight biased B = 7 ∧ weight biased ((x:M)*B) = 7 ∧
    weight biased (B*(x:M)) = 3 ∧ moment biased B x = 1 := by
  have h (m : M) : weight biased m =
      (3*((mᴴ*m) 0 0).re + ((mᴴ*m) 1 1).re)/4 := rfl
  change weight biased B = 7 ∧ weight biased ((x:M)*B) = 7 ∧
    weight biased (B*(x:M)) = 3 ∧ weight biased ((x:M)*B) / weight biased B = 1
  simp only [h,Matrix.mul_apply,Fin.sum_univ_two,Matrix.conjTranspose_apply,B,
    Matrix.add_apply,Matrix.one_apply]
  norm_num [x,z,Complex.star_def,Complex.mul_re]

end SymmetryOrder.Rate.Spin
