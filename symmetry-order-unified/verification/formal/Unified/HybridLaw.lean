import Unified.TwoSpectra
import Unified.Cost

/-! Passage from prior readings to actual matrix dilutions. -/
noncomputable section
namespace Unified.Hybrid
open Finset Matrix SymmetryOrderLaw Settings
open scoped ComplexOrder Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I] [Nonempty I]
variable {R : Finset ℝ} {v : ℝ} {ρ : ℝ → Mat I}

def samples (h : ∀ s, State (ρ s)) (s : ℝ) : Snapshot I := ⟨_,h s⟩

theorem matrix_data (h : ∀ s, State (ρ s)) (sz : R.card+2 = Fintype.card I)
    (inside : ∀ r ∈ R, r ∈ Set.Ioc (0:ℝ) 1) (hv : v ∈ Set.Ioc (0:ℝ) 1)
    (gs : ∀ r ∈ R, fixed ρ (true,r)) (e : fixed ρ (false,v)) :
    Common (samples h) (R.image fun r => r/2) v := by
  have inj : Function.Injective (fun r : ℝ => r/2) := by
    intro a b he
    dsimp at he
    linarith
  refine ⟨by rw [card_image_of_injective R inj,sz],?_,hv,?_,?_⟩
  · intro t ht
    obtain ⟨r,hr,rfl⟩ := mem_image.mp ht
    exact half (inside r hr)
  · intro s t j hj
    obtain ⟨r,hr,rfl⟩ := mem_image.mp hj
    have a := inside r hr
    have z := gs r hr _ (Set.mem_singleton _) s t (blend_state (h s) a) (blend_state (h t) a)
    have eq := ((mixed_readouts (h s) a).1.symm.trans z).trans (mixed_readouts (h t) a).1
    have u := (spectral_witness (h s)).1
    have w := (spectral_witness (h t)).1
    rw [dilution u.1 a,dilution w.1 a] at eq
    exact mul_left_cancel₀ (div_ne_zero a.1.ne' (by linarith [a.2])) eq
  · intro s t
    have z := e _ (Set.mem_singleton _) s t (blend_state (h s) hv) (blend_state (h t) hv)
    have eq := ((mixed_readouts (h s) hv).2.symm.trans z).trans (mixed_readouts (h t) hv).2
    exact (bits_deficit _).trans (eq.trans (bits_deficit _).symm)

theorem hybrid_suffices (h : ∀ s, State (ρ s)) (c : Continuous ρ)
    (sz : R.card+2 = Fintype.card I) (inside : ∀ r ∈ R, r ∈ Set.Ioc (0:ℝ) 1)
    (hv : v ∈ Set.Ioc (0:ℝ) 1) (gs : ∀ r ∈ R, fixed ρ (true,r)) (e : fixed ρ (false,v)) :
    familyIso {ρ} := by
  have m := matrix_data h sz inside hv gs e
  have f : Continuous (samples h) := c.subtype_mk h
  rintro ⟨_,a⟩ ⟨_,b⟩ ⟨γ,k,s,t,rfl,rfl⟩
  obtain rfl := Set.mem_singleton_iff.mp k
  exact connected m f s t

theorem three_continuous (hd : Fintype.card I = 3) (h : ∀ s, State (ρ s)) (c : Continuous ρ) :
    (Conserved {ρ} predictionRead ∧ Conserved {ρ} entropyRead) ↔ familyIso {ρ} := by
  refine ⟨fun p => ?_,iso_conserves⟩
  apply hybrid_suffices (R:={1}) (v:=1) h c (by simp [hd]) (by simp) (by simp)
  · simpa only [mem_singleton,forall_eq,fixed_one] using
      (show Conserved {ρ} (Cuts.source true) from p.1)
  · exact (fixed_one _ false).mpr p.2

end Unified.Hybrid
