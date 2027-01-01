import Unified.ExactContact

/-! If there is no point of superpolynomial contact, the tolerance
on a bounded set admits local lower bounds from finitely many centres.
The centres need not be sample times. -/
noncomputable section
namespace Unified.Tolerance

open Set Filter Topology Matrix SymmetryOrderLaw Contact
open scoped Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I]
  {L : Mat I →ₗ[ℝ] Mat I} {A : ℝ → Mat I}
  {a c : ℝ} {f g ε : ℝ → ℝ} {J S : Set ℝ}


theorem neighborhood_power (n : ¬ SmallAt S ε a) :
    ∃ k : ℕ, ∃ U : Set ℝ, IsOpen U ∧ a ∈ U ∧
      ∀ t ∈ U, t ∈ S → t ≠ a → |t-a|^k ≤ ε t := by
  obtain ⟨k,h⟩ := not_forall.mp n
  have e := eventually_nhdsWithin_iff.mp (not_frequently.mp h)
  obtain ⟨U,i,o,m⟩ := mem_nhds_iff.mp e
  refine ⟨k,U,o,m,fun t u v w => le_of_not_ge ?_⟩
  exact fun d => i u w ⟨v,d⟩

theorem power_cover (b : Bornology.IsBounded S) (n : ¬ ∃ a, SmallAt S ε a) :
    ∃ T : Finset ℝ, T.Nonempty ∧ ∃ N : ℕ, ∀ t ∈ S, ∃ a ∈ T,
      t = a ∨ ∃ k ≤ N, |t-a| ^ (k : ℕ) ≤ ε t := by
  choose k U op mem fit using fun a => neighborhood_power (not_exists.mp n a)
  have cov : closure S ⊆ ⋃ a, U a := fun t _ => mem_iUnion.mpr ⟨t,mem t⟩
  obtain ⟨F,hs⟩ := b.isCompact_closure.elim_finite_subcover U op cov
  refine ⟨insert 0 F,⟨0,Finset.mem_insert_self _ _⟩,∑ a ∈ F, k a,fun t ht => ?_⟩
  obtain ⟨a,ha⟩ := mem_iUnion.mp (hs (subset_closure ht))
  obtain ⟨m,u⟩ := mem_iUnion.mp ha
  refine ⟨a,Finset.mem_insert_of_mem m,or_iff_not_imp_left.mpr fun ne => ⟨k a,?_,fit a t u ht ne⟩⟩
  exact Finset.single_le_sum (fun _ _ => Nat.zero_le _) m

end Unified.Tolerance
