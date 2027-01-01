import Unified.SignalPurity
import Unified.KnownBound
import Unified.ExactSampling

/-!
A common lower bound for every choice of sample times. The
generator is fixed before any sample times are chosen.
-/
noncomputable section
namespace Unified.Lower

open Set Filter Topology Matrix SymmetryOrderLaw Contact Module Incidence
open scoped Matrix.Norms.Operator ComplexOrder

variable {I : Type} [Fintype I] [DecidableEq I]

variable [Nonempty I] {a b : I} {J K : Type} [Fintype J] [Fintype K] [Nonempty J]

theorem counter (ne : a ≠ b) (t : J → ℝ) (u : K → ℝ)
    (few : Fintype.card I + (Fintype.card J + Fintype.card K) ≤ Fintype.card I ^ 2) :
    ∃ (A B : ℝ → Mat I) (c : ℝ),
      Follows (generator a b) A ∧ Follows speed B ∧
      (∀ s, State (A s) ∧ (A s).PosDef) ∧ Rigid B ∧ ¬ Rigid A ∧
      (∀ j, A (t j) = B (t j) ∧ Reading (A (t j)) c) ∧
      ∀ k, deriv A (u k) = deriv B (u k) := by
  obtain ⟨X,w,h,d,z,q,s,hs⟩ := invisible I t u few
  obtain ⟨C,p,v,g⟩ := safe h d w a b
  have r := reference_rigid v
  obtain ⟨j⟩ := ‹Nonempty J›
  refine ⟨_,_,entropyRead _ (r.choose 0),orbit_ode a b X C w,reference_ode X C,
    g,r,not_rigid d ne p v (z j) hs,?_,fun k => drift_sample a b C w (q k)⟩
  intro i
  have e := at_sample a b C (z i)
  exact ⟨e,by rw [e]; exact constant_of_rigid r 0 _⟩

theorem all_fail (ne : a ≠ b)
    (few : Fintype.card I + Fintype.card J ≤ Fintype.card I ^ 2) :
    BadFor (generator a b) J = univ := by
  apply eq_univ_of_forall
  intro t
  obtain ⟨A,_,c,d,_,_,_,n,h,_⟩ :=
    counter ne t (fun _ : Empty => (0:ℝ)) (by simpa using few)
  exact ⟨A,c,d,n,fun j => (h j).2⟩

theorem joint_fail (ne : a ≠ b) (t : J → ℝ)
    (few : Fintype.card I + 2 * Fintype.card J ≤ Fintype.card I ^ 2) :
    Sampling.Witness I (range t) := by
  obtain ⟨A,B,c,d,v,h,r,n,e,u⟩ := counter ne t t (by rwa [← two_mul])
  refine ⟨_,_,_,_,c,d,v,h,r,n,?_⟩
  rintro _ ⟨j,rfl⟩
  refine ⟨(e j).1,u j,(e j).2,?_⟩
  have q := stationary_at v r (t j)
  have eq := (d (t j)).deriv.symm.trans ((u j).trans (v (t j)).deriv)
  rw [(e j).1] at eq ⊢
  exact ⟨q.choose,fun z hz => by rw [eq]; exact q.choose_spec z hz⟩

theorem lower (I : Type) [Fintype I] [DecidableEq I] [Nonempty I]
    (hd : 2 ≤ Fintype.card I) :
    ∃ L : End ℝ (Mat I), ∀ m : ℕ, 0 < m → m ≤ Fintype.card I * (Fintype.card I - 1) →
      BadFor L (Fin m) = univ := by
  obtain ⟨i,j,n⟩ := Fintype.exists_pair_of_one_lt_card hd
  refine ⟨generator i j,fun m hm small => ?_⟩
  haveI : Nonempty (Fin m) := ⟨⟨0,hm⟩⟩
  apply all_fail n
  rw [Fintype.card_fin,sq]
  rw [Nat.mul_sub,mul_one] at small
  have p : Fintype.card I ≤ Fintype.card I * Fintype.card I :=
    Nat.le_mul_of_pos_right _ (by omega)
  omega

end Unified.Lower
