import SymmetryOrder.Intrinsic.Spin
import SymmetryOrder.Intrinsic.Resolution

noncomputable section

open Real
namespace SymmetryOrder.Intrinsic.Operator.Spin

open Directional Prediction Rate Rate.Spin
open Directional.Filtered (idOp)
open Directional.Filtered.Pauli (state)

/-!
# The root of the mean is not an energy observable

The two basis preparations have the same apparatus and the same
isotropic projection-valued input. Their equal mixture violates the
midpoint identity, even though all information sums are unchanged.
-/

def flag := (1/2:ℝ) • (idOp M + z)

theorem projection : circ flag flag = flag := by
  rw [flag,scaling,add_left,add_right,add_right,unit_left,unit_left,unit_right,pauli.2.1]
  module

theorem weights :
    (basisState 0).ev (flag:M) = 1 ∧ (basisState 1).ev (flag:M) = 0 ∧
      state.ev (flag:M) = 1/2 := by
  norm_num [flag,state,Test.pool,basisState,idOp,z]

theorem area : minor (iso flag) = iso flag := by
  funext i
  fin_cases i <;> simp [minor,iso,projection,(vanish _).1]

def rms (ω : State M) (k : ℝ) :=
  let B := minor (iso flag)
  √(max (Filtered.second ω 1 (wires B k)) (Filtered.second ω 1 (wires B (-k)))) - k

theorem iso_read {A : Type*} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]
    (u : selfAdjoint A) : Axes.read (iso u) = fun _ => u := by
  funext j
  have e : Axes.p • u + Axes.q • u = u := by
    rw [← add_smul,Axes.weights.2.2.1,one_smul]
  fin_cases j <;> simp [Axes.read,iso,e]

set_option maxHeartbeats 500000 in
theorem raw (ω : State M) (a : ℝ) :
    Filtered.second ω 1 (wires (minor (iso flag)) a) = (9+6*a)*ω.ev (flag:M)+a^2 := by
  have r := iso_read flag
  have m : moment ω 1 flag = ω.ev (flag:M) := by
    have e : (flag:M)^2 = flag := (square flag).symm.trans (congrArg Subtype.val projection)
    simp only [moment,weight,star_one,one_pow,mul_one,ω.unit,div_one,
      show star (flag:M) = flag from flag.property,← pow_two,e]
  rw [area,show wires (iso flag) a = fun _ => (3:ℝ) • flag + a • idOp M by
        funext j; rw [wires,r],
    Filtered.single,bias,Filtered.homogeneous,m]
  rw [show ω.ev (((3:ℝ) • flag : selfAdjoint M):M) = 3*ω.ev (flag:M) from
    scale_sa ω flag.property _]
  ring

theorem failure {k : ℝ} (hk : 0 ≤ k) :
    rms (basisState 0) k = 3 ∧ rms (basisState 1) k = 0 ∧
    (rms (basisState 0) k + rms (basisState 1) k)/2 < rms state k := by
  unfold rms
  simp only [raw,weights.1,weights.2.1,weights.2.2,mul_zero,zero_add,neg_sq,max_self,mul_one]
  rw [max_eq_left (by linarith : 9+6*(-k)+k^2 ≤ 9+6*k+k^2),
    show 9+6*k+k^2 = (3+k)^2 by ring,sqrt_sq (by positivity),sqrt_sq hk]
  refine ⟨by ring,by ring,?_⟩
  rw [lt_sub_iff_add_lt]
  apply Real.lt_sqrt_of_sq_lt
  exact lt_of_lt_of_le (by linarith : ((3+k-k+(k-k))/2+k)^2 < (9+6*k)*(1/2)+k^2)
    (le_max_left _ _)

theorem impossible {k : ℝ} (hk : 0 ≤ k) :
    ¬ ∃ W : M, ∀ ω : State M, ω.ev W = rms ω k := by
  rintro ⟨W,h⟩
  have e := (failure hk).2.2
  rw [← h,← h,← h] at e
  have a : state.ev W = ((basisState 0).ev W + (basisState 1).ev W)/2 := by
    simp [state,Test.pool]
  linarith

end SymmetryOrder.Intrinsic.Operator.Spin
