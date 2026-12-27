import SymmetryOrder.Directional.Subspace
import SymmetryOrder.Directional.ClosedRange

noncomputable section

open Filter Set Topology
open scoped Interval

namespace SymmetryOrder.Directional.Response

open Prediction Rate Rate.Tomography

/-!
# From port isolation to identification of all multitime words

The history algebra is generated as a closed real star algebra by
the spacetime fields. Their linear span need not be dense. We only
ask that the instantaneous fields on a slice are available there.
No comparison between times occurs in either kinematic requirement.
-/

variable {A B I : Type*} [CStarAlgebra A] [po : PartialOrder A] [so : StarOrderedRing A]
    [Ring B] [StarRing B] [Algebra ℝ B]

structure Network (j : ℝ → B →⋆ₐ[ℝ] A) (I : Type*) where
  field : ℕ → I → ℝ → A
  port : ℕ → I → ℝ → A
  here : ∀ s n i, field n i s ∈ (j s).range.topologicalClosure
  history : ∀ U : StarSubalgebra ℝ A, IsClosed (U : Set A) →
    (∀ n i t, field n i t ∈ U) → U = ⊤
  coupling : ∀ s t, ∃ w, Rates w ∧ ¬ Summable (step w) ∧ Equation [[s,t]] w field port

namespace Network

variable {j : ℝ → B →⋆ₐ[ℝ] A} (D : Network j I)

def isolated := ∀ t n i, D.port n i t = 0

variable (iso : D.isolated)

include iso

omit po so in
theorem full (s : ℝ) : (j s).range.topologicalClosure = ⊤ := by
  let U := (j s).range.topologicalClosure
  have cl : IsClosed (U : Set A) := (j s).range.isClosed_topologicalClosure
  apply D.history U cl
  intro n i t
  obtain ⟨w,r,time,h⟩ := D.coupling s t
  exact closed r time h (fun v _ => iso v) U.toSubalgebra.toSubmodule cl (D.here s) n i

include po so

theorem identifies (s : ℝ) : determines (j s) :=
  determines_of_dense (j s) (D.full iso s)

variable [StarModule ℝ B]

theorem law (s : ℝ) : Test.law (j s) :=
  (cstar_iff (j s)).2 (D.identifies iso s)

theorem conserves (p q : State A) (s t x y : ℝ) :
    let P := observe (restrictState p (j s)) (restrictState q (j s))
    let Q := observe (restrictState p (j t)) (restrictState q (j t))
    P.even x + P.odd x = Q.even y + Q.odd y :=
  conserve (j s) (j t) cstar (D.identifies iso s) (D.identifies iso t) p q x y

end Network

end SymmetryOrder.Directional.Response
