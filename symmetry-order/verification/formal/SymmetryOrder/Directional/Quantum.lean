import SymmetryOrder.Directional.Histories
import SymmetryOrder.Directional.Commutator

noncomputable section

open Filter Set Topology
open scoped Interval

namespace SymmetryOrder.Directional.Response

open Prediction Rate Rate.Tomography

/-!
# Local quantum systems with a finite interaction budget per site

Only terms meeting the support of a test enter its equation.
The number of sites of the whole system does not appear.
-/

variable {A B I : Type*} [CStarAlgebra A] [Ring B] [StarRing B] [Algebra ℝ B]

def linear (C : ℝ) (n : ℕ) := C * (n+1)

theorem linear_ok {C : ℝ} (h : 0 < C) : Rates (linear C) := by
  refine ⟨fun n => ?_,?_⟩
  · unfold linear
    positivity
  · intro n m hn
    exact mul_le_mul_of_nonneg_left (add_le_add (Nat.cast_le.mpr hn) (le_refl (1:ℝ))) h.le

structure Spin (j : ℝ → B →⋆ₐ[ℝ] A) (I : Type*) where
  field : ℕ → I → ℝ → A
  port : ℕ → I → ℝ → A
  small : ∀ t n i, ‖field n i t‖ ≤ 1
  here : ∀ t n i, field n i t ∈ (j t).range.topologicalClosure
  history : ∀ U : StarSubalgebra ℝ A, IsClosed (U : Set A) →
    (∀ n i t, field n i t ∈ U) → U = ⊤
  local_terms : ∀ s t, ∃ C : ℝ, 0 < C ∧ ∀ u ∈ [[s,t]], ∀ (n : ℕ) i, ∃ (m : ℕ) (H : Fin m → A),
    (∀ k, IsSelfAdjoint (H k)) ∧ (∑ k, 2*‖H k‖) ≤ C * (n+1) ∧
    (∀ k, Includes (fun b => field (n+1) b u) (H k) (field n i u)) ∧
    HasDerivAt (field n i) ((∑ k, kick (H k) (field n i u)) + port n i u) u

variable {j : ℝ → B →⋆ₐ[ℝ] A} (D : Spin j I)

def Spin.network : Network j I where
  field := D.field
  port := D.port
  here := D.here
  history := D.history
  coupling s t := by
    obtain ⟨C,hc,h⟩ := D.local_terms s t
    have r := linear_ok hc
    refine ⟨linear C,r,divergent r hc (fun _ => le_rfl),fun u _ => D.small u,?_⟩
    intro u hu n i
    obtain ⟨m,H,_,hl,hg,hd⟩ := h u hu n i
    exact ⟨_,hd,commutators H (D.small u n i) hl hg⟩

variable [po : PartialOrder A] [so : StarOrderedRing A] [StarModule ℝ B]

include po so in
theorem Spin.tomography (iso : ∀ t n i, D.port n i t = 0) (s : ℝ) :
    (j s).range.topologicalClosure = ⊤ ∧ determines (j s) ∧ Test.law (j s) :=
  ⟨D.network.full iso s,D.network.identifies iso s,D.network.law iso s⟩

end SymmetryOrder.Directional.Response
