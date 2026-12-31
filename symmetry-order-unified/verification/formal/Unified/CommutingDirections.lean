import Unified.DirectionBasis

/-!
Continuation of the logarithmic identity along an independent mode.
The time derivation D and the Euler derivation δ commute. Their mixed
logarithmic derivatives agree, so the discrepancy is a time constant.
It is absorbed by the logarithmic differential of the mode itself.
-/
noncomputable section
namespace Unified.Directions

open IntermediateField Finset DiffField

variable {C K : Type} [Field C] [Field K] [Algebra C K] {ι : Type} [Fintype ι]

def Constants (C : Type) [Field C] [Algebra C K] (D : Derivation ℤ K K) : Prop :=
  (∀ c : C, D (algebraMap C K c) = 0) ∧
    ∀ z, D z = 0 → ∃ a : C, algebraMap C K a = z

theorem mixed (D δ : Derivation ℤ K K) (comm : ∀ z, D (δ z) = δ (D z)) (y : K) :
    D (δ y / y) = δ (D y / y) := by
  rw [D.leibniz_div, δ.leibniz_div, comm]
  simp only [smul_eq_mul]
  ring

theorem discrepancy (D δ : Derivation ℤ K K) (hc : Constants C D)
    (dc : ∀ c : C, δ (algebraMap C K c) = 0) (comm : ∀ z, D (δ z) = δ (D z))
    (h : K) (c : ι → C) (y : ι → K)
    (he : D h = ∑ i, algebraMap C K (c i) * (D (y i) / y i)) :
    ∃ a : C, δ h = algebraMap C K a + ∑ i, algebraMap C K (c i) * (δ (y i) / y i) := by
  let b := ∑ i, algebraMap C K (c i) * (δ (y i) / y i)
  have dd : D (δ h - b) = 0 := by
    rw [map_sub, comm, he, sub_eq_zero]
    unfold b
    rw [map_sum, map_sum]
    apply sum_congr rfl
    intro i _
    rw [D.leibniz, δ.leibniz, hc.1, dc, smul_zero, smul_zero, mixed D δ comm]
  obtain ⟨a,ha⟩ := hc.2 _ dd
  exact ⟨a, (eq_sub_iff_add_eq.mp ha).symm⟩

theorem commutes [CharZero C] (D δ : Derivation ℤ K K) {E : IntermediateField C K}
    (hs : Stable D E) (de : ∀ a : E, δ (algebraMap E K a) = 0)
    {x : K} [FiniteDimensional E⟮x⟯ K] (dx : δ x = x) {w : C}
    (mx : D x = algebraMap C K w * x) : ∀ z, D (δ z) = δ (D z) := by
  have ax : ⁅D,δ⁆ x = 0 := by
    rw [Derivation.commutator_apply, dx, mx, δ.leibniz, dx,
      IsScalarTower.algebraMap_apply C E K, de, smul_zero, add_zero, smul_eq_mul, sub_self]
  have ae (a : E) : ⁅D,δ⁆ (algebraMap E K a) = 0 := by
    rw [Derivation.commutator_apply, de, map_zero, sub_eq_zero]
    exact (de ⟨D a,hs _ a.2⟩).symm
  have ac : ∀ c : E⟮x⟯, ⁅D,δ⁆ (algebraMap E⟮x⟯ K c) = 0 :=
    fun c => kills_generated _ ae (fun _ e => by rw [Set.mem_singleton_iff.mp e]; exact ax) _ c.2
  intro z
  exact sub_eq_zero.mp (kills_algebraic _ ac (IsAlgebraic.of_finite E⟮x⟯ z))

theorem vanishes [CharZero C] (D : Derivation ℤ K K) (hc : Constants C D)
    {E : IntermediateField C K} (hs : Stable D E)
    {x : K} [FiniteDimensional E⟮x⟯ K] (tx : Transcendental E x)
    {w : C} (mx : D x = algebraMap C K w * x)
    (h : K) (c : ι → C) (y : ι → K)
    (he : D h = ∑ i, algebraMap C K (c i) * (D (y i) / y i)) :
    ∃ δ : Derivation ℤ K K, δ x = x ∧ (∀ a ∈ E, δ a = 0) ∧ δ h = 0 := by
  obtain ⟨δ,dx,de⟩ := RationalDirection.euler_exists tx
  have dc (a : C) : δ (algebraMap C K a) = 0 := by
    rw [IsScalarTower.algebraMap_apply C E K, de]
  obtain ⟨a,ha⟩ := discrepancy D δ hc dc (commutes D δ hs de dx mx) h c y he
  refine ⟨δ, dx, fun b hb => de ⟨b,hb⟩, ?_⟩
  by_cases hh : IsAlgebraic E h
  · exact kills_algebraic _ de hh
  have th : Transcendental E h := hh
  haveI := DirectionBasis.change_parameter x th
  have nx : x ≠ 0 := by
    rintro rfl
    exact tx isAlgebraic_zero
  let b : Option ι → E := fun i => algebraMap C E (i.elim a c)
  let g : Option ι → K := fun i => i.elim x y
  apply LogObstruction.no_primitive δ h de th b g
  rw [Fintype.sum_option]
  simp only [b,g, Option.elim, dx, div_self nx, mul_one,
    ← IsScalarTower.algebraMap_apply C E K]
  exact ha

end Unified.Directions
