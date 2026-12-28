import SymmetryOrder.Intrinsic.Nonlinear

noncomputable section

namespace SymmetryOrder.Intrinsic.Exchange

open Prediction Rate

/-!
# Statistical identification is weaker for general channels

Mixing the two preparations by a binary error with probability 1/4
reduces the optimum by a factor four. The map will be realized on
one qubit by a channel that is injective on all preparations.
-/

variable {A : Type*} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]
    (p q : State A)

def blend : State A where
  ev := {
    toFun x := (3*p.ev x+q.ev x)/4
    map_zero' := by simp
    map_add' x y := by simp only [map_add]; ring }
  unit := by norm_num [p.unit,q.unit]
  positive x := by
    change 0 ≤ (3*p.ev (star x*x)+q.ev (star x*x))/4
    linarith [p.positive x,q.positive x]

theorem data (x : selfAdjoint A) :
    (observe (blend p q) (blend q p)).trial.signal x = (observe p q).trial.signal x / 2 ∧
    (observe (blend p q) (blend q p)).trial.cost x = (observe p q).trial.cost x := by
  simp only [observe,State.trial,State.label,blend,AddMonoidHom.coe_mk,ZeroHom.coe_mk]
  constructor <;> ring

theorem partial_score :
    (observe (blend p q) (blend q p)).I = (observe p q).I / 4 := by
  let P := observe p q
  let Q := observe (blend p q) (blend q p)
  have a (x : selfAdjoint A) :
      Q.trial.gain x = P.trial.gain ((2:ℝ) • x) / 4 := by
    rw [Trial.gain,Trial.gain,P.linear,P.quadratic]
    obtain ⟨u,v⟩ := data p q x
    change Q.trial.signal x = P.trial.signal x / 2 at u
    change Q.trial.cost x = P.trial.cost x at v
    rw [u,v]
    ring
  have b : Q.trial.total ≤ P.trial.total / 4 := by
    apply Trial.sym_le
    intro x _
    rw [a]
    exact div_le_div_of_nonneg_right (P.trial.universal _) (by norm_num)
  have c : P.trial.total ≤ 4*Q.trial.total := by
    apply Trial.sym_le
    intro x _
    have h := Q.trial.universal ((2:ℝ)⁻¹ • x)
    rw [a,smul_inv_smul₀ (by norm_num : (2:ℝ) ≠ 0)] at h
    linarith
  change Q.trial.total/2 = P.trial.total/2/4
  linarith

end SymmetryOrder.Intrinsic.Exchange
