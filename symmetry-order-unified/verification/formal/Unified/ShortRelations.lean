import Unified.LinearConsistency

/-! Short consistency tests impose no constraints on a set in
linear general position if each tested tuple is too short. -/
noncomputable section
namespace Unified.Relations

open Set Module SymmetryOrderLaw Window Contact
open scoped Matrix.Norms.Operator

variable {V W : Type} [AddCommGroup V] [Module ℝ V] [AddCommGroup W] [Module ℝ W]
  {T : Type} {X : T → V} {Y : T → W} {r : ℕ}

def IndependentUpTo (r : ℕ) (X : T → V) : Prop :=
  ∀ (K : Type) [Fintype K], Fintype.card K ≤ r →
    ∀ (s : K → T), Function.Injective s → LinearIndependent ℝ (X ∘ s)

theorem automatic (h : IndependentUpTo (r+1) X) (Y : T → W) : Consistent r X Y := by
  classical
  intro K _ le s a t e
  let g : Option K → T := fun i => i.elim t s
  have q := h (range g) ((Fintype.card_range_le g).trans
    (by rw [Fintype.card_option];omega)) Subtype.val Subtype.val_injective
  obtain ⟨L,b⟩ := extend_independent q (Y ∘ Subtype.val)
  have eq (i : Option K) : L (X (g i)) = Y (g i) := b ⟨_,Set.mem_range_self i⟩
  have ys (i : K) : L (X (s i)) = Y (s i) := eq (some i)
  have yt : L (X t) = Y t := eq none
  have f := congrArg L e
  simpa only [map_sum,map_smul,ys,yt] using f

theorem under_linear {B : T → V} {D : V →ₗ[ℝ] W}
    (h : IndependentUpTo r B) (inj : Function.Injective D) :
    IndependentUpTo r (D ∘ B) :=
  fun K _ le s hs => (h K le s hs).map' D (LinearMap.ker_eq_bot.mpr inj)

end Unified.Relations
