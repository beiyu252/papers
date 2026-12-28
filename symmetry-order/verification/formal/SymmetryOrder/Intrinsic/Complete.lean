import SymmetryOrder.Intrinsic.Reading

noncomputable section

open Set Real MeasureTheory
open scoped ENNReal

namespace SymmetryOrder.Intrinsic

open Prediction Directional Rate Rate.Tomography
open Directional.Axes (Six)

/-!
# Putting the implications in one theorem

The clock need not be stationary. No energy value, temporal symmetry,
identification assumption or spatial summability is an input.
Measurability is needed for arbitrary scans, not for the rigidity
of a fixed length record.
-/

variable {A B I T : Type*} [CStarAlgebra A] [po : PartialOrder A] [so : StarOrderedRing A]
    [Ring B] [StarRing B] [Algebra ℝ B] [StarModule ℝ B]
    [NormedAddCommGroup T] [NormedSpace ℝ T] {j : ℝ → B →⋆ₐ[ℝ] A}
    (p q : State A) (M : Precision.Device j T I) (iso : ∀ t, M.port t = 0)
    (sep : distinguish p q) (r : ℝ) (H c : Six ℝ)

def reference (p q : State A) (j : ℝ → B →⋆ₐ[ℝ] A) (r : ℝ) (H c : Six ℝ) :=
  gain (detector p q j r) H c

include M iso po so

theorem identification (t : ℝ) : determines (j t) ∧ universal (j t) := by
  have a := M.identifies iso t
  exact ⟨a,(criterion _ cstar).2 a⟩

include sep

theorem kept : 0 < reference p q j r H c ∧
    ∀ t K d, gain (detector p q j t) K d = reference p q j r H c := by
  have e (t : ℝ) (K d : Six ℝ) :
      gain (detector p q j t) K d = (observe p q).I :=
    ((identification M iso t).2 p q 0 K 0 d).symm.trans (sum _ _ _)
  unfold reference
  rw [e r]
  exact ⟨Tomography.signal p q cstar sep,e⟩

variable {X V Y : Type*} [MeasurableSpace X] [MeasurableSpace Y]
    (R : Rulers X V) {G k : ℝ} (hg : 0 < G) (hk : 0 ≤ k)

include hg hk

theorem full :
    let P := detector p q j
    let i := reference p q j r H c
    (∀ t, determines (j t) ∧ universal (j t)) ∧ 0 < i ∧
    (∀ t K d, gain (P t) K d = i) ∧
    (∀ t, R.ready t → ∀ x, ∀ l, HasDerivAt (R.rod t x l)
      (Axes.read (R.tensor t x) l * (R.lapse t x * R.rod t x l t)) t) ∧
    (∀ t, R.output G k (P t) i t = R.total G k t) ∧
    (∀ t, Measurable (R.localValue G k t) →
      ∀ L z, R.assigned G k L z t → ∀ (u : Y → X) (ν : Measure Y) (d : Register Y),
        Measurable u → covers ν u (R.measure t) → Cells ν d →
        d (fun y => ENNReal.ofReal (z (u y))) = R.output G k (P t) i t) ∧
    (∀ J, IsOpen J → R.fixed J → ∀ s ∈ J, ∀ t ∈ J,
      R.output G k (P s) i s = R.output G k (P t) i t ∧ R.total G k s = R.total G k t) := by
  obtain ⟨hi,l⟩ := kept p q M iso sep r H c
  have e (t : ℝ) := (R.read G k hi (l t) hk t).2
  refine ⟨identification M iso,hi,l,fun _ h x => (R.exact_tensor h x _).mp rfl,e,?_,?_⟩
  · intro t m L z a u ν d b c' f
    exact (R.independent G k hg hk m a b c' f).trans (e t).symm
  intro J o fixed s hs t ht
  have same := R.unchanged G k o fixed hs ht
  exact ⟨(e s).trans (same.trans (e t).symm),same⟩

end SymmetryOrder.Intrinsic
