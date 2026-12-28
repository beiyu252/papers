import SymmetryOrder.Reaction.Vectors

noncomputable section

namespace SymmetryOrder.Reaction

/-!
# Spin from a frequency, a force and its derivative

The response denominator is observable. The inverse never divides
by a component of the unknown state.
-/

def aligned (k u : Tri) := norm2 (wedge u k)
def numerator (k u : Tri) (a b c : ℝ) :=
  (norm2 u*a-inner3 k u*b) • k + (norm2 k*b-inner3 k u*a) • u +
    (c/2) • wedge u k

def recover (k u : Tri) (a b c : ℝ) :=
  (aligned k u)⁻¹ • numerator k u a b c

theorem orientation (k u r : Tri) :
    inner3 u (turn k r)/2 = inner3 (wedge u k) r := by
  simp [inner3,turn,wedge]
  ring

set_option maxHeartbeats 900000 in
theorem reciprocal_basis (k u r : Tri) :
    numerator k u (inner3 k r) (inner3 u r) (inner3 u (turn k r)) =
      aligned k u • r := by
  rw [numerator,orientation]
  ext <;> simp [aligned,norm2,inner3,wedge] <;> ring

theorem determined {k u : Tri} (q : wedge u k ≠ 0) (r : Tri) :
    recover k u (inner3 k r) (inner3 u r) (inner3 u (turn k r)) = r := by
  have h : aligned k u ≠ 0 := mt (zero_test _).mp q
  rw [recover,reciprocal_basis,smul_smul,inv_mul_cancel₀ h,one_smul]

theorem ill_conditioned (g : ℝ) :
    let k : Tri := (0,0,1)
    let u : Tri := (g,0,1)
    let r : Tri := (0,1,0)
    aligned k u = g^2 ∧ inner3 k r = 0 ∧ inner3 u r = 0 ∧
      inner3 u (turn k r) = -2*g ∧
      inner3 k (-r) = 0 ∧ inner3 u (-r) = 0 ∧ inner3 u (turn k (-r)) = 2*g := by
  simp [aligned,inner3,turn,wedge,norm2]
  constructor <;> ring

end SymmetryOrder.Reaction
