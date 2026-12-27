import SymmetryOrder.Directional.Words
import SymmetryOrder.Directional.Quantum

noncomputable section

open Filter Set Topology
open scoped Interval

namespace SymmetryOrder.Directional.Response

open Prediction Rate.Tomography
open Rate

/-!
# The local principle for noncommuting quadratic dynamics

The variable fields are normalized separately on each window. Their
actual values, rather than a presumed automorphism of the histories,
generate the history algebra. Zero input is used only in the proof.
-/

variable {I A B : Type*} [CStarAlgebra A] [Ring B] [StarRing B] [Algebra ℝ B]

def lift (x : I → ℝ → A) (n : ℕ) (l : List I) (t : ℝ) := terms x t (n+1) l

def NoDrive (J : Set ℝ) (p : I → ℝ → A) := ∀ u ∈ J, ∀ i, p i u = 0

structure System (J : Set ℝ) (C : ℝ) (x p : I → ℝ → A) : Prop where
  small : ∀ u ∈ J, ∀ i, ‖x i u‖ ≤ 1
  speed : ∀ u ∈ J, ∀ i, ∃ v : A,
    HasDerivAt (x i) (v+p i u) u ∧ Expansion (terms x u 2) C v

theorem lift_equation {J : Set ℝ} {C : ℝ} {x p : I → ℝ → A}
    (hc : 0 < C) (h : System J C x p) (iso : NoDrive J p) :
    Equation J (linear C) (lift x) 0 where
  small u hu n l := by
    unfold lift terms
    split
    · exact short (h.small u hu) l
    · simp
  rule u hu n l := by
    by_cases hn : l.length ≤ n+1
    · have a (i : I) : ∃ v : A, HasDerivAt (x i) v u ∧ Expansion (terms x u 2) C v := by
        obtain ⟨v,hd,hv⟩ := h.speed u hu i
        rw [iso u hu i,add_zero] at hd
        exact ⟨v,hd,hv⟩
      obtain ⟨v,hv,hp⟩ := product a l
      refine ⟨v,?_,?_⟩
      · change HasDerivAt (lift x n l) (v+0) u
        rw [add_zero,show lift x n l = word x l by funext t; exact if_pos hn]
        exact hv
      have h₁ : l.length*C ≤ linear C n := by
        rw [linear,mul_comm C]
        exact mul_le_mul_of_nonneg_right (by exact_mod_cast hn) hc.le
      exact ((weaken hp (Nat.succ_le_succ hn)).mono h₁).row
    · refine ⟨0,?_,?_⟩
      · change HasDerivAt (lift x n l) ((0:A)+0) u
        rw [zero_add,show lift x n l = fun _ => (0:A) by funext t; exact if_neg hn]
        exact hasDerivAt_const _ _
      exact (Expansion.zero _ (linear_ok hc |>.pos n).le).row

structure Quadratic (j : ℝ → B →⋆ₐ[ℝ] A) (I : Type*) where
  x : I → ℝ → A
  port : I → ℝ → A
  here : ∀ t i, x i t ∈ (j t).range.topologicalClosure
  history : ∀ U : StarSubalgebra ℝ A, IsClosed (U : Set A) →
    (∀ i t, x i t ∈ U) → U = ⊤
  local_ode : ∀ s t, ∃ M C : ℝ, 0 < M ∧ 0 < C ∧
    System [[s,t]] C (fun i u => M • x i u) (fun i u => M • port i u)

namespace Quadratic

variable {j : ℝ → B →⋆ₐ[ℝ] A} (D : Quadratic j I) (iso : ∀ i t, D.port i t = 0)

include iso

theorem full (s : ℝ) : (j s).range.topologicalClosure = ⊤ := by
  let U := (j s).range.topologicalClosure
  have cl : IsClosed (U : Set A) := (j s).range.isClosed_topologicalClosure
  apply D.history U cl
  intro i t
  obtain ⟨M,C,hm,hc,h⟩ := D.local_ode s t
  let x := fun a u => M • D.x a u
  have g : Equation [[s,t]] (linear C) (lift x) 0 :=
    lift_equation hc h (fun u _ a => by simp [iso])
  have r := linear_ok hc
  have init (n : ℕ) (l : List I) : lift x n l s ∈ U :=
    evaluation (x := x) (t := s) (fun a => U.smul_mem (D.here s a) M) (n+1) l
  have ht : lift x 0 [i] t ∈ U := closed r (divergent r hc (fun _ => le_rfl))
    g (fun _ _ _ _ => rfl) U.toSubalgebra.toSubmodule cl init 0 [i]
  have h₁ : M • D.x i t ∈ U := by simpa [lift,terms,word,x] using ht
  simpa only [inv_smul_smul₀ hm.ne'] using U.smul_mem h₁ M⁻¹

variable [po : PartialOrder A] [so : StarOrderedRing A] [StarModule ℝ B]

include po so in
theorem tomography (s : ℝ) : determines (j s) ∧ Test.law (j s) := by
  have he := determines_of_dense (j s) (D.full iso s)
  exact ⟨he,(cstar_iff (j s)).2 he⟩

end Quadratic

end SymmetryOrder.Directional.Response
