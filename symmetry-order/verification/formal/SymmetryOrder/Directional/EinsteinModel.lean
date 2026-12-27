import SymmetryOrder.Directional.Window
import SymmetryOrder.Directional.Total

noncomputable section

open Set
open scoped Interval

namespace SymmetryOrder.Directional.Field

open Response Coord

/-!
# The history principle instantiated for the four-field flow

The fields need not be uniformly bounded over history. Compactness
of each clock interval supplies the rescaling in the quadratic lift.
-/

variable {A B : Type*} [CStarAlgebra A] [Ring B] [StarRing B] [Algebra ℝ B]

structure Model (j : ℝ → B →⋆ₐ[ℝ] A) where
  z : Coord → ℝ → A
  N : ℝ → ℝ
  Λ : ℝ
  drive : Coord → ℝ → A
  clock : Continuous N
  here : ∀ s i, z i s ∈ (j s).range.topologicalClosure
  history : ∀ U : StarSubalgebra ℝ A, IsClosed (U : Set A) →
    (∀ i t, z i t ∈ U) → U = ⊤
  equation : ∀ s i, HasDerivAt (z i)
    (N s • rhs Λ (fun k => z k s) i + drive i s) s

namespace Model

variable {j : ℝ → B →⋆ₐ[ℝ] A} (M : Model j)

def fields : Response.Quadratic j Coord where
  x := M.z
  port := M.drive
  here := M.here
  history := M.history
  local_ode s t := window (s := s) (t := t) (fun u _ i => M.equation u i) M.clock.continuousOn

variable [po : PartialOrder A] [so : StarOrderedRing A] [StarModule ℝ B]

include po so in
theorem isolate (iso : ∀ i t, M.drive i t = 0) (s : ℝ) :
    (j s).range.topologicalClosure = ⊤ ∧ Rate.Tomography.determines (j s) ∧
      Survey.Universal (j s) :=
  ⟨M.fields.full iso s,(M.fields.tomography iso s).1,Survey.nonlinear M.fields iso s⟩

end Model

end SymmetryOrder.Directional.Field
