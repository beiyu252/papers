import SymmetryOrder.Reaction.Coherent

noncomputable section

open Real Set

namespace SymmetryOrder.Reaction.Coherent

/-!
# A projection with no room to grow

The operator norm matters in an infinite-dimensional algebra.
No assumption of direct finiteness is needed.
-/

variable {A : Type*} [CStarAlgebra A]

def lost (U : A) := 1-U*star U

theorem binary {U : A} (p : star U * U = 1) : ‖lost U‖ = 0 ∨ ‖lost U‖ = 1 := by
  have q : star (lost U) * lost U = lost U := by
    have e : U * star U * (U * star U) = U * star U := by
      rw [← mul_assoc,mul_assoc U (star U) U,p,mul_one]
    simp only [lost,star_sub,star_one,star_mul,star_star,sub_mul,mul_sub,
      one_mul,mul_one,e,sub_self,sub_zero]
  have w := CStarRing.norm_star_mul_self (x := lost U)
  rw [q] at w
  exact mul_eq_zero.mp (show ‖lost U‖ * (‖lost U‖ - 1) = 0 by linarith) |>.imp_right
    sub_eq_zero.mp

namespace Motion

variable {J : Set ℝ} (F : Motion A J) (h : Flow.closed J F.flux) {s : ℝ}

omit h in
theorem continuity : ContinuousOn (fun t => ‖lost (F.U t)‖) J := by
  have z : ContinuousOn F.U J := fun _ p => (F.transfer _ p).continuousAt.continuousWithinAt
  exact (continuousOn_const.sub (z.mul z.star)).norm

include h

theorem onto (p : s ∈ J) : F.U s * star (F.U s) = 1 := by
  rcases binary (F.isometry h p) with g | g
  · exact (sub_eq_zero.mp (norm_eq_zero.mp g)).symm
  obtain ⟨t,q,k⟩ := F.initial
  have e : ‖lost (F.U t)‖ = 0 := by simp [k,lost]
  have a : (1:ℝ)/2 ∈ Icc ‖lost (F.U t)‖ ‖lost (F.U s)‖ := by rw [e,g]; norm_num
  obtain ⟨r,v,b⟩ := F.interval.intermediate_value q p F.continuity a
  rcases binary (F.isometry h v) with u | u <;> linarith

theorem both (p : s ∈ J) : F.U s ∈ unitary A :=
  unitary.mem_iff.mpr ⟨F.isometry h p,F.onto h p⟩

end Motion
end SymmetryOrder.Reaction.Coherent
