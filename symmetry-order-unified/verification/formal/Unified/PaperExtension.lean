import Unified.Paper
import Unified.Greatest
import Unified.AnyList
import Unified.FiniteOrder
import Unified.Autonomous
import Unified.StrictExample
import Unified.Exceptions
import Unified.Joint
import Unified.HybridCost

/-! Statement checks for §§11–13. Here b=true means prediction,
b=false means entropy. Time is real. Families can be empty. -/
noncomputable section
namespace Unified.Paper
open Matrix Finset SymmetryOrderLaw MeasureTheory
open SymmetryOrder.Kraus (mixed)
open SymmetryOrder.Probe (Prob)
open Cuts Settings
open scoped ComplexOrder Matrix.Norms.Operator

variable {ι : Type} [Fintype ι] [DecidableEq ι] [Nonempty ι]
variable {Γ : Paths ι} {X Y : Snapshot ι}

theorem T12 (ι : Type) [Fintype ι] [DecidableEq ι] [Nonempty ι] (b : Bool) :
    (∀ Λ : Paths ι, implication b Λ) ↔ Fintype.card ι ≤ 2 := dimension_iff ι b

omit [Nonempty ι] [DecidableEq ι] in
theorem D4 (g : Grid) (f : ℝ → ℝ) (p q : ι → ℝ) :
    balanced g f p q ↔
      (∑ i ∈ range g.n, bend g f i * max (gap g p q i) 0) =
       ∑ i ∈ range g.n, bend g f i * max (-gap g p q i) 0 := Iff.rfl

theorem T13 {g : Grid} (m : common g X Y) :
    (predValue X - predValue Y = test g (gainAtom (weight ι)) (levelsOf X) (levelsOf Y)) ∧
    ((entValue X - entValue Y) * Real.log 2 = test g logAtom (levelsOf X) (levelsOf Y)) ∧
    ((∀ i ∈ range g.n, gap g (levelsOf X) (levelsOf Y) i = 0) ↔ sameSpectrum X Y) ∧
    (∀ b : Bool, balance b g X Y ↔ level b X = level b Y) :=
  ⟨(deltas m).1,(deltas m).2,all_cuts m,translate m⟩

theorem T14 (b : Bool) (Γ : Paths ι) (R : Snapshot ι → Snapshot ι → Prop)
    (r : Reflexive R) (s : Symmetric R) :
    (implication b Γ ↔ (witness (!b) Γ → witness b Γ)) ∧
    ((∀ Λ ⊆ Γ, implication b Λ) ↔ ∀ ρ ∈ Γ, witness (!b) {ρ} → witness b {ρ}) ∧
    ((∀ Λ : Paths ι, admissible Λ → (∀ X Y, onPath Λ X Y → R X Y) → implication b Λ) ↔
      ∀ X Y, R X Y → allowed b X Y) :=
  ⟨family_iff b Γ,every_subfamily b Γ,largest b R r s⟩

theorem D5 (Γ : Paths ι) : completeTests Γ ↔
    ∀ X Y : Snapshot ι, onPath Γ X Y →
      dominates X Y ∨ dominates Y X ∨
      ∃ R : Finset ℝ, R.card+1 = Fintype.card ι ∧ ∀ r ∈ R,
        ∃ h : r ∈ Set.Ioc (0:ℝ) 1, linked Γ (depolarize X r h) (depolarize Y r h) := Iff.rfl

theorem T15 (v : admissible Γ) (a : completeTests Γ ∨ adaptive Γ ∨ if_stationary Γ) :
    (Conserved Γ predictionRead ↔ familyIso Γ) ∧
    (Conserved Γ entropyRead ↔ familyIso Γ) := by
  rcases a with h|h|h
  · exact connected_tests h
  · exact connected_tests (adaptive_complete h)
  · exact stationary_iff v h

open Limits

omit [Nonempty ι] [DecidableEq ι] in
theorem D6 (Γ : Paths ι) : twoTimeMix Γ ↔
    ∀ s t, ∃ r : ℝ, ∃ hr : r ∈ Set.Ioo (0:ℝ) 1, ∀ P ∈ pairs Γ s t,
      ∀ Q ∈ pairs Γ s t, Limits.join hr (P,Q) ∈ closure (pairs Γ s t) := Iff.rfl

theorem T16 (v : admissible Γ)
    (a : localContraction Γ ∨ (nearWhite Γ ∧ (ifWhite Γ ∨ twoTimeMix Γ))) :
    (Conserved Γ predictionRead ↔ familyIso Γ) ∧
    (Conserved Γ entropyRead ↔ familyIso Γ) := by
  rcases a with h|⟨n,h|h⟩
  · exact closure_equivalence h
  · exact near_equivalence v n h
  · exact approximate v h n

theorem T17 (hd : 3 ≤ Fintype.card ι) (b : Bool) :
    ∃ ρ : ℝ → Mat ι,
      let A : Paths ι := {ρ}
      let B : Paths ι := insert (fun _ => mixed ι) A
      (regularFamily A ∧ Convex ℝ A ∧ ¬visits A ∧ ¬implication b A) ∧
      (regularFamily B ∧ visits B ∧ ¬Convex ℝ B ∧ ¬implication b B) :=
  separate_failures hd b

theorem T18 :
    (∀ s, State (Orbit.osc s)) ∧ (∀ s, HasDerivAt Orbit.osc (Orbit.generator (Orbit.osc s)) s) ∧
    Function.Periodic Orbit.osc (2*Real.pi) ∧
    (∀ s, predictionRead _ (Orbit.osc_state s) = 1/5) ∧
    entropyRead _ (Orbit.osc_state (Real.pi / 2)) < entropyRead _ (Orbit.osc_state 0) :=
  Orbit.exact_failure

theorem D7 (R : Finset ℝ) (Γ : Paths ι) (b : Bool) :
    Conserved (batch Γ R) (source b) ↔
      ∀ ρ ∈ Γ, ∀ r ∈ R, Conserved {fun t => blend (ρ t) r} (source b) := batch_iff b

theorem T19 {T : Finset Label} {k : Label}
    (size : T.card+1 ≤ Fintype.card ι) (inside : ∀ l ∈ T, Settings.valid l)
    (entropy : ∃ l ∈ T, l.1 = false) (hk : k ∈ T) :
    ∃ ρ : ℝ → Mat ι, regularPath ρ ∧ isDiagonal ρ ∧ ∀ l ∈ T, fixed ρ l ↔ l ≠ k :=
  selective_matrix size inside entropy hk

variable {R : Finset ℝ}

theorem T20 (ι : Type) [Fintype ι] [DecidableEq ι] [Nonempty ι]
    (b : Bool) (inside : ∀ r ∈ R, r ∈ Set.Ioc (0:ℝ) 1) :
    (∀ Λ : Paths ι, admissible Λ → Conserved (batch Λ R) (source b) →
      Conserved Λ (source (!b))) ↔ Fintype.card ι ≤ R.card+1 := fixed_cost ι b inside

theorem T21 (v : admissible Γ) (b : Bool) (μ : Measure ℝ) [NoAtoms μ] :
    (¬familyIso Γ → ∃ S : Finset ℝ, (S : Set ℝ) = passing Γ b ∧
      S.card+2 ≤ Fintype.card ι) ∧
    (∀ᵐ r ∂μ, r ∈ Set.Ioc (0:ℝ) 1 → ∀ c : Bool,
      (∀ ρ ∈ Γ, fixed ρ (c,r)) ↔ familyIso Γ) :=
  ⟨fun n => exceptional v n b,almost_every v μ⟩

open Sampling

omit [DecidableEq ι] in
theorem T22 {p q w : ι → ℝ} (hp : Prob p) (hq : Prob q) (hw : Prob w)
    {a b : ℝ} (ha : 0 < a) (hb : 0 < b) (ab : a+b = 1)
    (mix : poly w univ = a • poly p univ + b • poly q univ)
    {v : ℝ} (hv : v ∈ Set.Ioc (0:ℝ) 1)
    (u : alongEntropy w v = alongEntropy p v) (z : alongEntropy w v = alongEntropy q v) :
    poly p univ = poly q univ := Hybrid.strict_polynomial hp hq hw ha hb ab mix hv u z

theorem T23 {K : Type}
    {F : K → Snapshot ι} {v : ℝ} (m : Hybrid.Common F R v) :
    (∀ i j k : K, sameSpectrum (F i) (F j) ∨ sameSpectrum (F i) (F k) ∨
      sameSpectrum (F j) (F k)) ∧
    (∀ [TopologicalSpace K] [PreconnectedSpace K], Continuous F → ∀ i j, sameSpectrum (F i) (F j)) :=
  ⟨Hybrid.at_most_two m,fun [_] [_] => Hybrid.connected m⟩

theorem T24 (ι : Type) [Fintype ι] [DecidableEq ι] [Nonempty ι] :
    (∀ ρ : ℝ → Mat ι, (∀ s, State (ρ s)) → Continuous ρ →
      Conserved {ρ} predictionRead → Conserved {ρ} entropyRead → familyIso {ρ}) ↔
      Fintype.card ι ≤ 3 := Doublet.joint_threshold ι

theorem T25 (ι : Type) [Fintype ι] [DecidableEq ι] [Nonempty ι] (n : ℕ) :
    (∃ T : Finset Label, T.card ≤ n ∧ (∀ l ∈ T, Settings.valid l) ∧ detects ι T) ↔
      Fintype.card ι ≤ n+1 := optimal_list ι n

theorem T26 (b : Bool) (R : Snapshot ι → Snapshot ι → Prop) :
    Arcs.protects b R ↔ Arcs.components b R := Arcs.components_iff b

theorem T27 (ι : Type) [Fintype ι] [DecidableEq ι] [Nonempty ι]
    {B : Set Bool} (h : B.Nonempty) :
    (∃ R : Snapshot ι → Snapshot ι → Prop, Arcs.greatest B R) ↔ Fintype.card ι ≤ 2 :=
  Arcs.greatest_iff ι h

end Unified.Paper
