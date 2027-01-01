import Unified.Calibration
import Unified.MatrixSplit

/-! A single-step, actual-preparation condition and a finite-dimensional
equivalence theorem. The preparation set need not be closed under mixing.
Every density matrix must be a legal input to the forward law. -/
noncomputable section
namespace Unified.Prehistory
open Set MeasureTheory Matrix SymmetryOrderLaw
open SymmetryOrder.Kraus (mixed_spectrum)
open scoped Matrix.Norms.Operator ComplexOrder

variable {I : Type} [Fintype I] [DecidableEq I] {F : Mat I →L[ℂ] Mat I}

def Access (F : Mat I →L[ℂ] Mat I) : Prop :=
  ∃ K ⊆ states I, Submodule.span ℂ K = ⊤ ∧ K ⊆ closure (F '' K)

theorem access_core (h : Access F) : FullCore F := by
  obtain ⟨K,legal,span,pre⟩ := h
  have closed : closure K ⊆ states I := closure_minimal legal state_closed
  have compact : IsCompact (closure K) := state_compact.of_isClosed_subset isClosed_closure closed
  have onto : closure K ⊆ F '' closure K := by
    have cl := (compact.image F.continuous).isClosed
    exact closure_minimal (pre.trans (closure_minimal (image_mono subset_closure) cl)) cl
  rw [FullCore,eq_top_iff,← span]
  refine Submodule.span_mono fun x hx n => ?_
  have deep := onto_deep (p := fun _ : Unit => x) (fun _ => subset_closure hx) onto
  exact closure_mono (image_mono closed) (deep () n)

theorem access_iff (step : MapsTo F (states I) (states I)) :
    Access F ↔ states I ⊆ F '' states I := by
  constructor
  · intro h
    obtain ⟨C,hc,_,r,_⟩ := core_inverse step (access_core h)
    exact fun x hx => ⟨C x,hc hx,r x⟩
  · exact fun h => ⟨_,Set.Subset.rfl,state_span I,h.trans subset_closure⟩

variable [Nonempty I]

theorem core_spectrum (step : MapsTo F (states I) (states I)) :
    FullCore F ↔ Isospectral F := by
  constructor
  · intro h
    obtain ⟨_,ret,left,right,_⟩ := core_inverse step h
    exact reverse_spectrum step ret left right
  · exact fun iso => onto_core (purity_onto step (spectral_purity step iso))

theorem from_preparations (step : MapsTo F (states I) (states I)) (h : Access F) :
    Isospectral F :=
  (core_spectrum step).mp (access_core h)

theorem fixes_white (step : MapsTo F (states I) (states I)) (h : Isospectral F) :
    F 1 = 1 := by
  obtain ⟨q,hq⟩ := uniform_output step
  obtain ⟨σ,e⟩ := h mixed_spectrum hq
  exact unital_of_uniform (e ▸ hq.permute σ)

theorem equivalences (step : MapsTo F (states I) (states I))
    {t : ℝ} (ht : t ∈ Ioo (0:ℝ) 1) :
    (FullCore F ↔ Access F) ∧ (FullCore F ↔ states I ⊆ F '' states I) ∧
    (FullCore F ↔ Isospectral F) ∧ (FullCore F ↔ Purity F) ∧
    (FullCore F ↔ Law F (fun p => gain p t)) ∧ (FullCore F ↔ Law F bits) := by
  have iso := core_spectrum step
  have sur : FullCore F ↔ states I ⊆ F '' states I :=
    ⟨fun h => purity_onto step (spectral_purity step (iso.mp h)),onto_core⟩
  refine ⟨sur.trans (access_iff step).symm,sur,iso,
    ⟨fun h => spectral_purity step (iso.mp h),fun h => sur.mpr (purity_onto step h)⟩,
    ⟨?_,fun h => iso.mpr (prior_spectrum step ht h)⟩,⟨?_,fun h => iso.mpr (entropy_spectrum step h)⟩⟩
  · intro h X p q hp hq
    obtain ⟨σ,rfl⟩ := iso.mp h hp hq
    exact (perm_gain q σ t).symm
  · intro h X p q hp hq
    obtain ⟨σ,rfl⟩ := iso.mp h hp hq
    exact (perm_bits q σ).symm

omit [Nonempty I] in
theorem prior_law (iso : Isospectral F) (ν : Measure ℝ) :
    Law F (fun p => readPrior ν (gain p)) := by
  intro X p q hp hq
  obtain ⟨σ,rfl⟩ := iso hp hq
  exact congrArg (readPrior ν) (funext fun t => (perm_gain q σ t).symm)

theorem finite_conservation (step : MapsTo F (states I) (states I)) (h : Access F)
    {X : Mat I} (hx : State X) (ν : Measure ℝ) [IsFiniteMeasureOnCompacts ν] :
    F 1 = 1 ∧
      Cosmos.total (Cosmos.whiteErrors (show State (F X) from step hx)) univ ν =
      Cosmos.total (Cosmos.whiteErrors hx) univ ν := by
  have iso := from_preparations step h
  refine ⟨fixes_white step iso,?_⟩
  rw [Cosmos.matrix_integral,Cosmos.matrix_integral]
  exact congrArg ENNReal.ofReal (prior_law iso ν (spectral_witness hx) (spectral_witness (step hx)))

end Unified.Prehistory
