import Unified.Radiation
import Unified.CosmicField
import Unified.NoImplementer

/-! A time-dependent, infinite-dimensional Weyl field. A common algebra
of solutions carries the conserved pair. No unitary in the fixed Gaussian
representation identifies the two equal-time label systems. -/
noncomputable section
namespace Unified.Radiation
open Set Filter Slab Coherent FLRW Cosmos Pencil MeasureTheory

variable {I H : Type*} {e d : I → ℝ} [NormedAddCommGroup H] [InnerProductSpace ℂ H]

def Resonant (e : I → ℝ) : Prop :=
  {i | ∃ n : ℕ, 0 < n ∧ e i = (n:ℝ)^2}.Infinite

theorem dilation (F : Modes e) (d : I → ℝ) (band : Resonant e) :
    ∃ᶠ i in cofinite, forward F last (kick d 1 i) = kick d ratio i := by
  apply band.frequently_cofinite.mono
  rintro i ⟨n,hn,he⟩
  apply Finsupp.ext
  intro j
  rw [forward,block_at]
  by_cases same : j = i
  · subst j
    rw [kick,kick,Finsupp.single_eq_same,Finsupp.single_eq_same,mul_one,squeeze F i hn he]
    rw [mul_comm ratio]
  · rw [kick,kick,Finsupp.single_eq_of_ne same,Finsupp.single_eq_of_ne same,map_zero]

def readout (F : Modes e) (G : Family d H) (t : ℝ) (x : Phase I) :=
  G.W (backward F t x)

variable (F : Modes e) (G : Family d H)

theorem label_law : OnSolutions (reciprocal scale) (stiffness scale e 0) 0 last (readout F G) :=
  local_relation F G.W

theorem label_zero (x : Phase I) : readout F G 0 x = G.W x := by
  have m : (0:ℝ) ∈ Icc 0 last := left_mem_Icc.mpr last_pos.le
  have e := returns F m x
  rw [start] at e
  rw [readout,e]

theorem label_CCR [CompleteSpace H] {t : ℝ} (ht : t ∈ Icc 0 last) :
    CCR (readout F G t) := by
  have h := canonical_relations G
  constructor
  · rw [readout,map_zero,h.zero]
  · intro x y
    rw [readout,readout,readout,h.product,map_add,twist,twist,canonical_back F ht]
  · intro x
    rw [readout,readout,h.involution,map_neg]

theorem impossible (hd : ∀ i, 0 < d i) (band : Resonant e) :
    ¬∃ U : H ≃ₗᵢ[ℂ] H, ∀ v x, readout F G last x (U v) = U (readout F G 0 x v) := by
  rintro ⟨U,h⟩
  apply no_spatial_unitary G hd growth (forward F last) (dilation F d band)
  refine ⟨U.symm,fun v x => ?_⟩
  have eq := h (U.symm v) (forward F last x)
  rw [U.apply_symm_apply,label_zero,readout,returns F (right_mem_Icc.mpr last_pos.le)] at eq
  exact ((U.toEquiv.eq_symm_apply).mpr eq.symm)

theorem expanding [CompleteSpace H] (hd : ∀ i, 0 < d i) (band : Resonant e)
    (C : Set (H →L[ℂ] H)) (ω η : Input (H →L[ℂ] H)) :
    (¬∃ U : H ≃ₗᵢ[ℂ] H, ∀ v x, readout F G last x (U v) = U (readout F G 0 x v)) ∧
    ∀ t ∈ Icc 0 last,
      let E := quantum ω η
      let S := sector (readout F G) C t
      let T := sector (readout F G) C 0
      CCR (readout F G t) ∧ profile E S = profile E T ∧
      (∀ ν, total E S ν = total E T ν) ∧ kosaki E S = kosaki E T ∧
      ∃! μ : Measure Pencil.Axis, Represents μ (bayes E S) ∧ Represents μ (bayes E T) := by
  exact ⟨impossible F G hd band,fun t ht => ⟨label_CCR F G ht,
    cosmic_conservation (by unfold scale; fun_prop) scale_pos (fun _ => continuousOn_const)
      (label_law F G) C ω η ht⟩⟩

end Unified.Radiation
