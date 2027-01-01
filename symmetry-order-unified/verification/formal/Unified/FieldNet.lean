import Unified.GreenCut
import Unified.CovariantSlice
import Unified.KosakiRisk
import Mathlib.Algebra.Star.Subalgebra

/-! From spacetime test sections to a possibly noncommutative algebra,
allowing additional common observables such as conserved boundary data. -/
noncomputable section
namespace Unified.Cauchy
open Set MeasureTheory Cosmos
open scoped ENNReal

variable {M V W A : Type*} [TopologicalSpace M] [AddCommGroup V] [AddCommGroup W]
  (L : System M V W) (gen : (M → V) → A)

def OnShell (L : System M V W) (gen : (M → V) → A) : Prop :=
  ∀ f ∈ test L, ∀ g ∈ L.reg, HasCompactSupport g → gen (f - L.P g) = gen f

def sources (L : System M V W) (gen : (M → V) → A) (O : Set M) : Set A :=
  gen '' {f | f ∈ test L ∧ tsupport f ⊆ O}

variable [Module ℝ V] {b c : Band M}

theorem time_slice (eq : OnShell L gen) (data : GreenBand L b) :
    sources L gen b.region = gen '' test L := by
  apply Set.Subset.antisymm
  · exact Set.image_mono fun _ h => h.1
  · rintro _ ⟨f,hf,rfl⟩
    obtain ⟨g,hg,cg,p,s⟩ := green_representative L data hf
    exact ⟨_,⟨p,s⟩,eq f hf g hg cg⟩

variable [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]

def observables (L : System M V W) (gen : (M → V) → A) (C : Set A) (O : Set M) :
    Set A := ↑(StarAlgebra.adjoin ℝ (C ∪ sources L gen O))

omit [Module ℝ V] in
theorem available (C : Set A) (O : Set M) : Scalars (observables L gen C O) :=
  fun r => (StarAlgebra.adjoin ℝ (C ∪ sources L gen O)).smul_mem (one_mem _) r

theorem equality_algebra (C : Set A) (eq : OnShell L gen) (data : GreenBand L b) :
    observables L gen C b.region = ↑(StarAlgebra.adjoin ℝ (C ∪ gen '' test L)) := by
  rw [observables,time_slice L gen eq data]

theorem two_bands (C : Set A) (ω η : Input A)
    (eq : OnShell L gen) (db : GreenBand L b) (dc : GreenBand L c) :
    let E := quantum ω η
    let S := observables L gen C b.region
    let T := observables L gen C c.region
    profile E S = profile E T ∧ (∀ ν, total E S ν = total E T ν) ∧ kosaki E S = kosaki E T := by
  dsimp only
  rw [equality_algebra L gen C eq db,equality_algebra L gen C eq dc]
  exact ⟨rfl,fun _ => rfl,rfl⟩

theorem quantum_field [TopologicalSpace A] [ContinuousMul A] [ContinuousStar A]
    [ContinuousSub A] (C : Set A) (ω η : Input A) (co : Continuous ω.read)
    (ce : Continuous η.read) (eq : OnShell L gen) (data : GreenBand L b)
    (generates : Dense (↑(StarAlgebra.adjoin ℝ (C ∪ gen '' test L)) : Set A)) :
    let E := quantum ω η
    let S := observables L gen C b.region
    EqOn (profile E S) (profile E univ) (Ioo 0 1) ∧
      (∀ ν, total E S ν = total E univ ν) ∧ kosaki E S = kosaki E univ := by
  have sc := available L gen C b.region
  have dense : Dense (observables L gen C b.region) := by
    rw [equality_algebra L gen C eq data]
    exact generates
  obtain ⟨e,i⟩ := complete_slice ω η co ce sc dense
  exact ⟨e,i,(kosaki_identity (normalized ω η sc)).trans
    ((i volume).trans (kosaki_identity (normalized ω η all_scalars)).symm)⟩

/-- The matter case removes the entire auxiliary equation. -/
def matter (R : AddSubgroup (M → V)) (P : (M → V) → (M → V))
    (stable : ∀ f ∈ R, P f ∈ R) (loc : LocalAtGerms P) (zero : P 0 = 0) :
    System M V V where
  reg := R
  aux := {0}
  P := P
  D _ := 0
  T _ := 0
  preg := stable
  dreg _ _ := rfl
  treg _ _ := R.zero_mem
  plocal := loc
  dlocal _ _ _ _ := rfl
  pzero := zero
  tzero := rfl
  dadd _ _ _ _ := (zero_add _).symm
  bianchi _ _ := rfl

theorem matter_band {R : AddSubgroup (M → V)} {P : (M → V) → (M → V)}
    (stable : ∀ f ∈ R, P f ∈ R) (loc : LocalAtGerms P) (zero : P 0 = 0)
    (cut : ∀ u ∈ R, ∀ v ∈ R, splice b.switch u v ∈ R)
    (green : ∀ f ∈ R, HasCompactSupport f →
      ∀ a ∈ ({1-b.switch,b.switch} : Set (M → ℝ)),
        ∃ u ∈ R, P u = f ∧ IsCompact (tsupport a ∩ tsupport u)) :
    GreenBand (matter R P stable loc zero) b := by
  refine ⟨cut,fun f hf => ?_⟩
  have side (a : M → ℝ) (ha : a ∈ ({1-b.switch,b.switch} : Set (M → ℝ))) :
      OneSide (matter R P stable loc zero) a f := by
    obtain ⟨u,hu,pu,cu⟩ := green f hf.1 hf.2.1 a ha
    exact ⟨u,hu,tsupport u,(add_zero _).trans pu,Set.Subset.rfl,cu,fun _ h _ _ => h⟩
  exact ⟨side _ (by simp),side _ (by simp)⟩

end Unified.Cauchy
