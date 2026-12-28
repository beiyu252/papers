import SymmetryOrder.Intrinsic.Overread
import SymmetryOrder.Intrinsic.ChannelTotal

noncomputable section

open Set MeasureTheory Real
open scoped ENNReal InnerProductSpace

namespace SymmetryOrder.Intrinsic.Exchange.Dilation

open Directional.Axes (Six)
open Prediction Rate Rate.Tomography Transfer

/-!
# One geometric standard diagnoses silent outputs

Keep a single reference slice, geometry and bias fixed. Use all
orthogonal input pairs, without varying the standard. Failure to
read a signal is distinguished from a zero calibrated energy.
-/

variable {I E Z X : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
    [CompleteSpace E] [NormedAddCommGroup Z] [InnerProductSpace ℂ Z] [CompleteSpace Z]
    (P : Dilation I E Z)

def pairTest (u v : Ray E) := P.apparatus (ray u) (ray v)

theorem orthogonal :
    Tests P.K ↔ ∀ u v : Ray E, ⟪(u:E),(v:E)⟫_ℂ = 0 → (P.pairTest u v).I = 1/2 := by
  refine ⟨fun h u v e => (P.preserved h _ _).trans (perfect u v e),fun all => ?_⟩
  apply (tests_iff _).mpr
  intro i j
  apply no_record
  intro u v e
  have a := P.penalty u v i j
  change (P.pairTest u v).I ≤ _ at a
  rw [all u v e] at a
  exact norm_eq_zero.mp (by nlinarith [sq_nonneg ‖⟪P.K i u,P.K j v⟫_ℂ‖])

variable [MeasurableSpace X] (μ : Measure X) (C H : X → Six ℝ)

def agrees (G k : ℝ) : Prop :=
  ∀ u v : Ray E, ⟪(u:E),(v:E)⟫_ℂ = 0 →
    0 < gain (P.pairTest u v) 0 0 ∧
      remote μ C H (P.pairTest u v) G k (1/2) = standard μ C H G k

variable {G k : ℝ} (hg : 0 < G) (hk : 0 ≤ k)
    (vol : μ univ ≠ 0) (f : standard μ C H G k ≠ ⊤)

include hg hk vol f

theorem one_standard : P.agrees μ C H G k ↔ Tests P.K := by
  rw [P.orthogonal]
  unfold agrees
  apply forall_congr'
  intro u
  apply forall_congr'
  intro v
  apply forall_congr'
  intro e
  rw [Intrinsic.sum]
  exact finite_test μ C H (P.pairTest u v) hg hk vol f (by norm_num)
    (Experiment.bounds _).2

theorem witness :
    P.agrees μ C H G k ↔ P.Universal :=
  (P.one_standard μ C H hg hk vol f).trans P.criterion

theorem transfer_all (passTest : P.agrees μ C H G k)
    (p q : State (Op E)) (sep : distinguish p q)
    {G' k' : ℝ} (hk' : 0 ≤ k') (D J : Six ℝ) :
    (∀ x y : State (Op E),
      (∀ Y : selfAdjoint (Op E), (P.output x).ev Y = (P.output y).ev Y) →
      ∀ X : selfAdjoint (Op E), x.ev X = y.ev X) ∧
    (∀ K c, gain (P.apparatus p q) K c = (observe p q).I) ∧
    screen (P.apparatus p q) G' k' (observe p q).I D J = density G' k' (gauss D J) := by
  have h := (P.one_standard μ C H hg hk vol f).mp passTest
  have a := P.criterion.mp h p q
  exact ⟨P.identifies h,a,decode _ (Tomography.signal p q cstar sep) a _ hk' _ _⟩

end SymmetryOrder.Intrinsic.Exchange.Dilation
