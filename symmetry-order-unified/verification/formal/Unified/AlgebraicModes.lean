import Unified.EntropyRows

/-!
Pass from algebraic elements of an ambient differential field to one
finite cover containing the particular levels in question. The logarithms
are kept outside the cover.
-/
noncomputable section
namespace Unified.AlgebraicModes

open IntermediateField Finset DiffField Directions

variable {C F : Type} [Field C] [Field F] [Algebra C F] {ι : Type} [Fintype ι]

variable {K : Type} [Field K] [Algebra C K] [Algebra K F] [IsScalarTower C K F]

theorem finite_right {B : Type} [Field B] [Algebra B K] [FiniteDimensional B K]
    (L : IntermediateField C K) (inc : ∀ a : B, algebraMap B K a ∈ L) :
    FiniteDimensional L K := by
  letI : Algebra B L := ((algebraMap B K).codRestrict L inc).toAlgebra
  letI : IsScalarTower B L K := IsScalarTower.of_algebraMap_eq (fun _ => rfl)
  exact FiniteDimensional.right B L K

theorem lift_modes (D : Derivation ℤ F F) {s : Finset F}
    {B : IntermediateField C F} (hb : B = adjoin C (s : Set F))
    (ms : ∀ x ∈ s, Mode C D x) [Algebra B K] [IsScalarTower B K F] [FiniteDimensional B K]
    (d : Derivation ℤ K K) (comm : ∀ z, D (algebraMap K F z) = algebraMap K F (d z)) :
    ∃ t : Finset K, FiniteDimensional (adjoin C (t : Set K)) K ∧ ∀ z ∈ t, Mode C d z := by
  classical
  have sub (x : s) : x.val ∈ B := by rw [hb]; exact subset_adjoin _ _ x.2
  let f (x : s) : K := algebraMap B K ⟨x.val,sub x⟩
  let t := s.attach.image f
  let φ := IsScalarTower.toAlgHom C K F
  have hf (x : s) : φ (f x) = x.val :=
    (IsScalarTower.algebraMap_apply B K F ⟨x.val,sub x⟩).symm
  have hi : φ '' (t : Set K) = (s : Set F) := by
    unfold t
    rw [coe_image, coe_attach, Set.image_image]
    simp only [hf, Set.image_univ]
    exact Subtype.range_val
  let L := adjoin C (t : Set K)
  have eq : L.map φ = B :=
    (adjoin_map C (t : Set K) φ).trans ((congrArg (adjoin C) hi).trans hb.symm)
  have inc (a : B) : algebraMap B K a ∈ L := by
    have ha : (a : F) ∈ L.map φ := eq.symm ▸ a.2
    obtain ⟨b,hb',he⟩ := ha
    have e : b = algebraMap B K a := φ.injective (he.trans (IsScalarTower.algebraMap_apply B K F a))
    exact e ▸ hb'
  refine ⟨t,finite_right L inc,?_⟩
  intro z hz
  have him : φ z ∈ (s : Set F) := hi ▸ Set.mem_image_of_mem φ (show z ∈ (t : Set K) from hz)
  obtain ⟨w,hw⟩ := ms (φ z) him
  refine ⟨w,(algebraMap K F).injective ?_⟩
  rw [← comm, map_mul, ← IsScalarTower.algebraMap_apply C K F]
  exact hw

theorem stable_cover [CharZero C] (D : Derivation ℤ F F)
    {B : IntermediateField C F} (hs : Stable D B)
    (K : IntermediateField B F) [FiniteDimensional B K] : Stable D K := by
  intro z hz
  have ha : IsAlgebraic B z := isAlgebraic_iff.mp (IsAlgebraic.of_finite B (⟨z,hz⟩ : K))
  exact (adjoin_simple_le_iff.mpr hz) (algebraic_rate D B hs ha)

theorem cover_constants
    (D : Derivation ℤ F F) (hc : Constants C D) (d : Derivation ℤ K K)
    (comm : ∀ z, D (algebraMap K F z) = algebraMap K F (d z)) : Constants C d := by
  constructor
  · intro a
    apply (algebraMap K F).injective
    rw [← comm, ← IsScalarTower.algebraMap_apply, hc.1, map_zero]
  · intro z hz
    obtain ⟨a,ha⟩ := hc.2 (algebraMap K F z) (by rw [comm,hz,map_zero])
    exact ⟨a,(algebraMap K F).injective ((IsScalarTower.algebraMap_apply C K F a).symm.trans ha)⟩

end Unified.AlgebraicModes
