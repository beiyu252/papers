import SymmetryOrder.Directional.Connection

noncomputable section



namespace SymmetryOrder.Kasner.Frame

/-!
# Orthonormal frame with three independent proper rates

T is timelike. X,Y,Z are the marked directions of the flat torus.
Spatial brackets vanish. No equality of expansion rates is imposed.
-/
open Directional.Berger
open Index

def bracket (A B C : ℝ) : Index → Index → Index → ℝ
  | T, X, X => -A
  | T, Y, Y => -B
  | T, Z, Z => -C
  | X, T, X => A
  | Y, T, Y => B
  | Z, T, Z => C
  | _, _, _ => 0

def gamma (A B C : ℝ) : Index → Index → Index → ℝ
  | X, T, X | X, X, T => A
  | Y, T, Y | Y, Y, T => B
  | Z, T, Z | Z, Z, T => C
  | _, _, _ => 0

theorem torsion (A B C : ℝ) (a b c : Index) :
    gamma A B C a b c - gamma A B C b a c = bracket A B C a b c := by
  cases a <;> cases b <;> cases c <;> simp [gamma,bracket]

theorem metric (A B C : ℝ) (a b c : Index) :
    signature c * gamma A B C a b c + signature b * gamma A B C a c b = 0 := by
  cases a <;> cases b <;> cases c <;> simp [gamma,signature]

def diff (u v w : ℝ) : Index → Index → Index → Index → ℝ
  | T, a, b, c => gamma u v w a b c
  | _, _, _, _ => 0

def R (A B C u v w : ℝ) (a b c d : Index) :=
  let g := gamma A B C
  let f := diff u v w
  f a b c d - f b a c d +
    sum (fun s => g b c s * g a s d - g a c s * g b s d - bracket A B C a b s * g s c d)

def tensor (A B C u v w : ℝ) (b c : Index) :=
  sum (fun a => R A B C u v w a b c a)

def diag (a b c d : ℝ) : Index → Index → ℝ
  | T, T => a
  | X, X => b
  | Y, Y => c
  | Z, Z => d
  | _, _ => 0

set_option maxHeartbeats 1500000 in
theorem contract (A B C u v w : ℝ) :
    tensor A B C u v w =
      diag (-(u+v+w+A^2+B^2+C^2)) (u+(A+B+C)*A) (v+(A+B+C)*B) (w+(A+B+C)*C) := by
  funext i j
  cases i <;> cases j <;> simp [tensor,diag,R,diff,sum,gamma,bracket] <;> ring

theorem sections (A B C u v w s : ℝ) :
    R A B C u v w X Y Y X + s*(R A B C u v w X Y Y Z + R A B C u v w Z Y Y X) +
      s^2 * R A B C u v w Z Y Y Z = B*(A+s^2*C) := by
  simp [R,diff,sum,gamma,bracket]
  ring

end SymmetryOrder.Kasner.Frame
