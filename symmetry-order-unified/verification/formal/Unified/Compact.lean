import Unified.Haar
import Mathlib.Analysis.Convex.Integral
import Mathlib.MeasureTheory.Measure.Haar.Basic
import Mathlib.MeasureTheory.Integral.Bochner.ContinuousLinearMap

/-! The normalized compact-group twirl is a concrete Bochner integral.
Construct the measure, prove statehood and derive all weak identities. -/
noncomputable section
namespace Unified
open Matrix MeasureTheory SymmetryOrderLaw
open scoped ComplexOrder Matrix.Norms.Operator

variable {ι : Type} [Fintype ι] [DecidableEq ι]

omit [DecidableEq ι] in
theorem states_convex : Convex ℝ {X : Mat ι | State X} := by
  intro X hx Y hy a b ha hb hab
  change State X at hx
  change State Y at hy
  refine ⟨(hx.1.smul ha).add (hy.1.smul hb), ?_⟩
  simp only [trace_add, trace_smul, Complex.add_re, Complex.smul_re,
    smul_eq_mul, hx.2, hy.2, mul_one, hab]

def traceTest (Y : Mat ι) : Mat ι →L[ℝ] ℂ :=
  LinearMap.toContinuousLinearMap
    { toFun := fun X => (Y*X).trace
      map_add' := by intros; rw [mul_add, trace_add]
      map_smul' := by intros; rw [mul_smul_comm, trace_smul]; rfl }

variable (G : Type) [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [CompactSpace G] [MeasurableSpace G] [BorelSpace G]

def whole : TopologicalSpace.PositiveCompacts G :=
  ⟨⟨Set.univ, isCompact_univ⟩, by simp⟩

abbrev normalizedHaar := Measure.haarMeasure (whole G)

instance normalizedProbability : IsProbabilityMeasure (normalizedHaar G) :=
  ⟨Measure.haarMeasure_self (K₀ := whole G)⟩

variable {G} {U : G → Mat ι} {A : Mat ι} [T2Space G]

def compactTwirl (U : G → Mat ι) (A : Mat ι) : Mat ι :=
  ∫ g, rot (U g) A ∂normalizedHaar G

set_option maxHeartbeats 1500000 in
theorem compact_average (hu : ∀ g, (U g)ᴴ * U g = 1)
    (hm : ∀ g h, U (g*h) = U g * U h) (hc : Continuous U) (ha : State A) :
    State (compactTwirl U A) ∧ WeakAverage A (compactTwirl U A) U (normalizedHaar G) := by
  have hcont : Continuous (fun g => rot (U g) A) :=
    (hc.mul continuous_const).mul hc.matrix_conjTranspose
  have hi : Integrable (fun g => rot (U g) A) (normalizedHaar G) := by
    rw [← integrableOn_univ]
    exact ContinuousOn.integrableOn_compact isCompact_univ hcont.continuousOn
  refine ⟨?_, hu, hm, fun Y => (traceTest Y).integrable_comp hi,
    fun Y => ((traceTest Y).integral_comp_comm hi).symm⟩
  apply states_convex.integral_mem state_closed _ hi
  apply Filter.Eventually.of_forall
  intro g
  refine ⟨ha.1.mul_mul_conjTranspose_same (U g), ?_⟩
  rw [rot, SymmetryOrder.Kraus.trace_rotate (U g) (hu g), ha.2]

variable [Nonempty ι]

theorem compact_conservation {Γ : Set (ℝ → Mat ι)} {K : Set (Mat ι)} {ρ : ℝ → Mat ι}
    (h : HistoryData Γ K) (mem : ρ ∈ Γ)
    (rich : ∃ A ∈ K, A.PosDef) (low : MinimumApprox K)
    (hu : ∀ g, (U g)ᴴ * U g = 1)
    (hm : ∀ g h, U (g*h) = U g * U h) (hc : Continuous U) :
    let a := fun t => (h.valid _ (h.inside ρ mem t)).1.isHermitian
    let b := fun t => (compact_average hu hm hc (h.valid _ (h.inside ρ mem t))).1.1.isHermitian
    SpectrallyConstant ρ a ∧ ∀ u v : ℝ,
      (∀ t : ℝ, gain (a u).eigenvalues t = gain (a v).eigenvalues t) ∧
      symmetricInfo (b u) + orderedInfo (a u) (b u) =
      symmetricInfo (b v) + orderedInfo (a v) (b v) := by
  have av (t : ℝ) := compact_average hu hm hc (h.valid _ (h.inside ρ mem t))
  exact haar_conservation h mem rich low (fun t => (av t).1) (fun t => (av t).2)

end Unified
