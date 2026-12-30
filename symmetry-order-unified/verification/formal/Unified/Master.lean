import Unified.Information
import Unified.Probes

/-! One theorem for all mixtures of prior settings. The two physical
times can use different symmetry groups but the same prior measure. -/
noncomputable section
namespace Unified
open Matrix SymmetryOrderLaw MeasureTheory Finset
open scoped ComplexOrder

variable {ι : Type} [Fintype ι] [DecidableEq ι] [Nonempty ι]

section Snapshots
variable {G H : Type} [Group G] [Group H] [MeasurableSpace G] [MeasurableSpace H]
    [MeasurableMul G] [MeasurableMul H]
    {μ : Measure G} [IsProbabilityMeasure μ] [Measure.IsMulLeftInvariant μ]
    {κ : Measure H} [IsProbabilityMeasure κ] [Measure.IsMulLeftInvariant κ]
    {U : G → Mat ι} {W : H → Mat ι} {A B C D : Mat ι}

theorem transfer_all (ha : State A) (hb : State B) (avg : WeakAverage A B U μ)
    (hc : State C) (hd : State D) (avg' : WeakAverage C D W κ)
    (iso : ∀ a : ℝ, (univ.filter (fun i => ha.1.isHermitian.eigenvalues i = a)).card =
      (univ.filter (fun i => hc.1.isHermitian.eigenvalues i = a)).card)
    (ν : Measure ℝ) [IsFiniteMeasureOnCompacts ν] :
    totalInfo ha (invariantScores U) ν = totalInfo hc (invariantScores W) ν := by
  have eq : gain ha.1.isHermitian.eigenvalues = gain hc.1.isHermitian.eigenvalues := by
    funext t
    exact all_statistics (powers_of_multiplicity _ _ iso) (atom (weight ι) t)
  rw [information_total ν ha hb avg, information_total ν hc hd avg', eq]

theorem universal_iff (ha : State A) (hb : State B) (avg : WeakAverage A B U μ)
    (hc : State C) (hd : State D) (avg' : WeakAverage C D W κ)
    (T : Finset ℝ) (size : T.card + 1 = Fintype.card ι)
    (inside : ∀ t ∈ T, t ∈ Set.Ioo (0:ℝ) 1) :
    let left := totalInfo ha (invariantScores U)
    let right := totalInfo hc (invariantScores W)
    let iso := ∀ a : ℝ, (univ.filter (fun i => ha.1.isHermitian.eigenvalues i = a)).card =
      (univ.filter (fun i => hc.1.isHermitian.eigenvalues i = a)).card
    ((∀ t ∈ T, left (pointPrior t) = right (pointPrior t)) ↔ iso) ∧
    ((∀ ν : Measure ℝ, IsFiniteMeasureOnCompacts ν → left ν = right ν) ↔ iso) := by
  have hp := (spectral_witness ha).1
  have hq := (spectral_witness hc).1
  have fromPoints (e : ∀ t ∈ T, totalInfo ha (invariantScores U) (pointPrior t) =
      totalInfo hc (invariantScores W) (pointPrior t)) :=
    (finite_test hp.1 hq.1 hp.2 hq.2 T size inside).mp (by
      intro t ht
      have h := e t ht
      rw [information_total _ ha hb avg, information_total _ hc hd avg',
        read_point (inside t ht), read_point (inside t ht)] at h
      exact h)
  exact ⟨⟨fromPoints, fun iso t _ => transfer_all ha hb avg hc hd avg' iso _⟩,
    ⟨fun h => fromPoints (fun t _ => h _ inferInstance),
      fun iso ν _ => transfer_all ha hb avg hc hd avg' iso ν⟩⟩

end Snapshots

section Complete
variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [CompactSpace G] [MeasurableSpace G] [BorelSpace G] [T2Space G] {U : G → Mat ι}

/-- The master law requires only the physical history assumptions,
a continuous unitary representation and a locally finite prior measure.
The average, the trace identities and the spectrum are derived. -/
theorem master_conservation {Γ : Set (ℝ → Mat ι)} {K : Set (Mat ι)} {ρ : ℝ → Mat ι}
    (h : HistoryData Γ K) (mem : ρ ∈ Γ)
    (rich : ∃ A ∈ K, A.PosDef) (low : MinimumApprox K)
    (hu : ∀ g, (U g)ᴴ * U g = 1)
    (hm : ∀ g g', U (g*g') = U g * U g') (hc : Continuous U) :
    let state := fun s => h.valid _ (h.inside ρ mem s)
    SpectrallyConstant ρ (fun s => (state s).1.isHermitian) ∧
      ∀ u v, ∀ ν : Measure ℝ, IsFiniteMeasureOnCompacts ν →
        totalInfo (state u) (invariantScores U) ν = totalInfo (state v) (invariantScores U) ν := by
  have av (s : ℝ) := compact_average hu hm hc (h.valid _ (h.inside ρ mem s))
  have iso := (compact_conservation h mem rich low hu hm hc).1
  refine ⟨iso, ?_⟩
  intro u v ν _
  exact transfer_all _ (av u).1 (av u).2 _ (av v).1 (av v).2 (iso u v) ν

end Complete

open SymmetryOrder.Kraus SymmetryOrder.Probe
open SymmetryOrder.Prediction.MatrixStates (probes)

/-- In the original scale interval, the prediction, scale and
entropy tests on the prescribed three states are interchangeable. -/
theorem three_tests {E : SymmetryOrderLaw.Mat ι → SymmetryOrderLaw.Mat ι} (hc : CPTP E)
    {p : ι → ℝ} (hp : Prob p) (hi : Function.Injective p)
    {c : ℝ} (h0 : 0 ≤ c) (h1 : c ≤ 4/3) :
    (three p c E ↔ probes p E) ∧ (three p c E ↔ entropyProbes p E) ∧
    (three p c E ↔ conjugation E) ∧ (three p c E ↔ allScales E) := by
  obtain ⟨K,tp,rfl⟩ := representation hc
  have h := three_iff K tp hp hi h0 h1
  have k := entropy_criterion hc hp hi
  have f := h.1.trans k.2.1.symm
  exact ⟨f.trans k.1,f,h.1,h.1.trans h.2⟩

end Unified
