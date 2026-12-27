import Mathlib.Data.Real.Sqrt
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Module
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

noncomputable section

open Real

namespace SymmetryOrder.Directional.Axes

/-!
# Six icosahedral lines on a rest space

A symmetric form is stored as xx, yy, zz, xy, yz, zx.
The readout order is xy±, yz±, zx±. The form may take values in
any real vector space, including noncommuting self-adjoint operators.
-/

abbrev Six (X : Type*) := Fin 6 → X

def pack {X : Type*} (a b c d e f : X) (i : Fin 6) : X :=
  match i.val with
  | 0 => a
  | 1 => b
  | 2 => c
  | 3 => d
  | 4 => e
  | _ => f

variable {X : Type*}

@[simp] theorem p0 (a b c d e f : X) : pack a b c d e f 0 = a := rfl
@[simp] theorem p1 (a b c d e f : X) : pack a b c d e f 1 = b := rfl
@[simp] theorem p2 (a b c d e f : X) : pack a b c d e f 2 = c := rfl
@[simp] theorem p3 (a b c d e f : X) : pack a b c d e f 3 = d := rfl
@[simp] theorem p4 (a b c d e f : X) : pack a b c d e f 4 = e := rfl
@[simp] theorem p5 (a b c d e f : X) : pack a b c d e f 5 = f := rfl

def g := √5/5
def p := (1-g)/2
def q := (1+g)/2

theorem g_pos : 0 < g := by unfold g; positivity

theorem g_sq : g^2 = 1/5 := by
  rw [g,div_pow,sq_sqrt (by norm_num : (0:ℝ) ≤ 5)]
  norm_num

theorem weights : 0 < p ∧ 0 < q ∧ p+q = 1 ∧ p*q = 1/5 := by
  unfold p q
  refine ⟨?_,?_,by ring,?_⟩ <;> nlinarith [g_sq,g_pos]

theorem roots : (√p)^2 = p ∧ (√q)^2 = q ∧ √p * √q = g := by
  obtain ⟨hp,hq,_,e⟩ := weights
  have h₁ := sq_sqrt hp.le
  have h₂ := sq_sqrt hq.le
  refine ⟨h₁,h₂,?_⟩
  rw [← Real.sqrt_mul hp.le,e,← g_sq,sqrt_sq g_pos.le]

variable [AddCommGroup X] [Module ℝ X]

def ray (K : Six X) (x y z : ℝ) :=
  x^2 • K 0 + y^2 • K 1 + z^2 • K 2 +
    (2*x*y) • K 3 + (2*y*z) • K 4 + (2*z*x) • K 5

def read (K : Six X) : Six X :=
  pack (p • K 0 + q • K 1 + (2*g) • K 3)
       (p • K 0 + q • K 1 - (2*g) • K 3)
       (p • K 1 + q • K 2 + (2*g) • K 4)
       (p • K 1 + q • K 2 - (2*g) • K 4)
       (p • K 2 + q • K 0 + (2*g) • K 5)
       (p • K 2 + q • K 0 - (2*g) • K 5)

theorem directions (K : Six X) :
    read K = pack (ray K (√p) (√q) 0) (ray K (√p) (-√q) 0)
      (ray K 0 (√p) (√q)) (ray K 0 (√p) (-√q))
      (ray K (√q) 0 (√p)) (ray K (-√q) 0 (√p)) := by
  obtain ⟨a,b,c⟩ := roots
  unfold read ray
  simp only [neg_sq,a,b,mul_neg,← c]
  congr 1 <;> module

def mean (a b : X) := (1/2:ℝ) • (a+b)
def diag (a b c : X) := ((3-5*g)/4) • a - (1/2:ℝ) • b + ((3+5*g)/4) • c
def cross (a b : X) := (5*g/4) • (a-b)

def decode (d : Six X) : Six X :=
  let a := mean (d 0) (d 1)
  let b := mean (d 2) (d 3)
  let c := mean (d 4) (d 5)
  pack (diag a b c) (diag b c a) (diag c a b)
    (cross (d 0) (d 1)) (cross (d 2) (d 3)) (cross (d 4) (d 5))

theorem inverse (K : Six X) : decode (read K) = K := by
  funext i
  fin_cases i <;> simp [read,decode,mean,diag,cross,p,q] <;>
    match_scalars <;> nlinarith only [g_sq]

set_option maxHeartbeats 500000 in
theorem onto (d : Six X) : read (decode d) = d := by
  funext i
  fin_cases i <;> simp [read,decode,mean,diag,cross,p,q] <;>
    match_scalars <;> nlinarith only [g_sq]

end SymmetryOrder.Directional.Axes
