import Mathlib.Analysis.CStarAlgebra.Classes
import Mathlib.Tactic.NoncommRing

noncomputable section

namespace SymmetryOrder.Intrinsic.Exchange

/-!
# One step of reconstruction from scalar overlaps

For a nonzero amplitude v the projection onto its output support
is vv*/(v*v). Other amplitudes are split by this projection.
No basis for the physical system or choice of eigenvectors for
the outgoing state is needed.
-/

variable {A : Type*} [CStarAlgebra A] {v w x : A} {c d : ℂ}

def proj (v : A) (c : ℂ) := c⁻¹ • (v*star v)
def part (v : A) (c : ℂ) (x : A) := c⁻¹ • (v*x*star v)
def rest (v : A) (c : ℂ) := 1-proj v c

variable (e : star v*v = c • (1:A)) (ne : v ≠ 0)

include e ne

theorem nz : c ≠ 0 := by
  intro h
  rw [h,zero_smul] at e
  exact ne ((CStarRing.star_mul_self_eq_zero_iff _).mp e)

theorem real : star c = c := by
  have a : (1:A) ≠ 0 := by
    intro h
    exact ne (by rw [← one_mul v,h,zero_mul])
  have b := congrArg star e
  rw [star_mul,star_star,e,star_smul,star_one] at b
  exact smul_left_injective ℂ a b.symm

theorem perpendicular : rest v c * v = 0 := by
  rw [rest,sub_mul,one_mul,proj,smul_mul_assoc,mul_assoc,e,mul_smul_comm,mul_one,
    inv_smul_smul₀ (nz e ne),sub_self]

theorem twice : rest v c * rest v c = rest v c := by
  rw [show rest v c * rest v c = rest v c * (1-proj v c) from rfl,
    mul_sub,mul_one,proj,mul_smul_comm,← mul_assoc,perpendicular e ne,
    zero_mul,smul_zero,sub_zero]

theorem symmetric : star (rest v c) = rest v c := by
  simp [rest,proj,star_smul,real e ne]

theorem adjoint (hx : star x = x) : star (part v c x) = part v c x := by
  simp [part,star_smul,real e ne,hx,mul_assoc]

omit e ne in
theorem scalar (h : star v*w = d • (1:A)) :
    part v c x*w = proj v c*w*x := by
  simp only [part,proj,smul_mul_assoc,mul_assoc,h,mul_smul_comm,mul_one]

theorem split (x y : A) (a : star v*w = d • (1:A))
    (b : y*(rest v c*w) = rest v c*w*x) :
    (part v c x + rest v c*y*rest v c)*w = w*x := by
  rw [add_mul,scalar a,mul_assoc (rest v c*y) (rest v c) w,
    mul_assoc (rest v c) y (rest v c*w),b,← mul_assoc (rest v c) (rest v c*w) x,
    ← mul_assoc (rest v c) (rest v c) w,twice e ne]
  unfold rest
  noncomm_ring

end SymmetryOrder.Intrinsic.Exchange
