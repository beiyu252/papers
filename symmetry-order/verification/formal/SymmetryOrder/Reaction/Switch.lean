import SymmetryOrder.Reaction.Transfer
import SymmetryOrder.Prediction.MatrixStates

noncomputable section

namespace SymmetryOrder.Reaction.Kick

open Matrix Prediction Rate
open scoped ComplexOrder

/-!
# A finite quantum register for a device and two possible geometries

The first bit indexes the source. The second is a geometric register.
The same closed interaction changes complementary observables in
both directions.
-/

abbrev Bit := Bool × Bool
abbrev A := Kraus.Mat Bit
abbrev Q := Kraus.Mat Bool

def op (f : Bit → Bit) : A := Matrix.of fun i j => if f i = j then 1 else 0

theorem left (f : Bit → Bit) (x : A) (i j : Bit) :
    (op f*x) i j = x (f i) j := by
  simp [mul_apply,op]

theorem right (f : Bit → Bit) (x : A) (i j : Bit) :
    (x*star (op f)) i j = x i (f j) := by
  simp [mul_apply,op,star_eq_conjTranspose]

theorem hermitian {f : Bit → Bit} (h : Function.Involutive f) : star (op f) = op f := by
  apply Matrix.ext
  intro i j
  simp [op]
  simp only [show f j = i ↔ f i = j from h.eq_iff.trans eq_comm]

theorem involution {f : Bit → Bit} (h : Function.Involutive f) : op f * op f = 1 := by
  apply Matrix.ext
  intro i j
  rw [left]
  simp [op,h i,one_apply]

def action (i : Bit) : Bit := (i.1,xor i.1 i.2)
def flipD (i : Bit) : Bit := (!i.1,i.2)
def flipG (i : Bit) : Bit := (i.1,!i.2)

theorem undo : Function.Involutive action := by
  rintro ⟨i,j⟩
  cases i <;> cases j <;> rfl

theorem undoD : Function.Involutive flipD := by
  rintro ⟨i,j⟩
  cases i <;> rfl

def U : unitary A :=
  ⟨op action,by rw [unitary.mem_iff,hermitian undo,involution undo]; exact ⟨rfl,rfl⟩⟩

def move := State.conjugate U

theorem pull (x : A) (i j : Bit) : move x i j = x (action i) (action j) := by
  change (star (op action)*x*op action) i j = _
  rw [hermitian undo]
  have h := right action (op action*x) i j
  rw [hermitian undo,left] at h
  exact h

def value (i : Bool) : ℂ := if i then -1 else 1
def Z (f : Bit → Bool) : A := diagonal (value ∘ f)
def sensor (f : Bit → Bool) : selfAdjoint A :=
  ⟨Z f,by
    change star (Z f) = Z f
    have hv (b : Bool) : starRingEnd ℂ (value b) = value b := by cases b <;> simp [value]
    simp [Z,star_eq_conjTranspose,hv]⟩

theorem source_to_geometry : move (Z Prod.snd) = Z Prod.fst * Z Prod.snd := by
  apply Matrix.ext
  intro i j
  rw [pull,Z,Z,diagonal_mul_diagonal,diagonal_apply,diagonal_apply]
  simp only [undo.injective.eq_iff]
  rcases i with ⟨a,b⟩
  cases a <;> cases b <;> simp [action,value]

theorem recoil : move (op flipD) = op flipD * op flipG := by
  apply Matrix.ext
  intro i j
  rw [pull,left]
  have e : flipD (action i) = action (flipG (flipD i)) := by
    rcases i with ⟨a,b⟩
    cases a <;> cases b <;> rfl
  simp only [op,of_apply,e,undo.injective.eq_iff]

end SymmetryOrder.Reaction.Kick
