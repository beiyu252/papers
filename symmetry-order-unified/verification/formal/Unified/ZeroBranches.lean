import Unified.LocalBranches
import Unified.GermRigidity

/-!
Zero levels keep their original slots. In the auxiliary positive list
only, a fixed zero is replaced by 1, since both entropy contributions are
zero. The list with replacements is not asserted to be a state.
-/
noncomputable section
namespace Unified.SpectralChart

open Filter Topology Finset Germs IntermediateField

def positivePart (a : ℝ) (f : ℝ → ℝ) : ℝ → ℝ :=
  if f a = 0 then fun _ => 1 else f

variable {a : ℝ} {I : Type} [Fintype I] {f : I → ℝ → ℝ}

theorem keep_positive {g : ℝ → ℝ} (h : AnalyticAt ℝ g a) :
    AnalyticAt ℝ (positivePart a g) a := by
  unfold positivePart
  split
  · exact analyticAt_const
  · exact h

theorem keep_algebraic {g : ℝ → ℝ} (h : AnalyticAt ℝ g a)
    (B : IntermediateField ℂ (G a)) (ha : IsAlgebraic B (realGerm h)) :
    IsAlgebraic B (realGerm (keep_positive h)) := by
  by_cases z : g a = 0
  · have e : realGerm (keep_positive h) = 1 := by
      apply (rep_iff (Germs.value _) (one_rep _)).mpr
      exact Eventually.of_forall (fun _ => by simp [positivePart,z])
    rw [e]
    exact isAlgebraic_one
  · have e : realGerm (keep_positive h) = realGerm h := by
      apply (rep_iff (Germs.value _) (Germs.value _)).mpr
      exact Eventually.of_forall (fun _ => by simp [positivePart,z])
    rwa [e]

def PositiveCriterion (I : Type) [Fintype I] (B : IntermediateField ℂ (G a)) : Prop :=
  ∀ (g : I → ℝ → ℝ) (hg : ∀ i, AnalyticAt ℝ (g i) a), (∀ i, 0 < g i a) →
    (∀ i, IsAlgebraic B (realGerm (hg i))) →
    ∀ c : ℝ, (∃ᶠ t in 𝓝[≠] a, ∑ i, g i t * Real.log (g i t) = c) →
      ∀ᶠ t in 𝓝 a, ∀ i, g i t = g i a

theorem via_positive
    (hf : ∀ i, AnalyticAt ℝ (f i) a) (hp : ∀ i, 0 ≤ f i a)
    (B : IntermediateField ℂ (G a)) (criterion : PositiveCriterion I B)
    (alg : ∀ i, IsAlgebraic B (realGerm (hf i)))
    {c : ℝ} (he : ∃ᶠ t in 𝓝[≠] a, (∀ i, f i a = 0 → f i t = 0) ∧
      ∑ i, f i t * Real.log (f i t) = c) :
    ∀ᶠ t in 𝓝 a, ∀ i, f i t = f i a := by
  have hz (i : I) (h : f i a = 0) : ∀ᶠ t in 𝓝 a, f i t = 0 :=
    ((hf i).frequently_eq_iff_eventually_eq analyticAt_const).mp
      (he.mono fun _ ht => ht.1 i h)
  let g (i) := positivePart a (f i)
  have gp (i) : 0 < g i a := by
    unfold g positivePart
    split
    · exact zero_lt_one
    · next h => exact (hp i).lt_of_ne (Ne.symm h)
  have ge : ∃ᶠ t in 𝓝[≠] a, ∑ i, g i t * Real.log (g i t) = c := by
    apply he.mono
    rintro t ⟨ht,ec⟩
    rw [← ec]
    apply sum_congr rfl
    intro i _
    by_cases z : f i a = 0
    · simp [g,positivePart,z,ht i z]
    · simp [g,positivePart,z]
  have localG := criterion g (fun i => keep_positive (hf i)) gp
    (fun i => keep_algebraic (hf i) _ (alg i)) c ge
  apply eventually_all.mpr
  intro i
  by_cases z : f i a = 0
  · rw [z]
    exact hz i z
  · filter_upwards [localG] with t ht
    simpa only [g,positivePart,if_neg z] using ht i

theorem nonnegative_rigidity
    (hf : ∀ i, AnalyticAt ℝ (f i) a) (hp : ∀ i, 0 ≤ f i a)
    (s : Finset (G a)) (ms : ∀ z ∈ s, Directions.Mode ℂ (time a) z)
    (alg : ∀ i, IsAlgebraic (adjoin ℂ (s : Set (G a))) (realGerm (hf i)))
    {c : ℝ} (he : ∃ᶠ t in 𝓝[≠] a, (∀ i, f i a = 0 → f i t = 0) ∧
      ∑ i, f i t * Real.log (f i t) = c) :
    ∀ᶠ t in 𝓝 a, ∀ i, f i t = f i a :=
  via_positive hf hp _ (fun _ hg p h _ e => rigidity hg p s ms h e) alg he

end Unified.SpectralChart
