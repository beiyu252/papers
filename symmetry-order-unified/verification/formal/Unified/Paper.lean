import Unified.Correspondence
import Unified.MinimumOverlap
import Unified.Reconstruction
import Unified.ScaleSplit
import Unified.Contrast
import Unified.ExactExamples

/-!
# Statement checks in the order of the paper

D1–D3 expand the mathematical definitions. T1–T11 fix the inputs,
quantifiers, conclusions and units of the numbered results. The checks
are proved from the implementation and included in kernel replay.
Compact averages, channel outputs and spectra are constructed internally.
-/
noncomputable section
namespace Unified.Paper
open Finset Matrix MeasureTheory SymmetryOrderLaw
open SymmetryOrder.Kraus (CPTP mixed detector detector_spectrum three)
open SymmetryOrder.Prediction.MatrixStates (single prepare probes)
open scoped ComplexOrder

variable {ι : Type} [Fintype ι] [DecidableEq ι] [Nonempty ι]
variable {A B : Mat ι} {t : ℝ}

omit [Nonempty ι] in
/-- Definition 1, including the exact labels in (1). -/
theorem D1 (ha : State A) (hb : State B) (ht : t ∈ Set.Ioo (0:ℝ) 1)
    (Y : selfAdjoint (Mat ι)) :
    (binaryTrial ha hb ht).gain Y =
      1 - t * squareLoss A Y.val (Real.sqrt ((1-t)/t)) -
        (1-t) * squareLoss B Y.val (-Real.sqrt (t/(1-t))) := by
  rw [binary_gain, ← (label_formulas ht).1, ← (label_formulas ht).2]
  linarith [pair_risk ha hb ht Y.val]

/-- Definition 2. The increment really is the difference of the two
objectives, with the same admissible templates for both optimizations. -/
theorem D2 {H : Type} (V : H → Mat ι) (ha : State A) (ht : t ∈ Set.Ioo (0:ℝ) 1)
    (C Y : selfAdjoint (Mat ι)) :
    (C ∈ invariantScores V ↔ ∀ g, Commute C.val (V g)) ∧
    (priorTrial ha t).gain C = value A t C.val ∧
    (priorTrial ha t).residual C Y = value A t (C.val+Y.val) - value A t C.val := by
  refine ⟨Iff.rfl, trial_value ha ht C, ?_⟩
  have h := (priorTrial ha t).residual_gain C Y
  rw [trial_value ha ht, trial_value ha ht] at h
  exact eq_sub_of_add_eq h

/-- Definition 3, before taking any special measure. -/
theorem D3 (ha : State A) (V : AddSubgroup (selfAdjoint (Mat ι))) (ν : Measure ℝ) :
    information ha V ν =
      (∫ t in Set.Ioo (0:ℝ) 1, (priorTrial ha t).sym V / t ∂ν,
       ∫ t in Set.Ioo (0:ℝ) 1, (priorTrial ha t).ord V / t ∂ν) := rfl

/-- Bound, exact value (3) and unique attainment on all Hermitian scores. -/
theorem T1 (ha : State A) (ht : t ∈ Set.Ioo (0:ℝ) 1) :
    let p := ha.1.isHermitian.eigenvalues
    let a := (Fintype.card ι : ℝ)⁻¹
    let M := ∑ i, t*(1-t)*(p i-a)^2 / (t*p i+(1-t)*a)
    (∀ Y : Mat ι, Y.IsHermitian → value A t Y ≤ M) ∧
    (∃! Y : Mat ι, Y.IsHermitian ∧ value A t Y = M) := by
  obtain ⟨Y,hY,_,ey⟩ := value_witness ha ht
  refine ⟨fun _ h => value_bound ha ht h, Y, ⟨hY,ey⟩, ?_⟩
  rintro Z ⟨hZ,ez⟩
  obtain ⟨hp,V,hv,hw,e⟩ := spectral_witness ha
  have op (W : Mat ι) (h : W.IsHermitian)
      (hw' : value A t W = gain ha.1.isHermitian.eigenvalues t) :
      W = rot V (SymmetryOrder.Kraus.diag (optimal (weight ι) t ∘
        ha.1.isHermitian.eigenvalues)) := by
    apply (unique_value_optimum hv hw hp.1 ht h).mp
    exact (congrArg (fun X => value X t W) e.symm).trans hw'
  exact (op Z hZ ez).trans (op Y hY ey).symm

section Compact
variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [CompactSpace G] [MeasurableSpace G] [BorelSpace G] [T2Space G] {U : G → Mat ι}
variable (hu : ∀ g, (U g)ᴴ * U g = 1)
    (hm : ∀ g g', U (g*g') = U g * U g') (hc : Continuous U)
include hu hm hc

/-- Construct both extrema from the representation, with no supplied average. -/
theorem T2 (ha : State A) (ht : t ∈ Set.Ioo (0:ℝ) 1) :
    ∃ hb : State (compactTwirl U A),
      let S := gain hb.1.isHermitian.eigenvalues t
      let O := gain ha.1.isHermitian.eigenvalues t - S
      IsGreatest {r : ℝ | ∃ Y : Mat ι, Y.IsHermitian ∧
        (∀ g, Commute Y (U g)) ∧ value A t Y = r} S ∧
      IsLeast (residuals A U t) O ∧ 0 ≤ S ∧ 0 ≤ O ∧
      S + O = gain ha.1.isHermitian.eigenvalues t := by
  obtain ⟨hb,av⟩ := compact_average hu hm hc ha
  obtain ⟨hs,ho⟩ := haar_optimum av ha hb ht
  refine ⟨hb, hs, haar_minimax av ha hb ht, ?_, ho, by ring⟩
  exact gain_nonneg hb ht

/-- The point prior, original equal-prior pair and ordinary matrix relative
entropies with support, plus the sum for any admissible measure. -/
theorem T3 (ha : State A) (ht : t ∈ Set.Ioo (0:ℝ) 1) :
    ∃ hb : State (compactTwirl U A),
      let V := invariantScores U
      let P := single (prepare (spectral_witness ha).state)
      let I := information ha V entropyPrior
      information ha V (pointPrior t) =
        ((priorTrial ha t).sym V, (priorTrial ha t).ord V) ∧
      information ha V (pointPrior (1/2)) = (P.sym V, P.ord V) ∧
      SupportedIn A (compactTwirl U A) ∧
      relativeBits hb (white_state ι) = (I.1 : WithTop ℝ) ∧
      relativeBits ha hb = (I.2 : WithTop ℝ) ∧
      ∀ ν : Measure ℝ, IsFiniteMeasureOnCompacts ν →
        totalInfo ha V ν = ∫ s in Set.Ioo (0:ℝ) 1,
          gain ha.1.isHermitian.eigenvalues s / s ∂ν := by
  obtain ⟨hb,av⟩ := compact_average hu hm hc ha
  obtain ⟨sup,er,eo⟩ := information_relative ha hb av
  exact ⟨hb, Prod.ext (read_point ht _) (read_point ht _),
    prediction_case ha _, sup, er, eo, fun ν _ => information_total ν ha hb av⟩

/-- Finite gains, multiplicities and all measured totals. -/
theorem T4 (ha : State A) (hb : State B) (T : Finset ℝ)
    (size : T.card + 1 = Fintype.card ι) (inner : ∀ r ∈ T, r ∈ Set.Ioo (0:ℝ) 1) :
    let p := ha.1.isHermitian.eigenvalues
    let q := hb.1.isHermitian.eigenvalues
    let same := ∀ x : ℝ, (univ.filter (fun i => p i = x)).card =
        (univ.filter (fun i => q i = x)).card
    ((∀ r ∈ T, gain p r = gain q r) ↔ same) ∧
    ((∀ ν : Measure ℝ, IsFiniteMeasureOnCompacts ν →
      totalInfo ha (invariantScores U) ν = totalInfo hb (invariantScores U) ν) ↔ same) := by
  obtain ⟨a,h⟩ := compact_average hu hm hc ha
  obtain ⟨b,k⟩ := compact_average hu hm hc hb
  have p := (spectral_witness ha).1
  have q := (spectral_witness hb).1
  exact ⟨finite_test p.1 q.1 p.2 q.2 T size inner, (universal_iff ha a h hb b k T size inner).2⟩

omit hu hm hc in
/-- Both mixture statistics of the actual states. The right endpoint is allowed. -/
theorem T5 (ha : State A) (hb : State B) (R : Finset ℝ)
    (size : R.card+1 = Fintype.card ι) (inside : ∀ r ∈ R, r ∈ Set.Ioc (0:ℝ) 1) :
    let same := ∀ x : ℝ, (univ.filter (fun i => ha.1.isHermitian.eigenvalues i = x)).card =
      (univ.filter (fun i => hb.1.isHermitian.eigenvalues i = x)).card
    ((∀ r, ∀ hr : r ∈ R, gain (blend_state ha (inside r hr)).1.isHermitian.eigenvalues (1/2) =
        gain (blend_state hb (inside r hr)).1.isHermitian.eigenvalues (1/2)) ↔ same) ∧
    ((∀ r, ∀ hr : r ∈ R, deficit (blend_state ha (inside r hr)).1.isHermitian.eigenvalues =
        deficit (blend_state hb (inside r hr)).1.isHermitian.eigenvalues) ↔ same) := by
  obtain ⟨a,b⟩ := mixed_tests ha hb R size inside
  refine ⟨Iff.trans ?_ a,b⟩
  refine forall_congr' fun r => forall_congr' fun hr => ?_
  rw [first_paper (blend_state ha (inside r hr)),first_paper (blend_state hb (inside r hr))]

/-- One visit to the maximally mixed state. No regularity assumption. -/
theorem T6 {Γ : Set (ℝ → Mat ι)}
    (valid : ∀ γ ∈ Γ, ∀ s, State (γ s)) (cv : Convex ℝ Γ)
    (visit : ∃ γ ∈ Γ, ∃ s, γ s = mixed ι) :
    let iso := ∀ γ, ∀ hγ : γ ∈ Γ,
      SpectrallyConstant γ (fun s => (valid γ hγ s).1.isHermitian)
    (Conserved Γ predictionRead ↔ iso) ∧ (Conserved Γ entropyRead ↔ iso) ∧
    ((∀ ν : Measure ℝ, IsFiniteMeasureOnCompacts ν →
      Conserved Γ (measureRead U ν)) ↔ iso) := by
  obtain ⟨a,b⟩ := convex_family_equivalence valid cv visit
  exact ⟨a,b,(family_total_iff hu hm hc valid cv visit).2.2⟩

/-- All history fields and the very same witness for minimum overlap. -/
theorem T7 {Γ : Set (ℝ → Mat ι)} {K : Set (Mat ι)} {ρ : ℝ → Mat ι}
    (regular : ∀ γ ∈ Γ, Differentiable ℝ γ)
    (valid : ∀ X ∈ K, State X)
    (inside : ∀ γ ∈ Γ, ∀ s, γ s ∈ K)
    (through : ∀ X ∈ K, ∃ γ ∈ Γ, γ 0 = X)
    (mixing : Convex ℝ Γ)
    (unique : ∀ γ ∈ Γ, ∀ η ∈ Γ, ∀ t s, γ t = η s → deriv γ t = deriv η s)
    (rich : ∃ X ∈ K, X.PosDef)
    (low : ∀ X ∈ K, ∀ h : X.PosDef, X ≠ mixed ι →
      ∀ ε : ℝ, 0 < ε → ∃ W ∈ K, (X*W).trace.re ≤ bottomValue h.1 + ε)
    (mem : ρ ∈ Γ) :
    let state := fun s => valid _ (inside ρ mem s)
    SpectrallyConstant ρ (fun s => (state s).1.isHermitian) ∧
      ∀ u v, ∀ ν : Measure ℝ, IsFiniteMeasureOnCompacts ν →
        totalInfo (state u) (invariantScores U) ν = totalInfo (state v) (invariantScores U) ν :=
  conservation_from_overlap ⟨regular,valid,inside,through,mixing,unique⟩ mem rich low hu hm hc

end Compact

/-- Purity is a separate measurement. There is no upper scale bound here. -/
theorem T8 (ha : State A) (hb : State B)
    (C : Finset ℝ) (size : C.card+1 = Fintype.card ι) (pos : ∀ c ∈ C, 0 < c) :
    let p := ha.1.isHermitian.eigenvalues
    let q := hb.1.isHermitian.eigenvalues
    ((A^2).trace.re = (B^2).trace.re ∧ ∀ c ∈ C, detector c A = detector c B) ↔
    ∀ x : ℝ, (univ.filter (fun i => p i = x)).card =
        (univ.filter (fun i => q i = x)).card := by
  have a := spectral_witness ha
  have b := spectral_witness hb
  apply Iff.trans _ (scale_test a.1.1 b.1.1 C size pos)
  simp only [forall_mem_insert, purity_zero_scale ha.1.isHermitian, purity_zero_scale hb.1.isHermitian]
  apply and_congr_right
  intro _
  refine forall_congr' fun c => forall_congr' fun hc => ?_
  rw [detector_spectrum (pos c hc).le a, detector_spectrum (pos c hc).le b]

omit [DecidableEq ι] in
/-- The scale and prior integrals with their constants and domains. -/
theorem T9 {p : ι → ℝ} (hp : ∀ i, 0 ≤ p i) (hn : ∑ i, p i = 1) :
    let k := fun c => Real.log c / Real.sqrt c *
      (SymmetryOrder.Probe.score c p - SymmetryOrder.Probe.score c (fun _ : ι => weight ι))
    IntegrableOn k (Set.Ioi 0) ∧
    -(∫ c in Set.Ioi (0:ℝ), k c) / (2 * Real.pi * Real.log 2) = deficit p ∧
    deficit p = (∫ t in (0:ℝ)..1, gain p t / t) / Real.log 2 := by
  obtain ⟨i,e⟩ := scale_transform hp
  exact ⟨i,e,(prior_integral hp hn).symm⟩

/-- Only the channel and input are given. Statehood and spectral witnesses
for the output are consequences, not hypotheses. -/
theorem T10 {E : Mat ι → Mat ι} (ch : CPTP E) (unit : E 1 = 1)
    (ha : State A) (ht : t ∈ Set.Ioo (0:ℝ) 1) :
    ∃ hb : State (E A),
      let p := ha.1.isHermitian.eigenvalues
      let q := hb.1.isHermitian.eigenvalues
      let iso := ∃ σ : Equiv.Perm ι, q ∘ σ = p
      (gain q t = gain p t ↔ iso) ∧ (deficit q = deficit p ↔ iso) ∧
      (¬iso → gain q t < gain p t ∧ deficit q < deficit p) := by
  have a := spectral_witness ha
  have b := ch.state a.state
  have hb : State (E A) := ⟨b.1,by rw [b.2, Complex.one_re]⟩
  refine ⟨hb,?_⟩
  simpa only [bits_deficit] using unital_spectrum ch unit a (spectral_witness hb) ht

/-- Each of the three tests on the same channel separately characterizes
one unitary action on every matrix. Unitality is not assumed here. -/
theorem T11 {E : Mat ι → Mat ι} (ch : CPTP E) {p : ι → ℝ}
    (hp : SymmetryOrder.Probe.Prob p) (distinct : Function.Injective p)
    {c : ℝ} (lo : 0 ≤ c) (hi : c ≤ 4/3) :
    let U := ∃ V : Mat ι, Vᴴ * V = 1 ∧ V * Vᴴ = 1 ∧ ∀ X, E X = V*X*Vᴴ
    (entropyProbes p E ↔ U) ∧ (probes p E ↔ U) ∧ (three p c E ↔ U) := by
  obtain ⟨a,b,d,_⟩ := three_tests ch hp distinct lo hi
  exact ⟨b.symm.trans d,a.symm.trans d,d⟩

end Unified.Paper
