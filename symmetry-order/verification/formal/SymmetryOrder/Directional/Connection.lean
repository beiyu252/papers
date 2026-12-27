import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Data.Real.Basic

noncomputable section

namespace SymmetryOrder.Directional.Berger

/-!
# Orthonormal connection coefficients on the homogeneous region

Frame T is future timelike. X and Y are horizontal, Z is vertical.
The round spatial invariant fields have cyclic bracket coefficient 2.
In the scaled frame use y = b/a², h = 2/b, U = Da/a and V = Db/b.
-/

inductive Index
  | T | X | Y | Z
  deriving DecidableEq

open Index

def signature : Index → ℝ
  | T => -1
  | _ => 1

def bracket (U V y h : ℝ) : Index → Index → Index → ℝ
  | T, X, X => -U
  | T, Y, Y => -U
  | T, Z, Z => -V
  | X, T, X => U
  | Y, T, Y => U
  | Z, T, Z => V
  | X, Y, Z => 2*y
  | Y, X, Z => -2*y
  | Y, Z, X => h
  | Z, Y, X => -h
  | Z, X, Y => h
  | X, Z, Y => -h
  | _, _, _ => 0

def gamma (U V y h : ℝ) : Index → Index → Index → ℝ
  | X, T, X => U
  | Y, T, Y => U
  | Z, T, Z => V
  | X, X, T => U
  | Y, Y, T => U
  | Z, Z, T => V
  | X, Y, Z => y
  | Y, X, Z => -y
  | X, Z, Y => -y
  | Y, Z, X => y
  | Z, X, Y => h-y
  | Z, Y, X => y-h
  | _, _, _ => 0

set_option maxHeartbeats 600000 in
theorem torsion (U V y h : ℝ) (a b c : Index) :
    gamma U V y h a b c - gamma U V y h b a c = bracket U V y h a b c := by
  cases a <;> cases b <;> cases c <;> simp [gamma,bracket] <;> ring

set_option maxHeartbeats 600000 in
theorem metric (U V y h : ℝ) (a b c : Index) :
    signature c * gamma U V y h a b c + signature b * gamma U V y h a c b = 0 := by
  cases a <;> cases b <;> cases c <;> simp [gamma,signature]

def sum (f : Index → ℝ) := f T + f X + f Y + f Z

def directional (u v k j : ℝ) : Index → Index → Index → Index → ℝ
  | T, a, b, c => gamma u v k j a b c
  | _, _, _, _ => 0

def curvature (U V y h u v k j : ℝ) (a b c d : Index) :=
  let g := gamma U V y h
  let p := directional u v k j
  p a b c d - p b a c d +
    sum (fun s => g b c s * g a s d - g a c s * g b s d - bracket U V y h a b s * g s c d)

def ric (U V y h u v k j : ℝ) (b c : Index) :=
  sum (fun a => curvature U V y h u v k j a b c a)

def diagonal (a b c : ℝ) : Index → Index → ℝ
  | T, T => a
  | X, X => b
  | Y, Y => b
  | Z, Z => c
  | _, _ => 0

end SymmetryOrder.Directional.Berger
