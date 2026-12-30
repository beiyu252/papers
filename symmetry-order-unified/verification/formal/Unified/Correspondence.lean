import Unified.Family
import Unified.RelativeEntropy
import Unified.OneInput

/-! Direct statements for the operational totals, including the family
equivalence and the differential criterion. -/
noncomputable section
namespace Unified
open Matrix SymmetryOrderLaw MeasureTheory Finset
open SymmetryOrder.Kraus (mixed)
open scoped ComplexOrder

variable {ι : Type} [Fintype ι] [DecidableEq ι] [Nonempty ι] {A B : Mat ι}
variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [CompactSpace G] [MeasurableSpace G] [BorelSpace G] [T2Space G] {U : G → Mat ι}

section Arbitrary

variable {H : Type} [Group H] [MeasurableSpace H] [MeasurableMul H]
    {μ : Measure H} [IsProbabilityMeasure μ] [Measure.IsMulLeftInvariant μ] {V : H → Mat ι}

theorem point_information (ha : State A) (hb : State B) (avg : WeakAverage A B V μ)
    {t : ℝ} (ht : t ∈ Set.Ioo (0:ℝ) 1) :
    information ha (invariantScores V) (pointPrior t) =
      (gain hb.1.isHermitian.eigenvalues t,
       gain ha.1.isHermitian.eigenvalues t - gain hb.1.isHermitian.eigenvalues t) := by
  rw [information, read_point ht, read_point ht, (trial_parts ha hb avg ht).1,
    (trial_parts ha hb avg ht).2]

theorem gain_zero_iff (ha : State A) {t : ℝ} (ht : t ∈ Set.Ioo (0:ℝ) 1) :
    gain ha.1.isHermitian.eigenvalues t = 0 ↔ A = mixed ι := by
  let p := ha.1.isHermitian.eigenvalues
  have hp : ∀ i, 0 ≤ p i := (spectral_witness ha).1.1
  have h₁ := ht.1
  have h₂ := sub_pos.mpr ht.2
  have hn (i : ι) : 0 ≤ atom (weight ι) t (p i) :=
    div_nonneg (mul_nonneg (mul_pos h₁ h₂).le (sq_nonneg _))
      (mix_pos (weight_pos ι) (hp i) ht).le
  constructor
  · intro h
    apply uniform_state ha
    funext i
    have e := (Finset.sum_eq_zero_iff_of_nonneg fun j _ => hn j).mp h i (mem_univ i)
    have z := (div_eq_zero_iff.mp e).resolve_right (mix_pos (weight_pos ι) (hp i) ht).ne'
    exact sub_eq_zero.mp (sq_eq_zero_iff.mp
      ((mul_eq_zero.mp z).resolve_left (mul_pos h₁ h₂).ne'))
  · intro hA
    subst A
    rw [show ha.1.isHermitian.eigenvalues = _ from white_eigenvalues]
    simp [gain,atom]

end Arbitrary

/-- A readout of the whole-state information, integrated on the open interval. -/
def measureRead (V : G → Mat ι) (ν : Measure ℝ) (X : Mat ι) (h : State X) :=
  totalInfo h (invariantScores V) ν

variable (hu : ∀ g, (U g)ᴴ * U g = 1)
    (hm : ∀ g g', U (g*g') = U g * U g') (hc : Continuous U)
include hu hm hc

theorem total_as_experiment (ha : State A) {t : ℝ} (ht : t ∈ Set.Ioo (0:ℝ) 1) :
    measureRead U (pointPrior t) A ha = gain ha.1.isHermitian.eigenvalues t := by
  have avg := compact_average hu hm hc ha
  rw [measureRead, totalInfo, point_information ha avg.1 avg.2 ht]
  dsimp
  ring

theorem total_as_bits (ha : State A) :
    measureRead U entropyPrior A ha = deficit ha.1.isHermitian.eigenvalues := by
  have avg := compact_average hu hm hc ha
  exact (all_formulas ha avg.1 avg.2).1

theorem family_total_iff {Γ : Set (ℝ → Mat ι)}
    (valid : ∀ γ ∈ Γ, ∀ s, State (γ s)) (cv : Convex ℝ Γ)
    (visit : ∃ γ ∈ Γ, ∃ t, γ t = mixed ι) :
    let iso := ∀ γ, ∀ hγ : γ ∈ Γ,
      SpectrallyConstant γ (fun t => (valid γ hγ t).1.isHermitian)
    (Conserved Γ (measureRead U (pointPrior (1/2))) ↔ iso) ∧
    (Conserved Γ (measureRead U entropyPrior) ↔ iso) ∧
    ((∀ ν : Measure ℝ, IsFiniteMeasureOnCompacts ν →
      Conserved Γ (measureRead U ν)) ↔ iso) := by
  have g : measureRead U (pointPrior (1/2)) = predictionRead := by
    funext X ha
    exact (total_as_experiment hu hm hc ha (by constructor <;> norm_num)).trans (first_paper ha)
  have e : measureRead U entropyPrior = entropyRead := by
    funext X ha
    exact total_as_bits hu hm hc ha
  dsimp only
  rw [g,e]
  obtain ⟨a,b⟩ := convex_family_equivalence valid cv visit
  refine ⟨a,b,⟨fun h => b.mp (by rw [← e]; exact h entropyPrior inferInstance),?_⟩⟩
  intro iso ν _ γ mem u v ha hb
  have avgu := compact_average hu hm hc ha
  have avgv := compact_average hu hm hc hb
  exact transfer_all ha avgu.1 avgu.2 hb avgv.1 avgv.2 (iso γ mem u v) ν

theorem drift_iff_every_total {ρ : ℝ → Mat ι}
    (valid : ∀ s, State (ρ s)) (hd : Differentiable ℝ ρ) :
    DriftFree ρ (fun s => (valid s).1.isHermitian) ↔
    ∀ u v, ∀ ν : Measure ℝ, IsFiniteMeasureOnCompacts ν →
      totalInfo (valid u) (invariantScores U) ν =
      totalInfo (valid v) (invariantScores U) ν := by
  rw [drift_iff_spectrum _ hd]
  have av (s : ℝ) := compact_average hu hm hc (valid s)
  constructor
  · intro iso u v ν _
    exact transfer_all _ (av u).1 (av u).2 _ (av v).1 (av v).2 (iso u v) ν
  intro all u v
  obtain ⟨R,n,inside⟩ := sampling_grid ι
  let T := R.image (fun r => r/2)
  have size : T.card + 1 = Fintype.card ι := by
    have inj : Function.Injective (fun r : ℝ => r/2) := by
      intro x y he
      dsimp at he
      linarith
    rw [show T.card = R.card from card_image_of_injective R inj, n]
  have ok (t : ℝ) (ht : t ∈ T) : t ∈ Set.Ioo (0:ℝ) 1 := by
    obtain ⟨r,hr,rfl⟩ := mem_image.mp ht
    obtain ⟨h₁,h₂⟩ := inside r hr
    constructor <;> linarith
  exact (universal_iff _ (av u).1 (av u).2 _ (av v).1 (av v).2 T size ok).2.mp (all u v)

end Unified
