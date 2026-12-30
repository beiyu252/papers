import Unified.Residual
import Mathlib.MeasureTheory.Group.Integral

/-! Normalized Haar averaging in its weak (trace-pairing) formulation.
No finite support is required. Left invariance is used to derive, rather
than postulate, commutation of the averaged state with each unitary. -/
noncomputable section
namespace Unified
open Matrix SymmetryOrderLaw MeasureTheory
open scoped ComplexOrder
variable {ι G : Type} [Fintype ι] [DecidableEq ι] [Group G] [MeasurableSpace G]
variable {A B : Mat ι} {U : G → Mat ι} {μ : Measure G}

/-- Weak integration against every matrix separates points by trace duality.
For a compact group use its normalized Haar probability measure. -/
structure WeakAverage (A B : Mat ι) (U : G → Mat ι) (μ : Measure G) : Prop where
  unitary : ∀ g, (U g)ᴴ * U g = 1
  rep : ∀ g h, U (g*h) = U g * U h
  integrable : ∀ Y : Mat ι, Integrable (fun g => (Y * rot (U g) A).trace) μ
  test : ∀ Y : Mat ι, (Y*B).trace = ∫ g, (Y * rot (U g) A).trace ∂μ

omit [DecidableEq ι] in
theorem trace_rotation (V Y X : Mat ι) :
    (Y * rot V X).trace = (Vᴴ * Y * V * X).trace := by
  rw [rot, ← mul_assoc, ← mul_assoc, trace_mul_cycle, ← mul_assoc]

theorem WeakAverage.invariant [MeasurableMul G] [Measure.IsMulLeftInvariant μ]
    (h : WeakAverage A B U μ) (g : G) : Commute B (U g) := by
  have e : rot (U g) B = B := by
    apply Matrix.ext_iff_trace_mul_left.mpr
    intro Y
    have k (x : G) : ((U g)ᴴ * Y * U g * rot (U x) A).trace =
        (Y * rot (U (g*x)) A).trace := by
      rw [← trace_rotation, h.rep]
      simp only [rot, conjTranspose_mul, Matrix.mul_assoc]
    rw [trace_rotation, h.test, h.test Y]
    simp_rw [k]
    exact integral_mul_left_eq_self (μ := μ) (fun x => (Y * rot (U x) A).trace) g
  have he := congrArg (fun X => X * U g) e
  change U g * B * (U g)ᴴ * U g = B * U g at he
  rw [Matrix.mul_assoc, h.unitary, Matrix.mul_one] at he
  exact he.symm

variable [IsProbabilityMeasure μ]

theorem WeakAverage.pair (h : WeakAverage A B U μ)
    {Y : Mat ι} (hy : ∀ i, Commute Y (U i)) : (Y*B).trace = (Y*A).trace := by
  have e (g : G) : (Y * rot (U g) A).trace = (Y*A).trace := by
    rw [trace_rotation, Matrix.mul_assoc (U g)ᴴ Y, (hy g).eq,
      ← Matrix.mul_assoc, h.unitary, one_mul]
  rw [h.test]
  simp [e, Measure.real]

theorem WeakAverage.same_value (h : WeakAverage A B U μ)
    {Y : Mat ι} (hy : ∀ i, Commute Y (U i)) (t : ℝ) : value A t Y = value B t Y := by
  have r (Z : Mat ι) (hz : ∀ i, Commute Z (U i)) : reading A Z = reading B Z := by
    rw [reading,reading,trace_mul_comm A Z,trace_mul_comm B Z,h.pair hz]
  unfold value
  rw [r Y hy, r (Y*Y) (fun i => (hy i).mul_left (hy i))]

variable [MeasurableMul G] [Measure.IsMulLeftInvariant μ]

theorem WeakAverage.matching (h : WeakAverage A B U μ) : MomentMatch A B := by
  intro n
  rw [reading, reading, h.pair (Y := B^n) (fun i => (h.invariant i).pow_left n)]

variable [Nonempty ι]
theorem haar_optimum (h : WeakAverage A B U μ)
    (ha : State A) (hb : State B) {t : ℝ} (ht : t ∈ Set.Ioo (0:ℝ) 1) :
    IsGreatest {z : ℝ | ∃ Y : Mat ι, Y.IsHermitian ∧
      (∀ i, Commute Y (U i)) ∧ value A t Y = z}
      (gain hb.1.isHermitian.eigenvalues t) ∧
    0 ≤ gain ha.1.isHermitian.eigenvalues t - gain hb.1.isHermitian.eigenvalues t := by
  obtain ⟨Y,hy,hc,he⟩ := value_witness hb ht
  have hu (i : G) := hc (U i) (h.invariant i)
  have ev := (h.same_value hu t).trans he
  refine ⟨⟨⟨Y,hy,hu,ev⟩,?_⟩, sub_nonneg.mpr (ev ▸ value_bound ha ht hy)⟩
  rintro _ ⟨Z,hz,hc',rfl⟩
  rw [h.same_value hc']
  exact value_bound hb ht hz

theorem haar_minimax (h : WeakAverage A B U μ) (ha : State A) (hb : State B)
    (ht : t ∈ Set.Ioo (0:ℝ) 1) :
    IsLeast (residuals A U t)
      (gain ha.1.isHermitian.eigenvalues t - gain hb.1.isHermitian.eigenvalues t) := by
  have r := (haar_optimum h ha hb ht).1
  obtain ⟨C,hc,hu,he⟩ := r.1
  refine ⟨⟨C,hc,hu,he ▸ best_increment ha ht hc⟩,?_⟩
  rintro z ⟨D,hd,hv,hz⟩
  rw [hz.unique (best_increment ha ht hd)]
  exact sub_le_sub_left (r.2 ⟨D,hd,hv,rfl⟩) _

theorem haar_components (h : WeakAverage A B U μ) (ha : State A) (hb : State B) :
    let a := ha.1.isHermitian
    let b := hb.1.isHermitian
    ((∫ t in (0:ℝ)..1, gain b.eigenvalues t / t) / Real.log 2 = symmetricInfo b) ∧
    ((∫ t in (0:ℝ)..1, (gain a.eigenvalues t - gain b.eigenvalues t) / t) /
      Real.log 2 = orderedInfo a b) := by
  have hq := (spectral_witness hb).1
  refine ⟨prior_integral hq.1 hq.2, ?_⟩
  have e := (components ha hb h.matching).2
  have hd : (∫ t in (0:ℝ)..1, density ha.1.isHermitian.eigenvalues t -
      density hb.1.isHermitian.eigenvalues t) =
      ∫ t in (0:ℝ)..1, (gain ha.1.isHermitian.eigenvalues t -
        gain hb.1.isHermitian.eigenvalues t) / t := by
    apply integral_open
    intro t ht
    rw [density_eq _ ht, density_eq _ ht, sub_div]
  rw [hd] at e
  exact e

theorem haar_nonnegative (h : WeakAverage A B U μ) (ha : State A) (hb : State B) :
    0 ≤ symmetricInfo hb.1.isHermitian ∧ 0 ≤ orderedInfo ha.1.isHermitian hb.1.isHermitian := by
  obtain ⟨hs,ho⟩ := haar_components h ha hb
  rw [← hs, ← ho]
  exact ⟨integral_nonnegative (fun _ ht => div_nonneg (gain_nonneg hb ht) ht.1.le),
    integral_nonnegative (fun _ ht => div_nonneg (haar_optimum h ha hb ht).2 ht.1.le)⟩

/-- Complete histories and normalized Haar averaging, without assuming
the trace moment identities or isospectrality. -/
theorem haar_conservation {Γ : Set (ℝ → Mat ι)} {K : Set (Mat ι)} {ρ σ : ℝ → Mat ι}
    (h : HistoryData Γ K) (mem : ρ ∈ Γ)
    (rich : ∃ A ∈ K, A.PosDef) (low : MinimumApprox K)
    (hs : ∀ t, State (σ t)) (avg : ∀ t, WeakAverage (ρ t) (σ t) U μ) :
    let a := fun t => (h.valid _ (h.inside ρ mem t)).1.isHermitian
    let b := fun t => (hs t).1.isHermitian
    SpectrallyConstant ρ a ∧ ∀ u v : ℝ,
      (∀ t : ℝ, gain (a u).eigenvalues t = gain (a v).eigenvalues t) ∧
      symmetricInfo (b u) + orderedInfo (a u) (b u) =
      symmetricInfo (b v) + orderedInfo (a v) (b v) := by
  have r := unified_law h mem rich low (fun t => (hs t).1.isHermitian)
    (fun t => (avg t).matching)
  exact ⟨r.1, fun u v => ⟨(r.2 u v).2.1, (r.2 u v).2.2.2⟩⟩

end Unified
