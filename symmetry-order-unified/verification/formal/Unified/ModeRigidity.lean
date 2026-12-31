import Unified.CommutingDirections

/-!
Algebraic primitives of constant linear combinations of logarithmic
derivatives over a finite set of modes are constant. Frequencies may
be repeated, dependent, or zero. The empty set of modes is allowed.
-/
noncomputable section
namespace Unified.Directions

open IntermediateField Finset DiffField

variable {C K : Type} [Field C] [Field K] [Algebra C K] {ι : Type} [Fintype ι]

def Mode (C : Type) [Field C] [Algebra C K] (D : Derivation ℤ K K) (x : K) : Prop :=
  ∃ w : C, D x = algebraMap C K w * x

theorem sum_apply_D (v : ι → Derivation ℤ K K) (x : K) : (∑ i, v i) x = ∑ i, v i x :=
  map_sum (show (Derivation ℤ K K) →+ K from
    { toFun := fun d => d x, map_zero' := rfl, map_add' := fun _ _ => rfl }) v _

theorem basis_vanish [CharZero C] (D : Derivation ℤ K K) (hc : Constants C D)
    (s : Finset K) [FiniteDimensional (adjoin C (s : Set K)) K] [DecidableEq K]
    (mi : ∀ x ∈ s, Transcendental (adjoin C (↑(s.erase x) : Set K)) x)
    (ms : ∀ x ∈ s, Mode C D x)
    (h : K) (c : ι → C) (y : ι → K)
    (he : D h = ∑ i, algebraMap C K (c i) * (D (y i) / y i)) : D h = 0 := by
  let E (i : s) := adjoin C (↑(s.erase i.val) : Set K)
  choose w hw using fun i : s => ms i i.2
  have one_dir (i : s) :
      ∃ δ : Derivation ℤ K K, δ i = i ∧ (∀ a ∈ E i, δ a = 0) ∧ δ h = 0 := by
    have hs : Stable D (E i) := by
      apply stable_generated D hc.1
      intro z hz
      obtain ⟨f,hf⟩ := ms z (mem_of_mem_erase hz)
      rw [hf]
      exact mul_mem ((E i).algebraMap_mem f) (subset_adjoin _ _ hz)
    haveI := DirectionBasis.remove_one C i.2
    exact vanishes D hc hs (mi i i.2) (hw i) h c y he
  choose δ hδ using one_dir
  let P : Derivation ℤ K K := ∑ i : s, algebraMap C K (w i) • δ i
  have eval (z : K) : P z = ∑ i : s, algebraMap C K (w i) * δ i z := sum_apply_D _ _
  have ph : P h = 0 := by
    rw [eval]
    exact sum_eq_zero fun i _ => by rw [(hδ i).2.2, mul_zero]
  have pc (a : C) : (D-P) (algebraMap C K a) = 0 := by
    rw [Derivation.sub_apply,hc.1,eval]
    suffices (∑ i : s, algebraMap C K (w i) * δ i (algebraMap C K a)) = 0 by rw [this,sub_zero]
    exact sum_eq_zero fun i _ => by rw [(hδ i).2.1 _ ((E i).algebraMap_mem a), mul_zero]
  have px (z : K) (hz : z ∈ (s : Set K)) : (D-P) z = 0 := by
    let j : s := ⟨z,hz⟩
    rw [Derivation.sub_apply,eval,sum_eq_single j]
    · rw [show δ j z = z from (hδ j).1]
      exact sub_eq_zero.mpr (hw j)
    · intro i _ hij
      have hij' : z ≠ i.val := fun e => hij (Subtype.ext e.symm)
      have hz' : z ∈ E i := subset_adjoin _ _ (show z ∈ (↑(s.erase i.val) : Set K)
        from mem_erase.mpr ⟨hij',hz⟩)
      rw [(hδ i).2.1 z hz',mul_zero]
    · simp
  let B := adjoin C (s : Set K)
  have pb (a : B) : (D-P) (algebraMap B K a) = 0 := kills_generated _ pc px _ a.2
  have pf := kills_algebraic _ pb (IsAlgebraic.of_finite B h)
  rwa [Derivation.sub_apply,ph,sub_zero] at pf

theorem primitive [CharZero C] (D : Derivation ℤ K K) (hc : Constants C D)
    (s : Finset K) [FiniteDimensional (adjoin C (s : Set K)) K]
    (ms : ∀ x ∈ s, Mode C D x)
    (h : K) (c : ι → C) (y : ι → K)
    (he : D h = ∑ i, algebraMap C K (c i) * (D (y i) / y i)) : D h = 0 := by
  classical
  obtain ⟨t,ts,ft,mt⟩ := DirectionBasis.minimal C s
  exact basis_vanish D hc t mt (fun x hx => ms x (ts hx)) h c y he

end Unified.Directions
