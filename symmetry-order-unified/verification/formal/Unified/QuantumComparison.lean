import Unified.ErrorComparison
import Unified.FieldStates

/-! From Schwarz inequalities to an information inequality. Equality forces
the reverse two-cost comparison, with no recovery map among the hypotheses. -/
noncomputable section
namespace Unified.Cosmos
open Set MeasureTheory
open scoped ENNReal

variable {A B : Type*} [Ring A] [StarRing A] [Algebra ℝ A]
  [Ring B] [StarRing B] [Algebra ℝ B]
  {ω η : Input A} {ρ σ : Input B} {S : Set A}

theorem quantum_convex [StarModule ℝ A] (ω η : Input A) (mix : Convex ℝ S) :
    Convex ℝ (upper (quantum ω η) S) := by
  rintro p ⟨x,hx,xm,xa⟩ q ⟨y,hy,ym,ya⟩ a b ha hb hab
  obtain ⟨hm,he⟩ := combine_errors ω η ha hb hab x y
  exact ⟨_,mix hx hy ha hb hab,
    hm.trans (add_le_add (mul_le_mul_of_nonneg_left xm ha) (mul_le_mul_of_nonneg_left ym hb)),
    he.trans (add_le_add (mul_le_mul_of_nonneg_left xa ha) (mul_le_mul_of_nonneg_left ya hb))⟩

structure Transport (ω η : Input A) (ρ σ : Input B) (L : A →ₗ[ℝ] B) : Prop where
  one : L 1 = 1
  starMap : ∀ x, L (star x) = star (L x)
  actual : ∀ x, ρ.read (L x) = ω.read x
  reference : ∀ x, σ.read (L x) = η.read x
  first : ∀ x, square ρ (L x) ≤ ρ.read (L (star x * x))
  second : ∀ x, square σ (L x) ≤ σ.read (L (star x * x))

theorem schwarz {L : A →ₗ[ℝ] B} (h : Transport ω η ρ σ L) :
    Emulates (quantum ω η) univ (quantum ρ σ) univ := by
  intro z _ ε he
  refine ⟨L z,trivial,?_,?_⟩
  · have hx := h.first (1-z)
    rw [h.actual,map_sub,h.one] at hx
    exact hx.trans (le_add_of_nonneg_right he.le)
  · have hx := h.second (star z)
    rw [h.reference,h.starMap] at hx
    exact hx.trans (le_add_of_nonneg_right he.le)

theorem exact_observables {L : A →ₗ[ℝ] B}
    (unit : L 1 = 1) (starMap : ∀ x, L (star x) = star (L x))
    (prod : ∀ x y, L (x*y) = L x * L y)
    (ac : ∀ x, ρ.read (L x) = ω.read x) (ref : ∀ x, σ.read (L x) = η.read x) :
    Transport ω η ρ σ L :=
  ⟨unit, starMap, ac, ref,
    fun x => by rw [square,prod,starMap], fun x => by rw [square,prod,starMap]⟩

theorem transport_equality [StarModule ℝ A] [StarModule ℝ B] {L : A →ₗ[ℝ] B}
    (h : Transport ω η ρ σ L)
    {ν : Measure ℝ} [Measure.IsOpenPosMeasure ν]
    (fin : total (quantum ω η) univ ν ≠ ∞) :
    total (quantum ω η) univ ν = total (quantum ρ σ) univ ν ↔
      Emulates (quantum ρ σ) univ (quantum ω η) univ :=
  recovery_iff (normalized ω η all_scalars) (normalized ρ σ all_scalars)
    (quantum_convex ω η (convex_univ : Convex ℝ (univ : Set A))) (schwarz h) fin

theorem complete_slice [StarModule ℝ A] [TopologicalSpace A] [ContinuousStar A]
    [ContinuousMul A] [ContinuousSub A] (ω η : Input A)
    (co : Continuous ω.read) (ce : Continuous η.read)
    (sc : Scalars S) (dense : Dense S) :
    EqOn (profile (quantum ω η) S) (profile (quantum ω η) univ) (Ioo 0 1) ∧
      ∀ ν, total (quantum ω η) S ν = total (quantum ω η) univ ν := by
  obtain ⟨mc,ac⟩ := cost_continuity ω η co ce
  exact two_way (normalized ω η sc) (normalized ω η all_scalars)
    (subset_simulation _ (subset_univ _)) (dense_recovery mc ac (fun x _ => dense x))

end Unified.Cosmos
