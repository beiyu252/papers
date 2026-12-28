import SymmetryOrder.Intrinsic.ReferenceGap
import SymmetryOrder.Intrinsic.Cells

noncomputable section

open Set Real MeasureTheory
open scoped ENNReal

namespace SymmetryOrder.Intrinsic.Transfer

open Directional.Axes (Six)
open Rate

/-!
# Accumulation of lost information over a slice

One common pair of preparations supplies the full benchmark i and the
current gain P.I. Volume and the test geometry are independently known.
No regularity of the receiver output is needed for the lower bound.
-/

variable {X V : Type*} [MeasurableSpace X] [AddCommGroup V] [Module ℝ V]
    (μ : Measure X) (C H : X → Six ℝ) (P : Experiment V)

def standard (G k : ℝ) := bulk μ (fun x => ENNReal.ofReal (density G k (gauss (C x) (H x))))

def remote (G k i : ℝ) := bulk μ (fun x => ENNReal.ofReal (screen P G k i (C x) (H x)))

variable {G k i : ℝ} (hg : 0 < G) (hk : 0 ≤ k)
include hg hk

theorem accumulated (j : 0 < P.I) (loss : P.I < i) :
    standard μ C H G k + ENNReal.ofReal (penalty G i P.I)*μ univ ≤ remote μ C H P G k i := by
  have pp := penalty_pos hg j loss
  rw [← total_const,standard,remote,bulk,bulk,bulk,
    ← lintegral_add_right _ (show Measurable (fun _ : X => ENNReal.ofReal (penalty G i P.I)) from measurable_const)]
  apply lintegral_mono
  intro x
  exact (ENNReal.ofReal_add (nonnegative hg k (gauss (C x) (H x))) pp.le).symm.trans_le
    (ENNReal.ofReal_le_ofReal (lower P _ _ hg hk j loss.le))

theorem infinite (inf : μ univ = ⊤) (j : 0 < P.I) (loss : P.I < i) :
    remote μ C H P G k i = ⊤ := by
  have a := accumulated μ C H P hg hk j loss
  rw [inf,ENNReal.mul_top (ENNReal.ofReal_pos.mpr (penalty_pos hg j loss)).ne',
    add_top] at a
  exact top_unique a

theorem finite_test (vol : μ univ ≠ 0) (f : standard μ C H G k ≠ ⊤)
    (hi : 0 < i) (e : P.I ≤ i) :
    (0 < P.I ∧ remote μ C H P G k i = standard μ C H G k) ↔ P.I = i := by
  refine ⟨fun ⟨j,a⟩ => e.eq_or_lt.resolve_right fun loss => ?_,fun h => ?_⟩
  · have p := (ENNReal.ofReal_pos.mpr (penalty_pos hg j loss)).ne'
    have b := (ENNReal.lt_add_right f (mul_ne_zero p vol)).trans_le
      (accumulated μ C H P hg hk j loss)
    exact b.ne a.symm
  · refine ⟨h.symm ▸ hi,?_⟩
    have t := decode P hi (fun K c => (Intrinsic.sum P K c).trans h) G hk
    unfold remote standard
    simp_rw [t]

end SymmetryOrder.Intrinsic.Transfer
