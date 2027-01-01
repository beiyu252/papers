import Unified.PowerRegularity

/-! A spectral condition at one time. Only traces of orders 2,...,d
enter the field hypothesis. The first moment is fixed at the samples. -/
noncomputable section
namespace Unified.SpectralTest

open Set Filter Topology SymmetryOrderLaw Contact Germs
open scoped Matrix.Norms.Operator

variable {I : Type} [Fintype I] {a c : ℝ} {J : Set ℝ}
  {p : ℝ → I → ℝ} {f : I → ℝ → ℝ}

open IntermediateField

variable {B : IntermediateField ℂ (G a)}

def AlgebraicAtPoint (p : ℝ → I → ℝ) (a : ℝ) (B : IntermediateField ℂ (G a)) : Prop :=
    ∀ k : ℕ, 2 ≤ k → k ≤ Fintype.card I →
      ∃ h : AnalyticAt ℝ (moment p k) a, IsAlgebraic B (realGerm h)

theorem constant_value {g : ℝ → ℝ} (h : AnalyticAt ℝ g a)
    (e : ∀ᶠ t in 𝓝 a, g t = c) (B : IntermediateField ℂ (G a)) :
    IsAlgebraic B (realGerm h) := by
  have eq : realGerm h = algebraMap ℂ (G a) c := by
    apply (rep_iff (Germs.value h) (const_rep a c)).mpr
    exact (e.filter_mono nhdsWithin_le_nhds).mono fun _ ht => congrArg Complex.ofReal ht
  rw [eq]
  exact isAlgebraic_algebraMap (⟨_,B.algebraMap_mem c⟩ : B)

theorem from_constant (a : ℝ) {B : IntermediateField ℂ (G a)} (e : ∀ k : ℕ, ∀ᶠ t in 𝓝 a, moment p k t = moment p k a) :
    AlgebraicAtPoint p a B := by
  intro k _ _
  have g : moment p k =ᶠ[𝓝 a] (fun _ => moment p k a) := e k
  have h : AnalyticAt ℝ (moment p k) a := (analyticAt_const (v := moment p k a)).congr g.symm
  exact ⟨h,constant_value h (e k) _⟩

theorem slots_sum (hf : ∀ i, AnalyticAt ℝ (f i) a)
    (e : ∀ᶠ t in 𝓝 a, ∀ k : ℕ, ∑ i, f i t ^ k = moment p k t) (k : ℕ)
    (h : AnalyticAt ℝ (moment p k) a) :
    ∑ i, realGerm (hf i) ^ k = realGerm h := by
  apply (rep_iff (sum_rep Finset.univ _ _ (fun i => pow_rep (Germs.value (hf i)) k))
    (Germs.value h)).mpr
  filter_upwards [e.filter_mono nhdsWithin_le_nhds] with t ht
  simpa only [Complex.ofReal_sum,Complex.ofReal_pow] using congrArg Complex.ofReal (ht k)

theorem algebraic_list (hf : ∀ i, AnalyticAt ℝ (f i) a)
    (e : ∀ᶠ t in 𝓝 a, ∀ k : ℕ, ∑ i, f i t ^ k = moment p k t)
    (m : AnalyticAt ℝ (moment p 1) a)
    (tr : ∃ᶠ t in 𝓝[≠] a, moment p 1 t = 1) (alg : AlgebraicAtPoint p a B) :
      ∀ i, IsAlgebraic B (realGerm (hf i)) := by
  letI : CharZero (G a) := by
    constructor
    intro m n e
    apply Nat.cast_injective (R := ℂ)
    apply (algebraMap ℂ (G a)).injective
    simpa only [map_natCast] using e
  refine fun i => newton_root (x := fun j => realGerm (hf j)) ?_ i
  intro k pos le
  by_cases k1 : k = 1
  · rw [k1,slots_sum hf e 1 m]
    exact constant_value m ((m.frequently_eq_iff_eventually_eq analyticAt_const).mp tr) _
  obtain ⟨u,hu⟩ := alg k (by omega) le
  rwa [slots_sum hf e k u]

end Unified.SpectralTest
