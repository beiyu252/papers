import Unified.Master
import Unified.Quadratic

/-! The minimum-eigenvalue formulation used in the article, including
its quantifiers, and the block-resolved derivative of every power trace. -/
noncomputable section
namespace Unified
open Matrix SymmetryOrderLaw Finset MeasureTheory
open SymmetryOrder.Kraus (mixed)
open scoped ComplexOrder Matrix.Norms.Operator
variable {ι : Type} [Fintype ι] [DecidableEq ι] [Nonempty ι]
variable {A B : Mat ι} {K : Set (Mat ι)}

def bottomValue (a : A.IsHermitian) : ℝ :=
  (levels a).min' (univ_nonempty.image _)

theorem bottom_le (a : A.IsHermitian) (hb : State B) :
    bottomValue a ≤ reading A B := by
  have e : bottomValue a = ∑ z ∈ levels a, bottomValue a * reading (block a z) B := by
    rw [← Finset.mul_sum,level_sum a hb,mul_one]
  rw [e, ← level_mean a B]
  exact sum_le_sum fun z hz =>
    mul_le_mul_of_nonneg_right (min'_le _ z hz) (block_nonneg a z hb)

/-- A scalar density matrix in a fixed nonempty dimension must be I/d. -/
theorem nonscalar_iff (ha : State A) :
    (∀ c : ℝ, A ≠ c • (1 : Mat ι)) ↔ A ≠ mixed ι := by
  constructor
  · intro h he
    apply h (weight ι)
    rw [he]
    ext i j
    simp [mixed,weight,Complex.real_smul]
  · intro h c he
    have e := state_trace ha
    rw [he,trace_smul,trace_one,Complex.real_smul] at e
    have hcard : (Fintype.card ι : ℂ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
    have en : (c:ℂ) = (Fintype.card ι : ℂ)⁻¹ := by
      simpa using (eq_div_iff hcard).mpr e
    apply h
    rw [he]
    ext i j
    simp [mixed, Complex.real_smul, en]

def MinimumOverlap (K : Set (Mat ι)) : Prop :=
  ∀ A ∈ K, ∀ a : A.PosDef, A ≠ mixed ι →
    ∀ ε : ℝ, 0 < ε → ∃ W ∈ K, reading A W ≤ bottomValue a.1 + ε

theorem minimum_iff (valid : ∀ X ∈ K, State X) :
    MinimumOverlap K ↔ MinimumApprox K := by
  constructor
  · intro h X hx a hn ε he
    obtain ⟨W,hw,e⟩ := h X hx a ((nonscalar_iff (valid X hx)).mp hn) ε he
    refine ⟨W,hw,fun i => e.trans (add_le_add ?_ le_rfl)⟩
    exact min'_le _ _ (mem_image_of_mem _ (mem_univ i))
  · intro h X hx a hn ε he
    obtain ⟨W,hw,e⟩ := h X hx a ((nonscalar_iff (valid X hx)).mpr hn) ε he
    have low : bottomValue a.1 ∈ levels a.1 := min'_mem _ _
    obtain ⟨i,_,hi⟩ := mem_image.mp low
    exact ⟨W,hw,hi ▸ e i⟩

theorem minimum_glb (valid : ∀ X ∈ K, State X) (h : MinimumOverlap K)
    (ha : A ∈ K) (a : A.PosDef) (hn : A ≠ mixed ι) :
    IsGLB (reading A '' K) (bottomValue a.1) := by
  constructor
  · rintro _ ⟨X,hx,rfl⟩
    exact bottom_le a.1 (valid X hx)
  · intro b hb
    by_contra! e
    have ep : 0 < (b-bottomValue a.1)/2 := by linarith
    obtain ⟨X,hx,hu⟩ := h A ha a hn _ ep
    have lo : b ≤ reading A X := hb (Set.mem_image_of_mem _ hx)
    linarith

omit [Nonempty ι] in
theorem block_power_rate {ρ : ℝ → Mat ι} {V : Mat ι} {s : ℝ}
    (h : HasDerivAt ρ V s) (a : (ρ s).IsHermitian) (n : ℕ) :
    HasDerivAt (fun r => ((ρ r)^(n+1)).trace.re)
      ((n+1:ℝ) * ∑ z ∈ levels a, z^n * reading (block a z) V) s := by
  rw [show (∑ z ∈ levels a, z^n * reading (block a z) V) = reading ((ρ s)^n) V
    from against_power V a n]
  exact power_rate h n

theorem conservation_from_overlap {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [CompactSpace G] [MeasurableSpace G] [BorelSpace G] [T2Space G] {U : G → Mat ι}
    {Γ : Set (ℝ → Mat ι)} {ρ : ℝ → Mat ι}
    (h : HistoryData Γ K) (mem : ρ ∈ Γ)
    (rich : ∃ X ∈ K, X.PosDef) (low : MinimumOverlap K)
    (hu : ∀ g, (U g)ᴴ * U g = 1)
    (hm : ∀ g g', U (g*g') = U g * U g') (hc : Continuous U) :
    let state := fun s => h.valid _ (h.inside ρ mem s)
    SpectrallyConstant ρ (fun s => (state s).1.isHermitian) ∧
      ∀ u v, ∀ ν : Measure ℝ, IsFiniteMeasureOnCompacts ν →
        totalInfo (state u) (invariantScores U) ν = totalInfo (state v) (invariantScores U) ν :=
  master_conservation h mem rich ((minimum_iff h.valid).mp low) hu hm hc

end Unified
