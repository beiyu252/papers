import Unified.PaperWindow
import Unified.RelationOptimal
import Unified.HiddenExample
import Unified.ExactTrace
import Unified.WindowExamples

/-! Three different questions about hypotheses: an observed
generator, a hidden linear realization, and a spectral criterion. -/
noncomputable section
namespace Unified.Paper

open Set Filter Topology Module Matrix SymmetryOrderLaw Contact Window
open scoped ComplexOrder Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I] {L : End ℝ (Mat I)}
  {A : ℝ → Mat I} {J S : Set ℝ} {a b c : ℝ}

open Relations Realization

omit [DecidableEq I] in
theorem T45 (hj : J.OrdConnected) (hh : ∀ t ∈ interior J, (A t).IsHermitian) :
    (∃ L, Solves L A J) ↔ Regular A J ∧ Check A J (Fintype.card I ^ 2) :=
  Relations.hermitian hj hh

theorem T46 (I : Type) [Fintype I] [DecidableEq I] [Nonempty I] (hd : 2 ≤ Fintype.card I) :
    ∃ A : ℝ → Mat I, (∀ t, AnalyticAt ℝ A t) ∧
      (∀ t ∈ Relations.segment, State (A t) ∧ (A t).PosDef) ∧
      Check A Relations.segment (Fintype.card I ^ 2 - 1) ∧
      ¬ ∃ L, Solves L A Relations.segment :=
  Relations.sharp I hd

omit [DecidableEq I] in
theorem T47 (hj : J.OrdConnected) (ne : J.Nontrivial) :
    LocalRank A J ↔ ∃! B, Model B ∧ EqOn A B J :=
  Realization.criterion hj ne

theorem T48 (hj : J.OrdConnected) (ne : J.Nontrivial) (r : LocalRank A J)
    (inc : S ⊆ J) (h : Accumulates S) (e : ∀ t ∈ S, Reading (A t) c) :
    ∃! B, Model B ∧ EqOn A B J ∧ (∀ t, Reading (B t) c) ∧ Rigid B :=
  Realization.from_samples hj ne r inc h e

theorem T48_family [Nonempty I] {K : Type} {B : K → ℝ → Mat I} {U : K → Set ℝ}
    (hj : ∀ k, (U k).OrdConnected) (ne : ∀ k, (U k).Nontrivial)
    (r : ∀ k, LocalRank (B k) (U k)) (v : ∀ k, ∀ t ∈ U k, State (B k t)) :
    ((∀ k, EOn (B k) (U k) (v k)) ↔ ∀ k, IsoOn (B k) (U k) (v k)) ∧
    ((∀ k, EOn (B k) (U k) (v k)) → ∀ k, POn (B k) (U k) (v k)) :=
  ⟨forall_congr' fun k => (Realization.equivalence (hj k) (ne k) (r k) (v k)).1,
    fun h k => (Realization.equivalence (hj k) (ne k) (r k) (v k)).2 (h k)⟩

open SpectralTest Germs IntermediateField

theorem T49 {B : IntermediateField ℂ (G a)}
    (oj : IsOpen J) (hj : IsPreconnected J) (ha : a ∈ J)
    (ok : SpectralChart.PositiveCriterion I B)
    (h : ∃ᶠ t in 𝓝[≠] a, Reading (A t) c) :
    (∃ v, IsoOn A J v) ↔ (∀ t ∈ J, (A t).IsHermitian) ∧ TraceTest A J a B :=
  exact_trace oj hj ha ok h

theorem T50 (oj : IsOpen J) (hj : IsPreconnected J) (ha : a ∈ J)
    (h : ∃ᶠ t in 𝓝[≠] a, Reading (A t) c) :
    (∀ z : G a, (∃ v, IsoOn A J v) ↔
      (∀ t ∈ J, (A t).IsHermitian) ∧ TraceTest A J a ℂ⟮z⟯) ∧
    ∀ s : Finset (G a), (∀ z ∈ s, Directions.Mode ℂ (time a) z) →
      ((∃ v, IsoOn A J v) ↔ (∀ t ∈ J, (A t).IsHermitian) ∧
        TraceTest A J a (adjoin ℂ (s : Set (G a)))) :=
  ⟨fun z => T49 oj hj ha (one_parameter z I) h,
    fun s ms => T49 oj hj ha (many_modes s ms I) h⟩

end Unified.Paper
