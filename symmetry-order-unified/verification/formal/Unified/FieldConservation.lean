import Unified.FieldNet

/-! The topology need only make two costs continuous. This avoids assuming
joint continuity of multiplication on an unbounded operator domain. -/
noncomputable section
namespace Unified.Cauchy
open Set MeasureTheory Cosmos

variable {M V W A : Type*} [TopologicalSpace M] [AddCommGroup V] [Module ℝ V]
  [AddCommGroup W] [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]
  (L : System M V W) (gen : (M → V) → A) (C : Set A)
  {b : Band M} (ω η : Input A)

def CompletePair (ω η : Input A) (S : Set A) : Prop :=
  let E := quantum ω η
  EqOn (profile E S) (profile E univ) (Ioo 0 1) ∧
    (∀ ν, total E S ν = total E univ ν) ∧ kosaki E S = kosaki E univ

theorem field_costs [TopologicalSpace A] (cm : Continuous (quantum ω η).miss)
    (ca : Continuous (quantum ω η).alarm) (eq : OnShell L gen) (data : GreenBand L b)
    (generates : Dense (↑(StarAlgebra.adjoin ℝ (C ∪ gen '' test L)) : Set A)) :
    CompletePair ω η (observables L gen C b.region) := by
  have ok := normalized ω η (available L gen C b.region)
  have ou := normalized ω η all_scalars
  have dense : Dense (observables L gen C b.region) := by
    rw [equality_algebra L gen C eq data]
    exact generates
  obtain ⟨e,i⟩ := two_way ok ou (subset_simulation _ (subset_univ _))
    (dense_recovery cm ca (fun x _ => dense x))
  exact ⟨e,i,(kosaki_identity ok).trans ((i volume).trans (kosaki_identity ou).symm)⟩

theorem quantum_matter [TopologicalSpace A] (cm : Continuous (quantum ω η).miss)
    (ca : Continuous (quantum ω η).alarm)
    {R : AddSubgroup (M → V)} {P : (M → V) → (M → V)}
    (stable : ∀ f ∈ R, P f ∈ R) (loc : LocalAtGerms P) (zero : P 0 = 0)
    (cut : ∀ u ∈ R, ∀ v ∈ R, splice b.switch u v ∈ R)
    (green : ∀ f ∈ R, HasCompactSupport f →
      ∀ a ∈ ({1-b.switch,b.switch} : Set (M → ℝ)),
        ∃ u ∈ R, P u = f ∧ IsCompact (tsupport a ∩ tsupport u))
    (eq : OnShell (matter R P stable loc zero) gen)
    (generates : Dense (↑(StarAlgebra.adjoin ℝ
      (C ∪ gen '' test (matter R P stable loc zero))) : Set A)) :
    CompletePair ω η (observables (matter R P stable loc zero) gen C b.region) :=
  field_costs _ gen C ω η cm ca eq (matter_band stable loc zero cut green) generates

end Unified.Cauchy
