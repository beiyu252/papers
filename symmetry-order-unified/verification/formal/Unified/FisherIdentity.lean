import Unified.AlgebraicModes

/-!
The ambient field version used for analytic functions. The only logarithm
hypothesis here is its derivative, not the existence of a global branch.
-/
noncomputable section
namespace Unified.AlgebraicModes

open IntermediateField Finset DiffField Directions

variable {C F : Type} [Field C] [Field F] [Algebra C F] [CharZero C] {ι : Type} [Fintype ι]

theorem in_cover {K : Type} [Field K] [Algebra C K] [Algebra K F] [IsScalarTower C K F]
    {s : Finset F} {B : IntermediateField C F} (hb : B = adjoin C (s : Set F))
    [Algebra B K] [IsScalarTower B K F] [FiniteDimensional B K]
    (D : Derivation ℤ F F) (hc : Constants C D) (ms : ∀ z ∈ s, Mode C D z)
    (d : Derivation ℤ K K) (comm : ∀ z, D (algebraMap K F z) = algebraMap K F (d z))
    (x l : ι → F) (u : ι → K) (hu : ∀ i, x i = algebraMap K F (u i))
    (dl : ∀ i, D (l i) = D (x i) / x i)
    (hn : ∃ c : C, algebraMap C F c = ∑ i, x i * l i) :
    ∑ i, (D (x i)) ^ 2 / x i = 0 := by
  obtain ⟨t,ft,mt⟩ := lift_modes D hb ms d comm
  have lc (i) : D (l i) = algebraMap K F (d (u i) / u i) := by
    rw [dl, hu, comm, map_div₀]
  obtain ⟨c,he⟩ := hn
  have rel : LogRows.Rel l u := by
    refine ⟨algebraMap C K c, ?_⟩
    rw [← IsScalarTower.algebraMap_apply C K F, he]
    simp only [hu]
  have hz := LogRows.fisher comm (cover_constants D hc d comm) t mt u lc rel
  simpa only [hu,comm,map_sum,map_div₀,map_pow,map_zero] using congrArg (algebraMap K F) hz

theorem fisher (D : Derivation ℤ F F) (hc : Constants C D)
    (s : Finset F) (ms : ∀ z ∈ s, Mode C D z)
    (x l : ι → F) (hx : ∀ i, IsAlgebraic (adjoin C (s : Set F)) (x i))
    (dl : ∀ i, D (l i) = D (x i) / x i)
    (hn : ∃ c : C, algebraMap C F c = ∑ i, x i * l i) :
    ∑ i, (D (x i)) ^ 2 / x i = 0 := by
  let B := adjoin C (s : Set F)
  have hs : Stable D B := by
    apply stable_generated D hc.1
    intro z hz
    obtain ⟨w,hw⟩ := ms z hz
    rw [hw]
    exact mul_mem (B.algebraMap_mem _) (subset_adjoin _ _ hz)
  let K := adjoin B (Set.range x)
  haveI : FiniteDimensional B K := finiteDimensional_adjoin
    (by rintro _ ⟨i,rfl⟩; exact (hx i).isIntegral)
  letI : IsScalarTower C K F := IsScalarTower.of_algebraMap_eq (fun _ => rfl)
  let u (i : ι) : K := ⟨x i,subset_adjoin _ _ (Set.mem_range_self i)⟩
  exact in_cover (B := B) rfl D hc ms (restrictD D K (stable_cover D hs K))
    (fun _ => rfl) x l u (fun _ => rfl) dl hn

end Unified.AlgebraicModes
