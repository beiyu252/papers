import Mathlib.Topology.Bases
import Mathlib.Topology.MetricSpace.ProperSpace.Real
import Mathlib.Topology.Order.LeftRightNhds

/-!
No continuity of an eigenvalue labelling is assumed. A second-countable
graph, with the finite collision and zero pattern given the discrete
topology, has a non-isolated point over any uncountable set of times.
-/
noncomputable section
namespace Unified.Recurring

open Filter Topology Set

theorem graph {α E L : Type} [TopologicalSpace E] [SecondCountableTopology E] [Finite L]
    (nt : ¬ Countable α) (t : α → ℝ) (inj : Function.Injective t)
    (p : α → E) (k : α → L) :
    ∃ a : α, ∀ P : E → Prop, (∀ᶠ w in 𝓝 (p a), P w) →
      ∃ᶠ u in 𝓝[≠] (t a), ∃ b : α, t b = u ∧ k b = k a ∧ P (p b) := by
  letI : TopologicalSpace L := ⊥
  letI : DiscreteTopology L := discreteTopology_bot L
  let g (x : α) := (t x,p x,k x)
  letI : TopologicalSpace α := TopologicalSpace.induced g inferInstance
  letI : SecondCountableTopology α := TopologicalSpace.secondCountableTopology_induced _ _ g
  have cg : Continuous g := continuous_induced_dom
  have ha : ∃ a : α, (𝓝[≠] a) ≠ ⊥ := by
    by_contra! h
    letI := discreteTopology_iff_nhds_ne.mpr h
    exact nt (TopologicalSpace.separableSpace_iff_countable.mp inferInstance)
  obtain ⟨a,hn⟩ := ha
  letI : NeBot (𝓝[≠] a) := ⟨hn⟩
  have ht : Tendsto t (𝓝[≠] a) (𝓝[≠] (t a)) := by
    refine tendsto_nhdsWithin_iff.mpr ⟨cg.fst.continuousAt.tendsto.mono_left nhdsWithin_le_nhds,?_⟩
    filter_upwards [self_mem_nhdsWithin] with b hb
    exact fun e => hb (inj e)
  have hp : Tendsto p (𝓝[≠] a) (𝓝 (p a)) :=
    cg.snd.fst.continuousAt.tendsto.mono_left nhdsWithin_le_nhds
  have hk : Tendsto k (𝓝[≠] a) (𝓝 (k a)) :=
    cg.snd.snd.continuousAt.tendsto.mono_left nhdsWithin_le_nhds
  refine ⟨a,fun P hP => ht.frequently ?_⟩
  have he : ∀ᶠ b in 𝓝[≠] a, k b = k a := hk (discreteTopology_iff_singleton_mem_nhds.mp
    inferInstance (k a))
  exact ((he.and (hp.eventually hP)).mono (fun b hb => ⟨b,rfl,hb⟩)).frequently

variable {I : Type}

def pattern (x : I → ℝ) : Set I × Set (I × I) :=
  ({i | x i = 0},{z | x z.1 = x z.2})

theorem recurring [Fintype I] {s : Set ℝ} (hs : ¬ s.Countable) (p : ℝ → I → ℝ) :
    ∃ a ∈ s, ∀ P : (I → ℝ) → Prop, (∀ᶠ w in 𝓝 (p a), P w) →
      ∃ᶠ t in 𝓝[≠] a, t ∈ s ∧ pattern (p t) = pattern (p a) ∧ P (p t) := by
  obtain ⟨a,ha⟩ := graph (α := s) (fun h => hs (countable_coe_iff.mp h))
    Subtype.val Subtype.val_injective (fun t => p t) (fun t => pattern (p t))
  refine ⟨a,a.2,fun P hP => (ha P hP).mono ?_⟩
  rintro _ ⟨b,rfl,hb⟩
  exact ⟨b.2,hb⟩

theorem same {x y : I → ℝ} (h : pattern y = pattern x) {i j : I} (he : x j = x i) :
    y j = y i := by
  change (j,i) ∈ (pattern y).2
  rw [h]
  exact he

theorem same_zero {x y : I → ℝ} (h : pattern y = pattern x) {i : I} (he : x i = 0) :
    y i = 0 := by
  change i ∈ (pattern y).1
  rw [h]
  exact he

end Unified.Recurring
