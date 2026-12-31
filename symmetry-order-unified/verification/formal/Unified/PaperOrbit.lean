import Unified.PaperExtension
import Unified.EntropyOrbit
import Unified.LoopOrbit
import Unified.UniquePathLift

/-!
Statements for complete orbits. T28 uses continuation on the original
circle with finite covers at the punctures. The short loop argument
and the differential argument have separate entry points.
-/
noncomputable section
namespace Unified.Paper

open SymmetryOrderLaw Monodromy BranchModel LogPeriods Filter Topology
open scoped Matrix.Norms.Operator

variable {I : Type} [Fintype I]

section Orbit
variable [DecidableEq I] {M : Mat I →ₗ[ℝ] Mat I} {A : ℝ → Mat I}

theorem T28 [Nonempty I] (hv : ∀ t, State (A t)) (ode : Follows M A) :
    let E := ∀ u v, entropyRead _ (hv u) = entropyRead _ (hv v)
    let S := SpectrallyConstant A (fun t => (hv t).1.1)
    (E ↔ S) ∧ (S ↔ DriftFree A (fun t => (hv t).1.1)) ∧
      (E → ∀ u v, predictionRead _ (hv u) = predictionRead _ (hv v)) := by
  have fwd := Phases.monodromy_rigidity hv ode
  have back (h : SpectrallyConstant A (fun t => (hv t).1.1)) (u v) :=
    same_values (X := ⟨_,hv u⟩) (Y := ⟨_,hv v⟩) (h u v)
  exact ⟨⟨fwd,fun h u v => (back h u v).2⟩,
    (drift_iff_spectrum _ (show Differentiable ℝ A from fun t =>
      (ode t).differentiableAt)).symm,fun e u v => (back (fwd e) u v).1⟩

theorem T29 [Nonempty I] {Γ : Paths I} (hv : ∀ A ∈ Γ, ∀ t, State (A t))
    (ode : ∀ A ∈ Γ, ∃ L : Mat I →ₗ[ℝ] Mat I, Follows L A) :
    (Conserved Γ entropyRead ↔ familyIso Γ) ∧
      (Conserved Γ entropyRead → Conserved Γ predictionRead) :=
  EntropyOrbit.family hv ode

end Orbit

theorem T30 {P : I → Curve} {l : I → ℂ} {γ : unitInterval → ℂ}
    (good : Good P) (cg : Continuous γ) (reg : ∀ s, Reg P (γ s))
    (init : Root P (γ 0) l) :
    ∃! F, FollowsLog P γ l F ∧
      ∀ t, ∃ (U : Set ℂ) (L : I → ℂ → ℂ), γ t ∈ U ∧ Disk P U ∧
        (∀ i, LogSection (P i) id U (L i)) ∧ ∀ᶠ s in 𝓝 t, logs L (γ s) = F s := by
  obtain ⟨F,hf,u⟩ := unique_path good cg reg init
  exact ⟨F,⟨hf,hf.germs good cg reg⟩,fun G h => u G h.1⟩

theorem T31 {P : I → Curve} {a c : ℂ} {b : I → ℂ} {L : I → ℂ → ℂ}
    (o : Origin P a b) (el : Element P a b L) (ec : ∀ᶠ z in 𝓝 a, entropy L z = c) :
    (∀ n, Returns P a b n → ∀ᶠ z in 𝓝 a, moment n L z = 0) ∧
    ∀ k, Annihilates P a b k → ∀ z l, Chain P a b z l →
      monomialValue k (vals b) = monomialValue k (vals l) :=
  ⟨fun _ => period_relation o.reg el ec,
    fun _ hk _ _ h => on_chain o hk h (.refl _ _)⟩

open IntermediateField Germs in
theorem T32 {a : ℝ} {f : I → ℝ → ℝ} (hf : ∀ i, AnalyticAt ℝ (f i) a)
    (hp : ∀ i, 0 < f i a) {z : G a} (alg : ∀ i, IsAlgebraic ℂ⟮z⟯ (realGerm (hf i)))
    {c : ℝ} (he : ∃ᶠ t in 𝓝[≠] a, ∑ i, f i t * Real.log (f i t) = c) :
    ∀ᶠ t in 𝓝 a, ∀ i, f i t = f i a := ProductParameter.rigidity hf hp alg he

theorem T33 [DecidableEq I] {M : Mat I →ₗ[ℝ] Mat I} {A : ℝ → Mat I}
    (hv : ∀ t, State (A t)) (ode : Follows M A) :
    (∀ s : Set ℝ, ¬ s.Countable → ∀ c, (∀ t ∈ s, entropyRead _ (hv t) = c) →
      SpectrallyConstant A (fun t => (hv t).1.1)) ∧
    (¬ SpectrallyConstant A (fun t => (hv t).1.1) →
      ∀ c, {t | entropyRead _ (hv t) = c}.Countable) :=
  ⟨fun _ hs _ => EntropyOrbit.uncountable hv ode hs,EntropyOrbit.fibers hv ode⟩


section ExactTrace
open Matrix
open scoped ComplexOrder

variable [DecidableEq I] {M : Mat I →ₗ[ℝ] Mat I} {A : ℝ → Mat I}

omit [DecidableEq I] in
/-- The real derivative commutes with the adjoint. No preservation
    hypothesis on the operator acting on other initial states is used. -/
theorem velocity_hermitian (h : ∀ s, (A s).IsHermitian) (hd : Differentiable ℝ A) (s : ℝ) :
    (deriv A s).IsHermitian := by
  let adj : Mat I →ₗ[ℝ] Mat I :=
    { toFun := star
      map_add' := star_add
      map_smul' := by intro r X; simp only [RingHom.id_apply, star_smul, star_trivial] }
  have e : adj.toContinuousLinearMap ∘ A = A := funext fun t => h t
  have q := adj.toContinuousLinearMap.hasFDerivAt.comp_hasDerivAt s (hd s).hasDerivAt
  rw [e] at q
  exact q.unique (hd s).hasDerivAt

/-- The real pairing used by the upstream definition loses no part of
    the complex trace, including at a multiple or a zero eigenvalue. -/
theorem drift_trace (h : ∀ s, (A s).IsHermitian) (hd : Differentiable ℝ A) (s a : ℝ) :
    ((reading (block (h s) a) (deriv A s) : ℝ) : ℂ) =
      (block (h s) a * deriv A s).trace := by
  apply Complex.ext
  · rfl
  · exact (hermitian_pair_real (block_pos (h s) a).isHermitian
      (velocity_hermitian h hd s)).symm

theorem full_trace_iff (h : ∀ s, (A s).IsHermitian) (hd : Differentiable ℝ A) :
    DriftFree A h ↔ ∀ s, ∀ a ∈ levels (h s),
      (block (h s) a * deriv A s).trace = 0 := by
  simp only [DriftFree, ← drift_trace h hd, Complex.ofReal_eq_zero]

/-- The original sum of the two components and the full complex trace.
    Pointwise moment matching is sufficient to identify the sum. -/
theorem T28_source [Nonempty I] (hv : ∀ t, State (A t)) (ode : Follows M A)
    {B : ℝ → Mat I} (hb : ∀ t, (B t).IsHermitian)
    (matchB : ∀ t, MomentMatch (A t) (B t)) :
    let h := fun t => (hv t).1.1
    let C := fun t => symmetricInfo (hb t) + orderedInfo (h t) (hb t)
    let S := SpectrallyConstant A h
    ((∀ u v, C u = C v) ↔ S) ∧
      (S ↔ ∀ t, ∀ a ∈ levels (h t), (block (h t) a * deriv A t).trace = 0) := by
  have eq (t : ℝ) : symmetricInfo (hb t) + orderedInfo (hv t).1.1 (hb t) =
      entropyRead _ (hv t) := twirl_sum _ _ (matchB t)
  dsimp only
  simp only [eq]
  exact ⟨(T28 hv ode).1, (T28 hv ode).2.1.trans (full_trace_iff _ (fun t => (ode t).differentiableAt))⟩

/-- Direct formulation for the two relative entropies in bits.
    A finite total is proved for every time, even at loss of rank. -/
theorem T28_compact [Nonempty I] (hv : ∀ t, State (A t)) (ode : Follows M A)
    {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
    [CompactSpace G] [MeasurableSpace G] [BorelSpace G] [T2Space G] {U : G → Mat I}
    (hu : ∀ g, (U g)ᴴ * U g = 1)
    (hm : ∀ g g', U (g*g') = U g * U g') (hc : Continuous U) :
    let h := fun t => (hv t).1.1
    let b := fun t => (compact_average hu hm hc (hv t)).1
    let C := fun t => relativeBits (b t) (white_state I) + relativeBits (hv t) (b t)
    let S := SpectrallyConstant A h
    (∀ t, C t = (entropyRead _ (hv t) : WithTop ℝ)) ∧
      ((∀ u v, C u = C v) ↔ S) ∧
      (S ↔ ∀ t, ∀ a ∈ levels (h t), (block (h t) a * deriv A t).trace = 0) := by
  let b := fun t => (compact_average hu hm hc (hv t)).1
  let C := fun t => relativeBits (b t) (white_state I) + relativeBits (hv t) (b t)
  have idC (t : ℝ) : C t = (entropyRead _ (hv t) : WithTop ℝ) := by
    have mt := (compact_average hu hm hc (hv t)).2.matching
    have hs := supported_of_moments (hv t) (b t).1.1 mt
    unfold C
    rw [relative_uniform, relative_finite _ _ hs, ← WithTop.coe_add]
    exact congrArg (fun x : ℝ => (x : WithTop ℝ)) (twirl_sum (hv t).1.1 (b t).1.1 mt)
  refine ⟨idC, ?_, (T28 hv ode).2.1.trans (full_trace_iff _ (fun t => (ode t).differentiableAt))⟩
  change (∀ u v, C u = C v) ↔ _
  simp only [idC, WithTop.coe_eq_coe]
  exact (T28 hv ode).1

end ExactTrace

end Unified.Paper
