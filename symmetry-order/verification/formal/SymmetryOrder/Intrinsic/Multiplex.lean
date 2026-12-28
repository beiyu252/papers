import SymmetryOrder.Intrinsic.Project
import Mathlib.Data.Finset.Card

noncomputable section

namespace SymmetryOrder.Intrinsic.Exchange

/-!
# Recovering one observable in every outgoing branch at once

The estimator on the accessible system has one value. It neither
reads the auxiliary register nor depends on its actual outcome.
-/

variable {A I : Type*} [CStarAlgebra A] [DecidableEq I]

def Gram (s : Finset I) (K : I → A) :=
  ∀ i ∈ s, ∀ j ∈ s, ∃ c : ℂ, star (K i)*K j = c • (1:A)

theorem remove {s : Finset I} {i : I} {K : I → A}
    (g : Gram (insert i s) K) {c : ℂ} (e : star (K i)*K i = c • (1:A)) (ne : K i ≠ 0) :
    Gram s (fun j => rest (K i) c*K j) := by
  intro j hj k hk
  obtain ⟨a,ha⟩ := g j (Finset.mem_insert_of_mem hj) k (Finset.mem_insert_of_mem hk)
  obtain ⟨b,hb⟩ := g j (Finset.mem_insert_of_mem hj) i (Finset.mem_insert_self _ _)
  obtain ⟨d,hd⟩ := g i (Finset.mem_insert_self _ _) k (Finset.mem_insert_of_mem hk)
  refine ⟨a-c⁻¹*(b*d),?_⟩
  dsimp only
  rw [star_mul,symmetric e ne,mul_assoc,← mul_assoc (rest (K i) c) (rest (K i) c),
    twice e ne,rest,sub_mul,one_mul,mul_sub,ha,proj,smul_mul_assoc,mul_assoc,hd,
    mul_smul_comm,mul_smul_comm,mul_one,mul_smul_comm,hb,smul_smul,smul_smul,
    mul_assoc,mul_comm d b,sub_smul]

omit [DecidableEq I] in
theorem multiplex (s : Finset I) (K : I → A) (g : Gram s K) (x : selfAdjoint A) :
    ∃ y : selfAdjoint A, ∀ i ∈ s, (y:A)*K i = K i*x := by
  classical
  induction s using Finset.induction_on generalizing K with
  | empty => exact ⟨0,by simp⟩
  | @insert i s _ ih =>
    by_cases n : K i = 0
    · obtain ⟨y,hy⟩ := ih K fun j hj k hk =>
        g j (Finset.mem_insert_of_mem hj) k (Finset.mem_insert_of_mem hk)
      refine ⟨y,?_⟩
      intro j hj
      rcases Finset.mem_insert.mp hj with rfl|h
      · rw [n,zero_mul,mul_zero]
      exact hy _ h
    · obtain ⟨c,e⟩ := g i (Finset.mem_insert_self _ _) i (Finset.mem_insert_self _ _)
      let u := rest (K i) c
      obtain ⟨y,hy⟩ := ih _ (remove g e n)
      have hs : star u = u := symmetric e n
      have sy : star (u*(y:A)*u) = u*(y:A)*u := by
        rw [star_mul,star_mul,hs,show star (y:A) = y from y.property,mul_assoc]
      refine ⟨⟨part (K i) c x+u*y*u,?_⟩,?_⟩
      · change star _ = _
        rw [star_add,sy,adjoint e n x.property]
      intro j hj
      obtain ⟨d,a⟩ := g i (Finset.mem_insert_self _ _) j hj
      apply split e n _ _ a
      rcases Finset.mem_insert.mp hj with rfl|h
      · rw [perpendicular e n,mul_zero,zero_mul]
      exact hy j h

end SymmetryOrder.Intrinsic.Exchange
