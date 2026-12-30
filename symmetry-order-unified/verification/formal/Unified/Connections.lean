import Unified.Sharp

/-! A comparison chain may switch histories and may identify two
representatives of the same spectrum. Testing needs only finitely many
such connections, with no new state-preparation assumption. -/
noncomputable section
namespace Unified
open Finset Matrix SymmetryOrderLaw
open Cuts (dominates hinge)
open scoped ComplexOrder

variable {ι : Type} [Fintype ι] [DecidableEq ι] [Nonempty ι]
variable {X Y : Snapshot ι} {Γ : Paths ι}

def linked (Γ : Paths ι) :=
  Relation.EqvGen (fun X Y : Snapshot ι => onPath Γ X Y ∨ sameSpectrum X Y)

theorem linked_value {b : Bool} (c : Conserved Γ (Cuts.source b)) (h : linked Γ X Y) :
    Cuts.level b X = Cuts.level b Y := by
  induction h with
  | rel x y r =>
    rcases r with m|m
    · exact conserved_iff_pairs.mp c x y m
    · cases b
      · exact (same_values m).2
      · exact (same_values m).1
  | refl => rfl
  | symm _ _ _ eq => exact eq.symm
  | trans _ _ _ _ _ h₁ h₂ => exact h₁.trans h₂

def witnessed (Γ : Paths ι) (X Y : Snapshot ι) (r : ℝ) : Prop :=
  ∃ h : r ∈ Set.Ioc (0:ℝ) 1, linked Γ (depolarize X r h) (depolarize Y r h)

def completeTests (Γ : Paths ι) : Prop :=
  ∀ X Y : Snapshot ι, onPath Γ X Y →
    dominates X Y ∨ dominates Y X ∨
    ∃ R : Finset ℝ, R.card + 1 = Fintype.card ι ∧ ∀ r ∈ R, witnessed Γ X Y r

theorem connected_tests (h : completeTests Γ) :
    (Conserved Γ predictionRead ↔ familyIso Γ) ∧
    (Conserved Γ entropyRead ↔ familyIso Γ) := by
  have dir (b : Bool) (c : Conserved Γ (Cuts.source b)) : familyIso Γ := by
    intro X Y pair
    have e := conserved_iff_pairs.mp c X Y pair
    rcases h X Y pair with d|d|⟨R,size,all⟩
    · cases b
      · exact (Cuts.ordered_test d).2.mp e
      · exact (Cuts.ordered_test d).1.mp e
    · have inv : sameSpectrum Y X := by
        cases b
        · exact (Cuts.ordered_test d).2.mp e.symm
        · exact (Cuts.ordered_test d).1.mp e.symm
      exact fun z => (inv z).symm
    · have pos (r) (hr : r ∈ R) := (all r hr).choose
      have readings (r) (hr : r ∈ R) := linked_value c (all r hr).choose_spec
      obtain ⟨a,k⟩ := mixed_tests X.2 Y.2 R size pos
      cases b
      · exact k.mp readings
      · exact a.mp readings
  exact ⟨⟨dir true,fun u => (iso_conserves u).1⟩,⟨dir false,fun u => (iso_conserves u).2⟩⟩

omit [Nonempty ι] in
theorem spectral_sum {X : Snapshot ι} {p : ι → ℝ}
    (hs : SymmetryOrder.Kraus.Spectrum X.1 p) (f : ℝ → ℝ) :
    ∑ i, f (levelsOf X i) = ∑ i, f (p i) := by
  obtain ⟨_,V,hv,hw,he⟩ := hs
  apply all_statistics _ f
  intro n
  have h : X.1^n = rot V ((SymmetryOrder.Kraus.diag p)^n) := by
    induction n with
    | zero => rw [pow_zero,pow_zero,rot,Matrix.mul_one,hw]
    | succ n ih =>
      rw [pow_succ,pow_succ,ih,← rot_prod hv,show rot V (SymmetryOrder.Kraus.diag p) = X.1 from he.symm]
  unfold levelsOf
  rw [← trace_moment, h, rot, SymmetryOrder.Kraus.trace_rotate V hv, SymmetryOrder.Kraus.diag,
    diagonal_pow, trace_diagonal]
  simp [Complex.re_sum,← Complex.ofReal_pow]

theorem scaled_cut (X : Snapshot ι) {r : ℝ} (h : r ∈ Set.Ioc (0:ℝ) 1) (x : ℝ) :
    ∑ j, hinge (r*x + (1-r)*weight ι) (levelsOf (depolarize X r h) j) =
      r * ∑ j, hinge x (levelsOf X j) := by
  rw [spectral_sum (X:=depolarize X r h) (blend_spectrum X.2 h),mul_sum]
  apply sum_congr rfl
  intro j _
  unfold hinge dilute levelsOf
  rw [add_sub_add_right_eq_sub, mul_max_of_nonneg _ _ h.1.le, mul_zero, mul_sub]

theorem dominates_reflect {r : ℝ} (hr : r ∈ Set.Ioc (0:ℝ) 1)
    (h : dominates (depolarize X r hr) (depolarize Y r hr)) : dominates X Y := by
  intro x
  apply le_of_mul_le_mul_left _ hr.1
  rw [← scaled_cut X hr x,← scaled_cut Y hr x]
  exact h _

end Unified
