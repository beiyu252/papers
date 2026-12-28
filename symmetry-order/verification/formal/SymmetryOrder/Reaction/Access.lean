import SymmetryOrder.Reaction.Transfer
import SymmetryOrder.Intrinsic.QuantumFull

noncomputable section

open Set MeasureTheory Real Topology Filter
open scoped ENNReal

namespace SymmetryOrder.Reaction.Joint

open Directional Prediction Rate Rate.Tomography Intrinsic
open Intrinsic.Operator

/-!
# Histories and accessible observables for a joint quantum apparatus
-/

variable {A B I T X V Y : Type*} [CStarAlgebra A] [po : PartialOrder A] [so : StarOrderedRing A]
    [Ring B] [StarRing B] [Algebra ℝ B] [StarModule ℝ B]
    [NormedAddCommGroup T] [NormedSpace ℝ T] {j : ℝ → B →⋆ₐ[ℝ] A}
    (M : Precision.Device j T I) (iso : ∀ t, M.port t = 0)
    (p q ω : State A)

def basis (j : ℝ → B →⋆ₐ[ℝ] A) (r : ℝ) (D : Channel B) (a l : ℝ) :=
  let P := detector p q j r
  let w := restrictState ω (j r)
  S w D P a l + O w D P a l

include M iso po so

theorem identity (t : ℝ) :
    determines (j t) ∧ (detector p q j t).I = (observe p q).I := by
  obtain ⟨h,c⟩ := Operator.test M iso t
  refine ⟨h,?_⟩
  exact (Operator.sum (restrictState p (j t)) (detector p q j t) 0 0 0).symm.trans
    ((c p q p 0 0 0 0 0 0).symm.trans (Operator.sum p _ _ _ _))

theorem feedback (r : ℝ) (D : Channel B) (a l : ℝ) :
    basis p q ω j r D a l = (observe p q).I :=
  (formulas _ _ _ _ _).2.2.trans (identity M iso p q r).2

theorem conservation (r t : ℝ) (C D : Channel B) (a l b m : ℝ) :
    basis p q ω j r C a l = basis p q ω j t D b m :=
  (feedback M iso p q ω r C a l).trans (feedback M iso p q ω t D b m).symm

theorem signal (h : distinguish p q) (r t : ℝ) (C : Channel B) (a l : ℝ) :
    0 < basis p q ω j r C a l ∧
    ∀ K d, Intrinsic.gain (detector p q j t) K d = basis p q ω j r C a l := by
  rw [feedback M iso]
  exact ⟨Tomography.signal _ _ cstar h,fun K d =>
    (Intrinsic.sum _ K d).trans (identity M iso p q t).2⟩

end SymmetryOrder.Reaction.Joint
