import Unified.Mixture

/-! Quantifiers matter: a single scalar on every path of a convex
family that visits the white state gives a complete spectral invariant.
No continuity or differentiability is required. -/
noncomputable section
namespace Unified
open Matrix SymmetryOrderLaw Finset
open SymmetryOrder.Kraus (mixed)
open SymmetryOrder.Prediction.MatrixStates (statistic white_zero)
open scoped ComplexOrder

variable {ι : Type} [Fintype ι] [DecidableEq ι] [Nonempty ι] {A B : Mat ι}

theorem sampling_grid (ι : Type) [Fintype ι] [Nonempty ι] :
    ∃ R : Finset ℝ, R.card+1 = Fintype.card ι ∧ ∀ r ∈ R, r ∈ Set.Ioc (0:ℝ) 1 := by
  let d := Fintype.card ι
  have hd : 0 < d := Fintype.card_pos
  have hr : (0:ℝ) < d := by exact_mod_cast hd
  let f (k : ℕ) := ((k:ℝ)+1) / d
  have inj : Function.Injective f := by
    intro i j e
    have eq := (div_left_inj' hr.ne').mp e
    exact_mod_cast add_right_cancel eq
  refine ⟨(range (d-1)).image f, ?_, ?_⟩
  · rw [card_image_of_injective _ inj,card_range]
    exact Nat.sub_add_cancel hd
  · intro r h
    obtain ⟨i,hi,rfl⟩ := mem_image.mp h
    have le : i+1 ≤ d := by have hh := mem_range.mp hi; omega
    exact ⟨div_pos (by positivity) hr,(div_le_one hr).mpr (by exact_mod_cast le)⟩

omit [Nonempty ι] in
theorem uniform_state (ha : State A)
    (e : ha.1.isHermitian.eigenvalues = fun _ => weight ι) : A = mixed ι := by
  obtain ⟨_,V,_,hw,he⟩ := spectral_witness ha
  have diag : SymmetryOrder.Kraus.diag (fun _ : ι => weight ι) = mixed ι := by
    ext i j
    by_cases h : i = j <;> simp [h, SymmetryOrder.Kraus.diag, weight, mixed]
  rw [e,diag,mixed,mul_smul_comm,Matrix.mul_one,smul_mul_assoc,hw] at he
  exact he

def predictionRead (A : Mat ι) (ha : State A) := statistic (spectral_witness ha).state
def entropyRead (A : Mat ι) (ha : State A) := deficit ha.1.isHermitian.eigenvalues

theorem white_prediction (ha : State A) (e : predictionRead A ha = 0) : A = mixed ι := by
  change statistic _ = 0 at e
  rw [← first_paper ha, gain] at e
  have ht : (1/2 : ℝ) ∈ Set.Ioo (0:ℝ) 1 := by constructor <;> norm_num
  have h (i : ι) := mix_pos (weight_pos ι) (ha.1.eigenvalues_nonneg i) ht
  have nn (i : ι) (_ : i ∈ univ) :
      0 ≤ atom (weight ι) (1/2) (ha.1.isHermitian.eigenvalues i) := by
    exact div_nonneg (mul_nonneg (by norm_num) (sq_nonneg _)) (h i).le
  apply uniform_state ha
  funext i
  have v := (sum_eq_zero_iff_of_nonneg nn).mp e i (mem_univ _)
  by_contra hn
  have hs := sq_pos_of_ne_zero (sub_ne_zero.mpr hn)
  exact (div_pos (mul_pos (by norm_num : (0:ℝ) < 1/2*(1-1/2)) hs) (h i)).ne v.symm

theorem white_entropy (ha : State A) (e : entropyRead A ha = 0) : A = mixed ι :=
  uniform_state ha (bits_zero_uniform (spectral_witness ha).1 ((bits_deficit _).trans e))

def Conserved (Γ : Set (ℝ → Mat ι)) (F : (X : Mat ι) → State X → ℝ) : Prop :=
  ∀ γ ∈ Γ, ∀ u v (hu : State (γ u)) (hv : State (γ v)), F (γ u) hu = F (γ v) hv

variable {Γ : Set (ℝ → Mat ι)}

theorem white_path {F : (X : Mat ι) → State X → ℝ}
    (valid : ∀ γ ∈ Γ, ∀ s, State (γ s))
    (visit : ∃ γ ∈ Γ, ∃ t, γ t = mixed ι)
    (zero : F (mixed ι) (white_state ι) = 0)
    (only : ∀ A (ha : State A), F A ha = 0 → A = mixed ι)
    (cons : Conserved Γ F) : (fun _ => mixed ι) ∈ Γ := by
  obtain ⟨γ,hγ,t,e⟩ := visit
  have he : γ = fun _ => mixed ι := by
    funext s
    apply only (γ s) (valid γ hγ s)
    rw [cons γ hγ s t (valid γ hγ s) (valid γ hγ t)]
    have aux : ∀ X : Mat ι, X = mixed ι → ∀ hX : State X, F X hX = 0 := by
      rintro _ rfl _
      exact zero
    exact aux _ e _
  exact he ▸ hγ

/-- Conservation is required for all admissible histories, including
mixtures with the derived constant white history. -/
theorem convex_family_equivalence
    (valid : ∀ γ ∈ Γ, ∀ s, State (γ s)) (cv : Convex ℝ Γ)
    (visit : ∃ γ ∈ Γ, ∃ t, γ t = mixed ι) :
    let iso := ∀ γ, ∀ hγ : γ ∈ Γ,
      SpectrallyConstant γ (fun t => (valid γ hγ t).1.isHermitian)
    (Conserved Γ predictionRead ↔ iso) ∧ (Conserved Γ entropyRead ↔ iso) := by
  obtain ⟨R,size,inside⟩ := sampling_grid ι
  have test (F : (X : Mat ι) → State X → ℝ) (cons : Conserved Γ F)
      (w : (fun _ => mixed ι) ∈ Γ) (γ : ℝ → Mat ι) (hγ : γ ∈ Γ) (u v : ℝ)
      (r : ℝ) (hr : r ∈ R) :
      F (blend (γ u) r) (blend_state (valid γ hγ u) (inside r hr)) =
        F (blend (γ v) r) (blend_state (valid γ hγ v) (inside r hr)) := by
    have a := inside r hr
    have m := cv hγ w a.1.le (sub_nonneg.mpr a.2) (by ring)
    exact cons _ m u v (blend_state (valid γ hγ u) a) (blend_state (valid γ hγ v) a)
  have z : entropyRead (mixed ι) (white_state ι) = 0 := by
    rw [entropyRead,spectrum_deficit (white_state ι) SymmetryOrder.Kraus.mixed_spectrum,← bits_deficit]
    exact uniform_bits
  constructor
  · constructor
    · intro h γ hγ u v
      have w := white_path valid visit (F := predictionRead) white_zero
        (fun _ ha => white_prediction ha) h
      exact (mixed_tests (valid γ hγ u) (valid γ hγ v) R size inside).1.mp
        (test predictionRead h w γ hγ u v)
    · intro iso γ hγ u v hu hv
      rw [predictionRead,predictionRead,← first_paper hu,← first_paper hv]
      exact all_statistics (powers_of_multiplicity _ _ (iso γ hγ u v)) (atom (weight ι) (1/2))
  · constructor
    · intro h γ hγ u v
      have w := white_path valid visit z (fun _ ha => white_entropy ha) h
      exact (mixed_tests (valid γ hγ u) (valid γ hγ v) R size inside).2.mp
        (test entropyRead h w γ hγ u v)
    · intro iso γ hγ u v hu hv
      have eq := all_statistics (powers_of_multiplicity _ _ (iso γ hγ u v))
        (fun x => x * Real.log x)
      rw [entropyRead,entropyRead,← bits_deficit,← bits_deficit,bits,bits,eq]

end Unified
