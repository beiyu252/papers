import SymmetryOrder.Intrinsic.QuantumSignals

noncomputable section

namespace SymmetryOrder.Intrinsic.Operator

open Directional Prediction Rate
open Directional.Filtered (idOp)

/-!
# Measuring first moments with two extra trials
-/

variable {A E : Type*} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]
    [AddCommGroup E] [Module ℝ E] (ω : State A) (P : Experiment E)

def port (Y : selfAdjoint A) (a : ℝ) :=
  Filtered.S ω 1 P (fun _ => Y+a • idOp A)

def other (Y : selfAdjoint A) (a : ℝ) :=
  Filtered.O ω 1 P (fun _ => Y+a • idOp A)

def averagePort (i : ℝ) (Y : selfAdjoint A) :=
  (squared i (port ω P Y 1) - squared i (port ω P Y (-1)))/4

theorem keep (Y : selfAdjoint A) (a : ℝ) :
    port ω P Y a + other ω P Y a = P.I := (Filtered.settings ω 1 P _).2.2

theorem transfer {i : ℝ} (hi : 0 < i) (law : ∀ H c, gain P H c = i) (Y : selfAdjoint A) :
    averagePort ω P i Y = ω.ev (Y:A) := by
  have h := (Intrinsic.sum P 0 0).symm.trans (law 0 0)
  rw [averagePort,port,port,Filtered.measure ω 1 P hi h,Filtered.measure ω 1 P hi h,bias,bias]
  ring

theorem sharp_trace (Z : Axes.Six ℝ) :
    Filtered.trace (sharp Z) = trace3 Z • idOp A := by
  rw [Filtered.trace,trace3,add_smul,add_smul]
  rfl

theorem sharp_read (Z : Axes.Six ℝ) (i : Fin 6) :
    Axes.read (sharp Z) i = Axes.read Z i • idOp A := by
  fin_cases i <;> simp [Axes.read,sharp,add_smul,sub_smul,smul_smul]

theorem sharp_wires (Z : Axes.Six ℝ) (a : ℝ) (i : Fin 6) :
    wires (sharp Z) a i = biased Z a i • idOp A := by
  rw [wires,sharp_read,smul_smul,biased,rays,add_smul]

theorem sharp_signal (Z : Axes.Six ℝ) (a : ℝ) :
    Filtered.second ω 1 (wires (sharp Z) a) = (trace3 Z+a)^2 + spread Z := by
  have k : moment ω 1 (idOp A) = 1 := by simp [moment,weight,idOp,ω.unit]
  rw [← scalar,Filtered.second,Axes.square]
  simp_rw [sharp_wires,Filtered.homogeneous,k,mul_one]

theorem sharp_agrees (C H : Axes.Six ℝ) (a : ℝ) :
    sym ω P (sharp C) (sharp H) a = Intrinsic.sym P H (counter C a) ∧
    ord ω P (sharp C) (sharp H) a = Intrinsic.ord P H (counter C a) := by
  rw [sym,ord,(Filtered.settings _ _ _ _).1,(Filtered.settings _ _ _ _).2.1,
    reduces,sharp_signal,(predictions P C H a).1,(predictions P C H a).2]
  exact ⟨rfl,rfl⟩

end SymmetryOrder.Intrinsic.Operator
