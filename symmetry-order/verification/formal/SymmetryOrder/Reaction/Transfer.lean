import SymmetryOrder.Reaction.Joint
import SymmetryOrder.Intrinsic.Doubles

noncomputable section

namespace SymmetryOrder.Reaction.Joint

open Directional Prediction Rate Intrinsic

/-!
# Four settings for any later observable

All runs keep the stress coupled. Reversal of the electronic gain
does not reverse the interaction that generated the state.
-/

structure Four where
  pp : ℝ
  mp : ℝ
  pm : ℝ
  mm : ℝ

def Four.estimate (w : Four) (i : ℝ) :=
  i*(1/w.pp-1/w.mp+1/w.pm-1/w.mm)/8

variable {A E : Type*} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]
    [AddCommGroup E] [Module ℝ E] (ω : State A) (C : Channel A) (P : Experiment E)

def four : Four :=
  ⟨S ω C P 1 1,S ω C P (-1) 1,S ω C P 1 (-1),S ω C P (-1) (-1)⟩

theorem drift (h : 0 < P.I) (i : ℝ) :
    (four ω C P).estimate i = (i/P.I)*mean ω C := by
  simp only [Four.estimate,four,reciprocal,polynomial]
  field_simp
  ring

theorem transfer {i : ℝ} (h : 0 < i) (q : i = P.I) :
    (four ω C P).estimate i = ω.ev (C.X:A) := by
  rw [drift ω C P (q ▸ h),q,div_self (show P.I ≠ 0 from (q ▸ h : 0 < P.I).ne'),one_mul]
  rfl

def read (Y T : selfAdjoint A) (i : ℝ) :=
  (four ω ⟨Y,T,0,le_rfl⟩ P).estimate i

theorem replace {i : ℝ} (h : 0 < i) (q : i = P.I) (Y T : selfAdjoint A) :
    read ω P Y T i = Operator.averagePort ω P i Y := by
  rw [read,transfer _ _ P h q,Operator.transfer ω P h
    (fun K d => (Intrinsic.sum P K d).trans q.symm)]

theorem unitary {B : Type*} [Ring B] [StarRing B] [Algebra ℝ B] [StarModule ℝ B]
    (p q : State A) (e : B ≃⋆+* A) (D : Channel B) (a l m u : ℝ) :
    let X := observe p q
    let Y := observe (p.along e) (q.along e)
    let σ := ω.along e
    S ω C X a l + O ω C X a l = S σ D Y m u + O σ D Y m u := by
  dsimp only
  rw [(formulas _ _ _ _ _).2.2,(formulas _ _ _ _ _).2.2]
  exact congrArg (fun v : ℝ => v/2)
    (Slice.full _ (quadratic p q) (complete_equiv p q e)).symm

end SymmetryOrder.Reaction.Joint
