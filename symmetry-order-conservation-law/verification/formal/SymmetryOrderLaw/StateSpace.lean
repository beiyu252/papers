import SymmetryOrderLaw.Approximation
import Mathlib.LinearAlgebra.Basis.VectorSpace
import Mathlib.Topology.Instances.Matrix

/-! A trace-one positive matrix has Hilbert--Schmidt norm at most one.
Hence the closure of an arbitrary actual set is compact and still consists
of states. No compactness of the physical preparation domain is assumed. -/

namespace SymmetryOrderLaw

open Matrix Finset
open scoped Matrix.Norms.Operator ComplexOrder InnerProductSpace

noncomputable section

variable {d : Type} [Fintype d] [DecidableEq d]

theorem state_closed : IsClosed {X : Mat d | State X} := by
  have he : IsClosed {X : Mat d | Xᴴ = X} :=
    isClosed_eq continuous_id.matrix_conjTranspose continuous_id
  have hq (v : d → ℂ) : IsClosed {X : Mat d | 0 ≤ star v ⬝ᵥ (X *ᵥ v)} :=
    isClosed_le continuous_const (continuous_const.dotProduct
      (continuous_id.matrix_mulVec continuous_const))
  have ht : IsClosed {X : Mat d | X.trace.re = 1} :=
    isClosed_eq (realTrace d).continuous continuous_const
  have hq' : IsClosed {X : Mat d | ∀ v : d → ℂ, 0 ≤ star v ⬝ᵥ (X *ᵥ v)} := by
    rw [Set.setOf_forall]
    exact isClosed_iInter hq
  exact (he.inter hq').inter ht

theorem state_bound {X : Mat d} (h : State X) : ‖toHS d X‖ ≤ 1 := by
  have hs : ∑ i, h.1.1.eigenvalues i = 1 := by
    simpa only [pow_one, h.2] using (trace_moment h.1.1 1).symm
  have hh (i : d) : 0 ≤ h.1.1.eigenvalues i := h.1.eigenvalues_nonneg i
  have hsq : ‖toHS d X‖ ^ 2 ≤ 1 := by
    rw [← real_inner_self_eq_norm_sq, toHS_reading h.1.1, reading,
      ← pow_two, trace_moment h.1.1]
    apply le_trans _ hs.le
    refine sum_le_sum fun i _ => ?_
    have hi : h.1.1.eigenvalues i ≤ 1 := by
      apply le_trans _ hs.le
      exact single_le_sum (fun j _ => hh j) (mem_univ i)
    nlinarith [hh i]
  nlinarith

theorem state_compact : IsCompact {X : Mat d | State X} := by
  obtain ⟨g,hg⟩ := (toHS d).exists_leftInverse_of_injective
    (LinearMap.ker_eq_bot.mpr toHS_injective)
  apply (isCompact_closedBall (0 : EuclideanSpace ℂ (d × d)) 1
    |>.image g.continuous_of_finiteDimensional).of_isClosed_subset state_closed
  intro X hx
  refine ⟨toHS d X, ?_, LinearMap.congr_fun hg X⟩
  rw [Metric.mem_closedBall, dist_zero_right]
  exact state_bound hx

theorem compact_closure_of_states {K : Set (Mat d)} (valid : ∀ X ∈ K, State X) :
    IsCompact (closure K) ∧ (∀ X ∈ closure K, State X) := by
  have sub : closure K ⊆ {X | State X} := closure_minimal (fun X h => valid X h) state_closed
  exact ⟨state_compact.of_isClosed_subset isClosed_closure sub,fun _ h => sub h⟩

end

end SymmetryOrderLaw
