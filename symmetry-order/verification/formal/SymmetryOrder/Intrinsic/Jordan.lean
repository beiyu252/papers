import SymmetryOrder.Directional.Offsets
import SymmetryOrder.Intrinsic.Sectional

noncomputable section

namespace SymmetryOrder.Intrinsic.Operator

open Directional Directional.Axes
open Directional.Filtered (idOp)

/-!
# Polarized area at a quantum port

Each channel is self-adjoint. The six channels need not commute.
Polarizing a measured square determines the symmetric product,
including its normalization, before any state is selected.
-/

variable {A : Type*} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]

def circ (x y : selfAdjoint A) : selfAdjoint A :=
  ⟨(1/2:ℝ) • ((x:A)*y + (y:A)*x), by
    change star _ = _
    simp only [star_smul,star_trivial,star_add,star_mul,
      show star (x:A) = x from x.property,show star (y:A) = y from y.property,add_comm]⟩

theorem symmetric (x y : selfAdjoint A) : circ x y = circ y x := by
  apply Subtype.ext
  simp only [circ,add_comm]

theorem square (x : selfAdjoint A) : (circ x x:A) = (x:A)^2 := by
  change (1/2:ℝ) • ((x:A)*x + (x:A)*x) = _
  rw [pow_two]
  module

theorem polarization (x y : selfAdjoint A) :
    (circ x y:A) = (1/2:ℝ) • (((x:A)+y)^2 - (x:A)^2 - (y:A)^2) := by
  have e : ((x:A)+y)^2 - (x:A)^2 - (y:A)^2 = (x:A)*y + (y:A)*x := by noncomm_ring
  rw [e]
  rfl

def minor (X : Six (selfAdjoint A)) : Six (selfAdjoint A) :=
  pack (circ (X 1) (X 2) - circ (X 4) (X 4)) (circ (X 2) (X 0) - circ (X 5) (X 5))
    (circ (X 0) (X 1) - circ (X 3) (X 3)) (circ (X 5) (X 4) - circ (X 3) (X 2))
    (circ (X 3) (X 5) - circ (X 4) (X 0)) (circ (X 4) (X 3) - circ (X 5) (X 1))

def curvature (C H : Six (selfAdjoint A)) := C + minor H

def sharp (z : Six ℝ) : Six (selfAdjoint A) := fun i => z i • idOp A

theorem scalars (x y : ℝ) :
    circ (x • idOp A) (y • idOp A) = (x*y) • idOp A := by
  apply Subtype.ext
  change (1/2:ℝ) • ((x • (1:A))*(y • (1:A))+(y • (1:A))*(x • (1:A))) = (x*y) • (1:A)
  simp only [smul_mul_assoc,mul_smul_comm,one_mul]
  module

theorem reduces (C H : Six ℝ) :
    curvature (sharp C) (sharp H) = (sharp (gauss C H) : Six (selfAdjoint A)) := by
  funext i
  fin_cases i <;>
    simp [curvature,gauss,minor,cof,sharp,pack,scalars,pow_two,sub_smul,add_smul]

end SymmetryOrder.Intrinsic.Operator
