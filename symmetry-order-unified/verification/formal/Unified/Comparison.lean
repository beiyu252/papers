import Unified.Correspondence

/-! Values at snapshots, which may be compared across several histories.
The family is not assumed convex or nonempty. -/
noncomputable section
namespace Unified
open Finset Matrix SymmetryOrderLaw MeasureTheory
open SymmetryOrder.Kraus (mixed)
open scoped ComplexOrder

abbrev Snapshot (ι : Type) [Fintype ι] := {X : Mat ι // State X}
abbrev Reader (ι : Type) [Fintype ι] := (X : Mat ι) → State X → ℝ
abbrev Paths (ι : Type) := Set (ℝ → Mat ι)

variable {ι : Type} [Fintype ι] [DecidableEq ι] [Nonempty ι]
variable {Γ : Paths ι} {X Y : Snapshot ι}

def levelsOf (X : Snapshot ι) := X.2.1.isHermitian.eigenvalues
def countLevel (X : Snapshot ι) (a : ℝ) :=
  (univ.filter fun i => levelsOf X i = a).card
def sameSpectrum (X Y : Snapshot ι) : Prop := ∀ a, countLevel X a = countLevel Y a
def predValue (X : Snapshot ι) := predictionRead X.1 X.2
def entValue (X : Snapshot ι) := entropyRead X.1 X.2

theorem values (X : Snapshot ι) :
    predValue X = gain (levelsOf X) (1/2) ∧ entValue X = bits (levelsOf X) :=
  ⟨(first_paper X.2).symm,(bits_deficit _).symm⟩

omit [Nonempty ι] in
theorem levels_prob (X : Snapshot ι) : SymmetryOrder.Probe.Prob (levelsOf X) :=
  (spectral_witness X.2).1

theorem same_values (h : sameSpectrum X Y) :
    predValue X = predValue Y ∧ entValue X = entValue Y := by
  have poweq := powers_of_multiplicity (levelsOf X) (levelsOf Y) h
  rw [(values X).1,(values Y).1,(values X).2,(values Y).2]
  refine ⟨all_statistics poweq (atom (weight ι) (1/2)),?_⟩
  unfold bits
  rw [all_statistics poweq (fun x => x * Real.log x)]

def depolarize (X : Snapshot ι) (r : ℝ) (h : r ∈ Set.Ioc (0:ℝ) 1) : Snapshot ι :=
  ⟨blend X.1 r,blend_state X.2 h⟩

theorem depolarize_one (X : Snapshot ι) (h : (1:ℝ) ∈ Set.Ioc (0:ℝ) 1) :
    depolarize X 1 h = X := by
  apply Subtype.ext
  simp [depolarize,blend]

theorem depolarize_mul (X : Snapshot ι) {r s : ℝ}
    (hr : r ∈ Set.Ioc (0:ℝ) 1) (hs : s ∈ Set.Ioc (0:ℝ) 1)
    (h : s*r ∈ Set.Ioc (0:ℝ) 1) :
    depolarize (depolarize X r hr) s hs = depolarize X (s*r) h := by
  apply Subtype.ext
  simp only [depolarize,blend,smul_add,smul_smul,add_assoc,← add_smul]
  rw [show s*(1-r)+(1-s)=1-s*r by ring]

omit [Nonempty ι] in
def onPath (Γ : Paths ι) (X Y : Snapshot ι) : Prop :=
  ∃ γ ∈ Γ, ∃ u v, γ u = X.1 ∧ γ v = Y.1

def familyIso (Γ : Paths ι) : Prop :=
  ∀ X Y : Snapshot ι, onPath Γ X Y → sameSpectrum X Y

omit [Nonempty ι] in
theorem family_spectra (valid : ∀ γ ∈ Γ, ∀ s, State (γ s)) :
    familyIso Γ ↔ ∀ γ, ∀ hγ : γ ∈ Γ,
      SpectrallyConstant γ (fun s => (valid γ hγ s).1.isHermitian) := by
  constructor
  · intro h γ hγ s t
    exact h ⟨_,valid γ hγ s⟩ ⟨_,valid γ hγ t⟩ ⟨γ,hγ,s,t,rfl,rfl⟩
  · rintro h ⟨_,_⟩ ⟨_,_⟩ ⟨γ,hγ,s,t,rfl,rfl⟩
    exact h γ hγ s t

omit [Nonempty ι] [DecidableEq ι] in
theorem conserved_iff_pairs {F : Reader ι} :
    Conserved Γ F ↔ ∀ X Y : Snapshot ι, onPath Γ X Y → F X.1 X.2 = F Y.1 Y.2 := by
  constructor
  · rintro h ⟨_,ha⟩ ⟨_,hb⟩ ⟨γ,hγ,s,t,rfl,rfl⟩
    exact h _ hγ s t ha hb
  · intro h γ hγ s t ha hb
    exact h ⟨_,ha⟩ ⟨_,hb⟩ ⟨γ,hγ,s,t,rfl,rfl⟩

theorem iso_conserves (h : familyIso Γ) :
    Conserved Γ predictionRead ∧ Conserved Γ entropyRead :=
  ⟨conserved_iff_pairs.mpr fun X Y p => (same_values (h X Y p)).1,
   conserved_iff_pairs.mpr fun X Y p => (same_values (h X Y p)).2⟩

theorem low_dimension (hd : Fintype.card ι ≤ 2) (X Y : Snapshot ι) :
    (predValue X = predValue Y ↔ sameSpectrum X Y) ∧
    (entValue X = entValue Y ↔ sameSpectrum X Y) := by
  let D : Finset ℝ := if Fintype.card ι = 1 then ∅ else {1}
  have card : D.card+1 = Fintype.card ι := by
    have n : 0 < Fintype.card ι := Fintype.card_pos
    unfold D
    split <;> simp <;> omega
  have pos : ∀ r ∈ D, r ∈ Set.Ioc (0:ℝ) 1 := by
    unfold D
    split <;> simp
  obtain ⟨a,b⟩ := mixed_tests X.2 Y.2 D card pos
  have all (F : Snapshot ι → ℝ) (e : F X = F Y) :
      ∀ r, ∀ k : r ∈ D, F (depolarize X r (pos r k)) = F (depolarize Y r (pos r k)) := by
    intro r k
    have hr : r = 1 := by unfold D at k; split at k <;> simp at k; exact k
    subst r
    rw [depolarize_one,depolarize_one,e]
  exact ⟨⟨fun e => a.mp (all predValue e),fun h => (same_values h).1⟩,
    ⟨fun e => b.mp (all entValue e),fun h => (same_values h).2⟩⟩

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [CompactSpace G] [MeasurableSpace G] [BorelSpace G] [T2Space G] {U : G → Mat ι}

/-- No assumptions on the family for this equivalence. -/
theorem all_measures (hu : ∀ g, (U g)ᴴ * U g = 1)
    (hm : ∀ g g', U (g*g') = U g * U g') (hc : Continuous U) :
    (∀ ν : Measure ℝ, IsFiniteMeasureOnCompacts ν → Conserved Γ (measureRead U ν)) ↔
      familyIso Γ := by
  constructor
  · intro h X Y link
    obtain ⟨R,n,inside⟩ := sampling_grid ι
    let T := R.image (fun r => r/2)
    have size : T.card+1 = Fintype.card ι := by
      have inj : Function.Injective (fun r : ℝ => r/2) := by
        intro x y e; dsimp at e; linarith
      exact (congrArg (· + 1) (card_image_of_injective R inj)).trans n
    have ok (t : ℝ) (ht : t ∈ T) : t ∈ Set.Ioo (0:ℝ) 1 := by
      obtain ⟨r,hr,rfl⟩ := mem_image.mp ht
      obtain ⟨a,b⟩ := inside r hr
      constructor <;> linarith
    have a := compact_average hu hm hc X.2
    have b := compact_average hu hm hc Y.2
    exact (universal_iff X.2 a.1 a.2 Y.2 b.1 b.2 T size ok).2.mp
      fun ν _ => conserved_iff_pairs.mp (h ν inferInstance) X Y link
  · intro h ν _
    apply conserved_iff_pairs.mpr
    intro X Y link
    have a := compact_average hu hm hc X.2
    have b := compact_average hu hm hc Y.2
    exact transfer_all X.2 a.1 a.2 Y.2 b.1 b.2 (h X Y link) ν

end Unified
