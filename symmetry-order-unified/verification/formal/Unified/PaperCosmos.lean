import Unified.ClockExamples
import Unified.FiniteBlindSpots
import Unified.PhysicalSector
import Unified.QuantumGravity
import Unified.VariationalEntropy

/-! Preparation histories and conservation on algebras of solutions.
The final theorem joins the background equations, polarization count and
regular infinite-dimensional quantum realization in a single assertion. -/
noncomputable section
namespace Unified.Paper

section
open Prehistory Set Matrix SymmetryOrderLaw
open scoped Matrix.Norms.Operator ComplexOrder

theorem D8 {I : Type} [Fintype I] [DecidableEq I] (F : Mat I →L[ℂ] Mat I) :
    (Access F ↔ ∃ K ⊆ states I, Submodule.span ℂ K = ⊤ ∧ K ⊆ closure (F '' K)) ∧
    (FullCore F ↔
      Submodule.span ℂ {x | ∀ n : ℕ, x ∈ closure ((F^n) '' states I)} = ⊤) :=
  ⟨Iff.rfl,Iff.rfl⟩

end

section
open Set Cosmos MeasureTheory
open scoped ENNReal

theorem D9 {X : Type*} (E : Errors X) (S : Set X) (t : ℝ) (ν : Measure ℝ) :
    profile E S t = 1 - sInf (risk E t '' S) / (t * (1-t)) ∧
    total E S ν = ∫⁻ u in Ioo (0:ℝ) 1, ENNReal.ofReal (profile E S u / u) ∂ν :=
  ⟨rfl,rfl⟩

theorem D10 {A : Type*} [Ring A] [StarRing A] [Algebra ℝ A] (ω η : Input A) (z : A) :
    (quantum ω η).miss z = ω.read (star (1-z) * (1-z)) ∧
    (quantum ω η).alarm z = η.read (z * star z) :=
  ⟨rfl,opposite ω η z⟩

end

section
open Prehistory
open Set MeasureTheory Matrix SymmetryOrderLaw
open SymmetryOrder.Kraus (mixed_spectrum)
open scoped Matrix.Norms.Operator ComplexOrder
variable {I : Type} [Fintype I] [DecidableEq I] {F : Mat I →L[ℂ] Mat I}
variable [Nonempty I]

theorem T71 (step : MapsTo F (states I) (states I))
    {t : ℝ} (ht : t ∈ Ioo (0:ℝ) 1) :
    (FullCore F ↔ Access F) ∧ (FullCore F ↔ states I ⊆ F '' states I) ∧
    (FullCore F ↔ Isospectral F) ∧ (FullCore F ↔ Purity F) ∧
    (FullCore F ↔ Law F (fun p => gain p t)) ∧ (FullCore F ↔ Law F bits) :=
  Prehistory.equivalences step ht

end

section
open Prehistory
open Set MeasureTheory Matrix SymmetryOrderLaw
open SymmetryOrder.Kraus (mixed_spectrum)
open scoped Matrix.Norms.Operator ComplexOrder
variable {I : Type} [Fintype I] [DecidableEq I] {F : Mat I →L[ℂ] Mat I}
variable [Nonempty I]

theorem T72 (step : MapsTo F (states I) (states I)) (h : Access F)
    {X : Mat I} (hx : State X) (ν : Measure ℝ) [IsFiniteMeasureOnCompacts ν] :
    F 1 = 1 ∧
      Cosmos.total (Cosmos.whiteErrors (show State (F X) from step hx)) univ ν =
      Cosmos.total (Cosmos.whiteErrors hx) univ ν :=
  Prehistory.finite_conservation step h hx ν

end

section
open Prehistory
open Set Matrix SymmetryOrderLaw
open SymmetryOrder.Kraus (Spectrum)
open scoped Matrix.Norms.Operator ComplexOrder

theorem T72_transpose : Isospectral flipStep ∧
    ¬ ∃ U : BitMat, Uᴴ*U=1 ∧ ∀ X, flipStep X = rot U X :=
  Prehistory.transpose_law

end

section
open Prehistory
open Set Matrix SymmetryOrderLaw
open SymmetryOrder.Kraus (Spectrum)
open scoped Matrix.Norms.Operator ComplexOrder

theorem T72_noise :
    let X := SymmetryOrder.Kraus.diag a0
    Spectrum X a0 ∧ Spectrum (noise X) a1 ∧ gain a0 (1/2) = 1/3 ∧ gain a1 (1/2) = 1/15 :=
  Prehistory.noise_response

end

section
open Prehistory
open Set Matrix SymmetryOrderLaw
open SymmetryOrder.Kraus (Spectrum)
open scoped Matrix.Norms.Operator ComplexOrder

theorem T72_panels :
    (∀ n : ℕ, ∃ b : Module.Basis (Fin (Fintype.card (Fin 2) ^ 2)) ℂ BitMat,
      ∀ i (m : ℕ), m ≤ n → b i ∈ (noise^m) '' states _) ∧ ¬ FullCore noise :=
  Prehistory.changing_panel

end

section
open Cosmos
open Set MeasureTheory
open scoped ENNReal
variable {X Y : Type*} {E : Errors X} {F : Errors Y} {S : Set X} {U : Set Y}
  {δ : ℝ}

theorem T73 (ok : Calibrated E S) (ou : Calibrated F U)
    (mix : Convex ℝ (upper F U)) (hd : 0 ≤ δ) :
    Within E S F U δ ↔ ∀ t ∈ Ioo (0:ℝ) 1, bayes F U t ≤ bayes E S t + δ :=
  Cosmos.sharp_comparison ok ou mix hd

end

section
open Cosmos
open Set MeasureTheory
open scoped ENNReal
variable {X Y : Type*} {E : Errors X} {F : Errors Y} {S : Set X} {U : Set Y}
  {δ : ℝ}

theorem T74 (ok : Calibrated E S) (ou : Calibrated F U)
    (mix : Convex ℝ (upper E S)) (sim : Emulates E S F U)
    {ν : Measure ℝ} [Measure.IsOpenPosMeasure ν] (fin : total E S ν ≠ ∞) :
    total E S ν = total F U ν ↔ Emulates F U E S :=
  Cosmos.recovery_iff ok ou mix sim fin

end

section
open Histories
open Set Filter MeasureTheory Cosmos
open scoped ENNReal

theorem T74_infinite :
    total triple merged volume = ∞ ∧ total triple univ volume = ∞ ∧
      ∀ t ∈ Ioo (0:ℝ) 1, profile triple merged t < profile triple univ t :=
  Histories.infinite_warning

end

section
open Cosmos
open Set MeasureTheory
open scoped ENNReal
variable {A B : Type*} [Ring A] [StarRing A] [Algebra ℝ A]
  [Ring B] [StarRing B] [Algebra ℝ B]
  {ω η : Input A} {ρ σ : Input B} {S : Set A}

theorem T75 [StarModule ℝ A] [StarModule ℝ B] {L : A →ₗ[ℝ] B}
    (h : Transport ω η ρ σ L)
    {ν : Measure ℝ} [Measure.IsOpenPosMeasure ν]
    (fin : total (quantum ω η) univ ν ≠ ∞) :
    total (quantum ω η) univ ν = total (quantum ρ σ) univ ν ↔
      Emulates (quantum ρ σ) univ (quantum ω η) univ :=
  Cosmos.transport_equality h fin

end

section
open Cosmos
open Matrix Finset SymmetryOrderLaw
open SymmetryOrder.Kraus (mixed)
open scoped ComplexOrder
variable {A : Type*} [Ring A] [StarRing A] [Algebra ℝ A]
variable {I : Type} [Fintype I] [DecidableEq I]

theorem T76 (τ : Input (Mat I)) (cyc : Tracial τ) (X : Mat I) :
    τ.read X = reading (mixed I) X :=
  Cosmos.unique_trace τ cyc X

end

section
open Cosmos
open Matrix Finset SymmetryOrderLaw
open SymmetryOrder.Kraus (mixed)
open scoped ComplexOrder
variable {A : Type*} [Ring A] [StarRing A] [Algebra ℝ A]

theorem T76_infinite (τ : Input A) {u v : A} (hu : star u * u = 1) (hv : star v * v = 1)
    (orth : star u * v = 0) : ¬ Tracial τ :=
  Cosmos.no_trace τ hu hv orth

end

section
open Cosmos
open Matrix MeasureTheory SymmetryOrderLaw
open scoped ENNReal ComplexOrder
variable {I G : Type} [Fintype I] [DecidableEq I] [Nonempty I]
  {A B : Mat I} {U : G → Mat I} {t : ℝ}
variable [Group G] [MeasurableSpace G] {μ : Measure G} [IsProbabilityMeasure μ]
variable [MeasurableMul G] [Measure.IsMulLeftInvariant μ]

theorem T77 (h : State A) (k : State B) (avg : WeakAverage A B U μ)
    (ν : Measure ℝ) [IsFiniteMeasureOnCompacts ν] :
    total (whiteErrors h) (fixed U) ν =
      ENNReal.ofReal (information h (invariantScores U) ν).1 ∧
    residual (whiteErrors h) (fixed U) Set.univ ν =
      ENNReal.ofReal (information h (invariantScores U) ν).2 :=
  Cosmos.matrix_components h k avg ν

end

section
open Cosmos
open Matrix MeasureTheory SymmetryOrderLaw
open scoped ENNReal ComplexOrder
variable {I G : Type} [Fintype I] [DecidableEq I] [Nonempty I]
  {A B : Mat I} {U : G → Mat I} {t : ℝ}
variable [Group G] [MeasurableSpace G] {μ : Measure G} [IsProbabilityMeasure μ]
variable [MeasurableMul G] [Measure.IsMulLeftInvariant μ]

theorem T77_total (h : State A) (k : State B) (avg : WeakAverage A B U μ)
    (ν : Measure ℝ) [IsFiniteMeasureOnCompacts ν] :
    total (whiteErrors h) Set.univ ν = ENNReal.ofReal (totalInfo h (invariantScores U) ν) :=
  Cosmos.old_total h k avg ν

end

section
open Cosmos
open Set MeasureTheory SymmetryOrderLaw
open scoped ENNReal ComplexOrder
variable {A B C : Type*} [Ring A] [StarRing A] [Algebra ℝ A]
  [Ring B] [StarRing B] [Algebra ℝ B] [Ring C] [StarRing C] [Algebra ℝ C]
  (ω η : Input B) (j : A →⋆ₐ[ℝ] B)
variable [StarModule ℝ B]

theorem T78 (k : C →⋆ₐ[ℝ] B)
    (rj : Emulates (quantum ω η) univ (quantum ω η) (Set.range j))
    (rk : Emulates (quantum ω η) univ (quantum ω η) (Set.range k)) :
    EqOn (profile (quantum (pull ω j) (pull η j)) univ)
      (profile (quantum (pull ω k) (pull η k)) univ) (Ioo 0 1) ∧
    ∀ ν, total (quantum (pull ω j) (pull η j)) univ ν =
      total (quantum (pull ω k) (pull η k)) univ ν :=
  Cosmos.covariant_conservation ω η j k rj rk

end

section
open Cosmos
open Set MeasureTheory SymmetryOrderLaw
open scoped ENNReal ComplexOrder
variable {A B C : Type*} [Ring A] [StarRing A] [Algebra ℝ A]
  [Ring B] [StarRing B] [Algebra ℝ B] [Ring C] [StarRing C] [Algebra ℝ C]
  (ω η : Input B) (j : A →⋆ₐ[ℝ] B)
variable [StarModule ℝ B]
variable {I : Type} [Fintype I] [DecidableEq I] [Nonempty I]
  {M N : Mat I}

theorem T78_finite (cyc : Tracial η) (h : State M) (k : State N)
    (a b : Mat I →⋆ₐ[ℝ] B)
    (ma : ∀ X, ω.read (a X) = reading M X) (nb : ∀ X, ω.read (b X) = reading N X)
    (ra : Emulates (quantum ω η) univ (quantum ω η) (Set.range a))
    (rb : Emulates (quantum ω η) univ (quantum ω η) (Set.range b)) :
    EqOn (gain h.1.isHermitian.eigenvalues) (gain k.1.isHermitian.eigenvalues) (Ioo 0 1) ∧
      ∀ ν : Measure ℝ, readPrior ν (gain h.1.isHermitian.eigenvalues) =
        readPrior ν (gain k.1.isHermitian.eigenvalues) :=
  Cosmos.finite_charts ω η cyc h k a b ma nb ra rb

end

section
open Divergence
open Set MeasureTheory Cosmos
open scoped ENNReal
variable {X : Type*} [MeasurableSpace X] {μ : Measure X} {t : ℝ}

theorem T79 (P : Pair μ) [SFinite μ] :
    kosaki (costs P) (rules X) = ∫⁻ x, divergenceTerm (P.p x) (P.q x) ∂μ :=
  Divergence.spectral_entropy P

end

section
open Cosmos
open Set MeasureTheory
open scoped ENNReal
variable {A : Type*} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]
  (ω η : Input A) {t : ℝ}

theorem T79_variational :
    entropyVariational ω η = kosaki (quantum ω η) univ :=
  Cosmos.variational_identity ω η

end

section
open Pencil
open Set Filter Topology MeasureTheory Cosmos
variable {μ ν : Measure Axis} {b d : ℝ → ℝ} {c : ℝ}
variable {A B : Type*} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]
  [Ring B] [StarRing B] [Algebra ℝ B] [StarModule ℝ B]
  (ω η : Input A) (ρ σ : Input B) (S : Submodule ℝ A) (T : Submodule ℝ B)

theorem T80 (unit : (1:A) ∈ S) :
    ∃! μ : Measure Axis, Represents μ (bayes (quantum ω η) S) :=
  Pencil.unique_spectrum ω η S unit

end

section
open Pencil
open Set Filter Topology MeasureTheory Cosmos Divergence
open scoped ENNReal
variable {A : Type*} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]
  (ω η : Input A) (S : Submodule ℝ A)
variable {μ : Measure Axis} {b : ℝ → ℝ}

theorem T80_integral (unit : (1:A) ∈ S)
    (h : Represents μ (bayes (quantum ω η) S)) :
    (∀ t ∈ Ioo (0:ℝ) 1, profile (quantum ω η) S t / t =
      ∫ s, densityKernel s (complement s) t ∂μ) ∧
    kosaki (quantum ω η) S = ∫⁻ s, divergenceTerm s (complement s) ∂μ :=
  Pencil.arbitrary_spectrum ω η S unit h

end

section
open Pencil
open Set Filter Topology MeasureTheory Cosmos
variable {μ ν : Measure Axis} {b d : ℝ → ℝ} {c : ℝ}
variable {A B : Type*} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]
  [Ring B] [StarRing B] [Algebra ℝ B] [StarModule ℝ B]
  (ω η : Input A) (ρ σ : Input B) (S : Submodule ℝ A) (T : Submodule ℝ B)

theorem T81 (sa : (1:A) ∈ S) (sb : (1:B) ∈ T)
    (hc : c ∈ Ioo (0:ℝ) 1) {l : Filter ℝ} [NeBot l] (hl : l ≤ 𝓝[≠] c)
    (eq : profile (quantum ω η) S =ᶠ[l] profile (quantum ρ σ) T) :
    EqOn (profile (quantum ω η) S) (profile (quantum ρ σ) T) (Ioo 0 1) :=
  Pencil.sparse_curve ω η ρ σ S T sa sb hc hl eq

end

section
open Pencil
open Set Filter Topology Cosmos MeasureTheory
open scoped ENNReal
variable {X Y : Type*} {E : Errors X} {S : Set X} {F : Errors Y} {T : Set Y}
  {π : Measure ℝ}
variable {A B : Type*} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]
  [Ring B] [StarRing B] [Algebra ℝ B] [StarModule ℝ B]
  (ω η : Input A) (ρ σ : Input B) (U : Submodule ℝ A) (V : Submodule ℝ B)

theorem T82 (sa : (1:A) ∈ U) (sb : (1:B) ∈ V)
    (sim : Emulates (quantum ω η) U (quantum ρ σ) V)
    {c : ℝ} (hc : c ∈ Ioo (0:ℝ) 1) [IsFiniteMeasure π] (ha : Accumulates π c) :
    meanGain (quantum ω η) U π = meanGain (quantum ρ σ) V π ↔
      Emulates (quantum ρ σ) V (quantum ω η) U :=
  Pencil.one_average ω η ρ σ U V sa sb sim hc ha

end

section
open PriorObstruction
open Set Cosmos

theorem T83 (K : Finset ℝ) :
    ∃ P : Table (Fin (K.card+2)), ∃ S : Submodule ℝ (Fin (K.card+2) → ℝ), 1 ∈ S ∧
      ∀ t ∈ Ioo (0:ℝ) 1,
        (profile (data P) S t = profile (data P) univ t ↔ t ∈ K) ∧
        (t ∉ K → profile (data P) S t < profile (data P) univ t) :=
  PriorObstruction.finite_blind_spots K

end

section
open Histories
open Set Function MeasureTheory Cosmos
open scoped ENNReal
variable {H Q D A R : Type*} (q : H → Q) (data : H → D)

theorem T84 (ok : CompleteData q data) (r : A → H → R) (S : Set A)
    (E : Errors A) :
    profile E (accessible r data S) = profile E (accessible r q S) ∧
    (∀ ν, total E (accessible r data S) ν = total E (accessible r q S) ν) ∧
      kosaki E (accessible r data S) = kosaki E (accessible r q S) :=
  Histories.development q data ok r S E

end

section
open Histories
open Set Function MeasureTheory Cosmos
open scoped ENNReal
variable {H Q D A R : Type*} (q : H → Q) (data : H → D)

theorem T84_detection {t : ℝ} (ht : t ∈ Ioo (0:ℝ) 1) :
    CompleteData q data ↔
      ∀ x y, profile (quantum (point x) (point y)) (boundedScores data) t =
        profile (quantum (point x) (point y)) (boundedScores q) t :=
  Histories.detects_gauge q data ht

end

section
open Cauchy
open Set MeasureTheory Cosmos
variable {M V W A : Type*} [TopologicalSpace M] [AddCommGroup V] [Module ℝ V]
  [AddCommGroup W] [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]
  (L : System M V W) (gen : (M → V) → A) (C : Set A)
  {b : Band M} (ω η : Input A)

theorem T85 [TopologicalSpace A] (cm : Continuous (quantum ω η).miss)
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
  Cauchy.quantum_matter gen C ω η cm ca stable loc zero cut green eq generates

end

section
open Einstein
open Cauchy Cosmos Set
variable {M V W A E : Type*} [TopologicalSpace M] [AddCommGroup V] [Module ℝ V]
  [AddCommGroup W] [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]
  [AddCommGroup E] [Module ℝ E] {d : Axis → E →ₗ[ℝ] E}

theorem T86 [TopologicalSpace A] (F : Realization M V W E d)
    (gen : (M → V) → A) (C : Set A) (ω η : Input A)
    (cm : Continuous (quantum ω η).miss) (ca : Continuous (quantum ω η).alarm)
    (comm : PartialCommutes d) {b : Band M}
    (cut : ∀ u ∈ regular F, ∀ v ∈ regular F, splice b.switch u v ∈ regular F)
    (waves : ∀ f ∈ regular F, HasCompactSupport f →
      WaveData F (1-b.switch) f ∧ WaveData F b.switch f)
    (eq : OnShell (linearGravity F comm) gen)
    (generates : Dense (↑(StarAlgebra.adjoin ℝ
      (C ∪ gen '' test (linearGravity F comm))) : Set A)) :
    (∀ w, einstein d (gauge d w) = 0) ∧
      CompletePair ω η (observables (linearGravity F comm) gen C b.region) :=
  Einstein.quantum_gravity F gen C ω η cm ca comm cut waves eq generates

end

section
open FLRW
open Set Slab
variable {I : Type*} {l h t : ℝ}
variable {a : ℝ → ℝ} (freqSq : I → ℝ) {V : I → ℝ → ℝ}

theorem T87 (ca : ContinuousOn a (Icc l h)) (ha : ∀ t ∈ Icc l h, 0 < a t)
    (cv : ∀ i, ContinuousOn (V i) (Icc l h)) (ht : t ∈ Icc l h) (x : Phase I) :
    ∃ z, Solution (reciprocal a) (stiffness a freqSq V) l h z ∧ z t = x ∧
      ∀ w, Solution (reciprocal a) (stiffness a freqSq V) l h w → w t = x → EqOn z w (Icc l h) :=
  FLRW.full_slab freqSq ca ha cv ht x

end

section
open FLRW
open Set MeasureTheory Slab Cosmos Pencil Cauchy
variable {I A : Type*} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]
  {l h t : ℝ} {a : ℝ → ℝ} {freqSq : I → ℝ} {V : I → ℝ → ℝ}
  {W : ℝ → Phase I → A}

theorem T88 (ca : ContinuousOn a (Icc l h))
    (ha : ∀ u ∈ Icc l h, 0 < a u) (cv : ∀ i, ContinuousOn (V i) (Icc l h))
    (rel : OnSolutions (reciprocal a) (stiffness a freqSq V) l h W)
    (C : Set A) (ω η : Input A) (ht : t ∈ Icc l h) :
    let E := quantum ω η
    let S := sector W C t
    let T := sector W C l
    profile E S = profile E T ∧ (∀ ν, total E S ν = total E T ν) ∧
      kosaki E S = kosaki E T ∧
      ∃! μ : Measure Pencil.Axis, Represents μ (bayes E S) ∧ Represents μ (bayes E T) :=
  FLRW.cosmic_conservation ca ha cv rel C ω η ht

end

section
open FLRW
open Set MeasureTheory Slab Cosmos Pencil Cauchy
variable {I A : Type*} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]
  {l h t : ℝ} {a : ℝ → ℝ} {freqSq : I → ℝ} {V : I → ℝ → ℝ}
  {W : ℝ → Phase I → A}

theorem T89 [TopologicalSpace A]
    (ca : ContinuousOn a (Icc l h)) (ha : ∀ u ∈ Icc l h, 0 < a u)
    (cv : ∀ i, ContinuousOn (V i) (Icc l h))
    (rel : OnSolutions (reciprocal a) (stiffness a freqSq V) l h W)
    (C : Set A) (ω η : Input A) (cm : Continuous (quantum ω η).miss)
    (ce : Continuous (quantum ω η).alarm)
    (gen : Dense (sector W C l : Set A)) (ht : t ∈ Icc l h) :
    CompletePair ω η (sector W C t) :=
  FLRW.cosmic_complete ca ha cv rel C ω η cm ce gen ht

end

section
universe u
open Coherent
open Slab UniformSpace Set Finsupp
open scoped ComplexInnerProductSpace
variable {V : Type*} [SeminormedAddCommGroup V] [InnerProductSpace ℂ V]

theorem T90 {I : Type u} (d : I → ℝ) (hd : ∀ i, 0 < d i) :
    ∃ (H : Type u) (_ : NormedAddCommGroup H) (_ : InnerProductSpace ℂ H),
      CompleteSpace H ∧ Nonempty (Family d H) :=
  Coherent.construct d hd

end

section
open Coherent
open Slab Filter Set
open scoped ComplexInnerProductSpace
variable {I H : Type*} {d : I → ℝ} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
  (G : Family d H)

theorem T91 (hd : ∀ i, 0 < d i) {b : ℝ} (hb : 1 < b) :
    ¬∃ U : H →ₗᵢ[ℂ] H, ∃ᶠ i in cofinite,
      G.W (kick d b i) (U (G.ket 0)) = U (G.W (kick d 1 i) (G.ket 0)) :=
  Coherent.no_intertwiner G hd hb

end

section
open Radiation
open Set

theorem T92 {κ t : ℝ} (hk : 0 < κ) (ht : t ∈ Icc 0 last) :
    HasDerivAt scale 1 t ∧ HasDerivAt (deriv scale) 0 t ∧
    0 < rho κ t ∧ pressure κ t = rho κ t/3 ∧
    3*(deriv scale t / scale t)^2 = κ*scale t^2*rho κ t ∧
    2*deriv (deriv scale) t/scale t - (deriv scale t/scale t)^2 =
      -κ*scale t^2*pressure κ t ∧
    HasDerivAt (rho κ) (-3*(deriv scale t / scale t)*(rho κ t+pressure κ t)) t :=
  Radiation.background hk ht

end

section
open Radiation
open Set Slab FLRW Real
variable {I : Type*} {e : I → ℝ}

theorem T92_response (F : Modes e) (i : I) {n : ℕ} (hn : 0 < n) (he : e i = (n:ℝ)^2) (m : ℝ) :
    push (F i) last (0,m) = (0,ratio*m) :=
  Radiation.squeeze F i hn he m

end

section
open Radiation
open Set Filter Slab Coherent FLRW Cosmos Pencil MeasureTheory
variable {I H : Type*} {e d : I → ℝ} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
variable (F : Modes e) (G : Family d H)

theorem T92_field [CompleteSpace H] (hd : ∀ i, 0 < d i) (band : Resonant e)
    (C : Set (H →L[ℂ] H)) (ω η : Input (H →L[ℂ] H)) :
    (¬∃ U : H ≃ₗᵢ[ℂ] H, ∀ v x, readout F G last x (U v) = U (readout F G 0 x v)) ∧
    ∀ t ∈ Icc 0 last,
      let E := quantum ω η
      let S := sector (readout F G) C t
      let T := sector (readout F G) C 0
      CCR (readout F G t) ∧ profile E S = profile E T ∧
      (∀ ν, total E S ν = total E T ν) ∧ kosaki E S = kosaki E T ∧
      ∃! μ : Measure Pencil.Axis, Represents μ (bayes E S) ∧ Represents μ (bayes E T) :=
  Radiation.expanding F G hd band C ω η

end

section
open Cosmos
open Set MeasureTheory
open scoped ENNReal
variable {A : Type*} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]
  (ω η : Input A) (S : Submodule ℝ A) {t : ℝ}

theorem T93 (one : (1:A) ∈ S) {y : A} (hy : y ∈ S) (diff : ω.read y ≠ η.read y) :
    let E := quantum ω (three_quarters ω η)
    (∀ t ∈ Ioo (0:ℝ) 1, 0 < profile E S t ∧ profile E S t ≤ t/(2*(1+t))) ∧
      0 < kosaki E S ∧ kosaki E S ≤ ENNReal.ofReal (Real.log 2/2) :=
  Cosmos.half_bit ω η S one hy diff

end

section
open Torus
open Set Slab Coherent Radiation

theorem T94 {κ : ℝ} (hk : 0 < κ) :
    (∀ t ∈ Icc 0 last,
      HasDerivAt scale 1 t ∧ HasDerivAt (deriv scale) 0 t ∧
      0 < rho κ t ∧ pressure κ t = rho κ t/3 ∧
      3*(deriv scale t / scale t)^2 = κ*scale t^2*rho κ t ∧
      2*deriv (deriv scale) t/scale t - (deriv scale t/scale t)^2 =
        -κ*scale t^2*pressure κ t ∧
      HasDerivAt (rho κ) (-3*(deriv scale t / scale t)*(rho κ t+pressure κ t)) t) ∧
    (∀ i : ModeIndex, Module.finrank ℝ (LinearMap.ker (Polarization.constraints
      (i.1.val.1 : ℝ) (i.1.val.2.1 : ℝ) (i.1.val.2.2 : ℝ))) = 2) ∧
    ∃ (H : Type) (_ : NormedAddCommGroup H) (_ : InnerProductSpace ℂ H) (_ : CompleteSpace H)
      (F : Modes freq) (G : Family width H), Demonstrates F G ∧
        ¬FiniteDimensional ℂ H ∧
        ∀ (t : ℝ) (x : Phase ModeIndex) (v : H), Continuous fun r : ℝ => readout F G t (r • x) v :=
  ⟨fun _ ht => Radiation.background hk ht, Torus.two_polarizations, Torus.regular_infinite⟩

end

section
open Torus
open Set Slab Coherent Radiation

theorem T94_tensor (i : ModeIndex) :
    Module.finrank ℝ (LinearMap.ker (Polarization.constraints
      (i.1.val.1 : ℝ) (i.1.val.2.1 : ℝ) (i.1.val.2.2 : ℝ))) = 2 :=
  Torus.two_polarizations i

end

end Unified.Paper
