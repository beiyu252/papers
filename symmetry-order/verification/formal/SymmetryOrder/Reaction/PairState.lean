import SymmetryOrder.Reaction.Switch

noncomputable section

namespace SymmetryOrder.Reaction.Kick

open Matrix Prediction Rate
open scoped ComplexOrder

/-!
# Phase information moves into correlations
-/

def wave (b : Bool) (i : Bit) : ℂ :=
  if i.2 then 0 else if i.1 then value b else 1

def density (b : Bool) := (1/2:ℝ) • vecMulVec (wave b) (star (wave b))

theorem positive (b : Bool) : (density b).PosSemidef :=
  (posSemidef_vecMulVec_self_star _).smul (by norm_num : (0:ℝ) ≤ 1/2)

theorem normalized (b : Bool) : trace (density b) = 1 := by
  cases b <;> norm_num [density,trace_vecMulVec,dotProduct,Fintype.sum_prod_type,
    Fintype.sum_bool,wave,value,Complex.real_smul]

def before (b : Bool) := MatrixStates.state (density b) (positive b) (normalized b)
def after (b : Bool) := (before b).along move

abbrev f : Bit := (false,false)
abbrev d : Bit := (true,false)
abbrev g : Bit := (true,true)

def relative (b : Bool) := if b then (-1:ℝ) else 1

theorem first (b : Bool) (x : A) :
    (before b).ev x = ((x f f).re+(x d d).re + relative b*((x f d).re+(x d f).re))/2 := by
  change (trace (density b*x)).re = _
  cases b <;> simp [density,trace,mul_apply,Fintype.sum_prod_type,vecMulVec,
    wave,value,Complex.real_smul,relative,f,d] <;> ring

theorem last (b : Bool) (x : A) :
    (after b).ev x = ((x f f).re+(x g g).re + relative b*((x f g).re+(x g f).re))/2 := by
  change (before b).ev (move x) = _
  rw [first,pull,pull,pull,pull]
  rfl

def device (x : Q) : A := Matrix.of fun i j => if i.2 = j.2 then x i.1 j.1 else 0
def geometry (x : Q) : A := Matrix.of fun i j => if i.1 = j.1 then x i.2 j.2 else 0

theorem local_state (b : Bool) (x : Q) :
    (after b).ev (device x) = (trace x).re/2 ∧ (after b).ev (geometry x) = (trace x).re/2 := by
  rw [last,last]
  simp [device,geometry,trace,f,g,add_comm]

theorem invisible (x : Q) :
    (after false).ev (device x) = (after true).ev (device x) ∧
    (after false).ev (geometry x) = (after true).ev (geometry x) :=
  ⟨(local_state _ _).1.trans (local_state _ _).1.symm,
    (local_state _ _).2.trans (local_state _ _).2.symm⟩

theorem global (b : Bool) :
    (before b).ev (op flipD) = relative b ∧
    (after b).ev (op flipD * op flipG) = relative b := by
  rw [first,last]
  simp [op,flipD,flipG,f,d,g,mul_apply,Fintype.sum_prod_type]
  ring

end SymmetryOrder.Reaction.Kick
