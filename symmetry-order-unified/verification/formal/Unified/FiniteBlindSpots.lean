import Unified.FiniteScores

/-! A finite sample list is never a universal certificate for arbitrary
linear decision restrictions. The reference is uniform and all masses are positive. -/
noncomputable section
namespace Unified.PriorObstruction
open Set Cosmos

theorem table_exists (n : ℕ) :
    ∃ P : Table (Fin (n+2)), Function.Injective P.a := by
  let I := Fin (n+2)
  let q := (Fintype.card I : ℝ)⁻¹
  have cq : (0:ℝ) < Fintype.card I := Nat.cast_pos.mpr Fintype.card_pos
  have hq : 0 < q := inv_pos.mpr cq
  let w := fun i : I => (i.val : ℝ)+1
  have hw : ∀ i, 0 < w i := fun _ => by unfold w; positivity
  let a := fun i => w i / (∑ j, w j) / q
  have sw := Finset.sum_pos (s := Finset.univ) (f := w) (fun i _ => hw i) Finset.univ_nonempty
  have pa (i : I) : 0 < a i := div_pos (div_pos (hw i) sw) hq
  have norm : ∑ i, a i * q = 1 := by
    simp only [a,div_mul_cancel₀ _ hq.ne',← Finset.sum_div,div_self sw.ne']
  have flat : ∑ _ : I, q = 1 := by
    simp [q,cq.ne']
  refine ⟨⟨q,a,hq,pa,norm,flat⟩,fun i j hij => ?_⟩
  change a i = a j at hij
  simp only [a,w,div_left_inj' hq.ne'] at hij
  apply Fin.ext
  exact_mod_cast add_right_cancel ((div_left_inj' sw.ne').mp hij)

theorem finite_blind_spots (K : Finset ℝ) :
    ∃ P : Table (Fin (K.card+2)), ∃ S : Submodule ℝ (Fin (K.card+2) → ℝ), 1 ∈ S ∧
      ∀ t ∈ Ioo (0:ℝ) 1,
        (profile (data P) S t = profile (data P) univ t ↔ t ∈ K) ∧
        (t ∉ K → profile (data P) S t < profile (data P) univ t) := by
  obtain ⟨P,inj⟩ := table_exists K.card
  let S := decisions P.a K
  have one : 1 ∈ S := unit P.a K
  refine ⟨P,S,one,fun t ht => ?_⟩
  have eq : profile (data P) S t = profile (data P) univ t ↔ t ∈ K :=
    (exact_test P ht S one).trans ⟨only_listed P.ap inj (by simp) ht,listed P.ap ht⟩
  refine ⟨eq,fun out => lt_of_le_of_ne ?_ (mt eq.mp out)⟩
  exact profile_mono (normalized (actual P) (white P) (fun r => S.smul_mem r one))
    (subset_univ _) ht

end Unified.PriorObstruction
