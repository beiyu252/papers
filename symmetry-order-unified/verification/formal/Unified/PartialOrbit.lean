import Unified.ReadingPropagation
import Unified.PaperOrbit

/-!
A full solution of a linear equation need not be a state except on the
observed level set. This file promotes the state condition first, then
uses T28, whose continuation argument now has its bounded trajectory.
-/
noncomputable section
namespace Unified.Contact

open Set Filter Topology Matrix SymmetryOrderLaw
open scoped Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I] {A : ℝ → Mat I}
  {L : Mat I →ₗ[ℝ] Mat I} {a c : ℝ}

def Rigid (A : ℝ → Mat I) : Prop :=
  ∃ h : ∀ t, State (A t), SpectrallyConstant A (fun t => (h t).1.1)

def Fiber (A : ℝ → Mat I) (c : ℝ) : Set ℝ := {t | Reading (A t) c}

variable [Nonempty I]

theorem constant_of_rigid (h : Rigid A) (t : ℝ) :
    ∀ u, Reading (A u) (entropyRead (A t) (h.choose t)) := by
  intro u
  have hv := h.choose
  have e := h.choose_spec u t
  exact ⟨hv u,(same_values (X := ⟨_,hv u⟩) (Y := ⟨_,hv t⟩) e).2⟩

theorem at_limit (ode : Follows L A) (he : ∃ᶠ t in 𝓝[≠] a, Reading (A t) c) :
    (∀ t, Reading (A t) c) ∧ Rigid A := by
  have all := level (Observations.orbit_analytic ode) he
  have h := all
  choose hv eq using h
  exact ⟨all,hv,(Paper.T28 hv ode).1.mp (fun s t => (eq s).trans (eq t).symm)⟩

theorem accumulation_iff (ode : Follows L A) :
    Accumulates (Fiber A c) ↔ ∀ t, Reading (A t) c := by
  constructor
  · rintro ⟨a,ha⟩
    exact (at_limit ode (a := a) (c := c) ha).1
  · intro h
    exact ⟨0,(Eventually.of_forall h).frequently⟩

theorem rigid_iff (ode : Follows L A) :
    Rigid A ↔ ∃ c, Accumulates (Fiber A c) := by
  constructor
  · intro h
    exact ⟨_,(accumulation_iff ode).mpr (constant_of_rigid h 0)⟩
  · rintro ⟨c,a,he⟩
    exact (at_limit ode (a := a) (c := c) he).2

theorem finite_hits (ode : Follows L A) (hn : ¬ Rigid A)
    (c : ℝ) {K : Set ℝ} (hk : IsCompact K) : (K ∩ Fiber A c).Finite :=
  locally_finite (fun h => hn ((rigid_iff ode).mpr ⟨c,h⟩)) hk

theorem bounded_test (ode : Follows L A) {s : Set ℝ} (hs : Bornology.IsBounded s)
    (hi : s.Infinite) (he : ∀ t ∈ s, Reading (A t) c) :
    (∀ t, Reading (A t) c) ∧ Rigid A := by
  obtain ⟨a,ha⟩ := bounded_samples hs hi
  exact at_limit ode (a := a) (ha.mono he)

end Unified.Contact
