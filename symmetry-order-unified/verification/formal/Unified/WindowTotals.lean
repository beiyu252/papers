import Unified.WindowEquivalence

/-! The two totals on the observation set. No regularity of the
moment-matching reference B is required. -/
noncomputable section
namespace Unified.Window

open Set Filter Topology Matrix SymmetryOrderLaw Contact
open scoped Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I] {A B : ℝ → Mat I}
  {L M : Mat I →ₗ[ℝ] Mat I} {J S : Set ℝ} {s b c : ℝ}

variable [Nonempty I]

theorem source_samples (h : Solves L A J) (inc : S ⊆ J) (hs : Accumulates S)
    (v : ∀ t ∈ S, State (A t)) (hb : ∀ t ∈ S, (B t).IsHermitian)
    (hm : ∀ t ∈ S, MomentMatch (A t) (B t))
    (he : ∀ t (ht : t ∈ S), symmetricInfo (hb t ht) +
      orderedInfo (v t ht).1.1 (hb t ht) = c) :
    ∃! D, Follows L D ∧ EqOn A D J ∧ (∀ t, Reading (D t) c) ∧ Rigid D := by
  apply h.from_samples inc hs
  exact fun t ht => ⟨v t ht,(twirl_sum (v t ht).1.1 (hb t ht) (hm t ht)).symm.trans (he t ht)⟩

theorem matching_bits {X Y : Mat I} (hx : State X) (hy : State Y)
    (m : MomentMatch X Y) : relativeBits hy (white_state I) + relativeBits hx hy =
      (entropyRead _ hx : WithTop ℝ) := by
  rw [relative_uniform,relative_finite _ _ (supported_of_moments hx hy.1.1 m),← WithTop.coe_add]
  exact congrArg (fun x : ℝ => (x : WithTop ℝ)) (twirl_sum hx.1.1 hy.1.1 m)

theorem bits_samples (h : Solves L A J) (inc : S ⊆ J) (hs : Accumulates S)
    (v : ∀ t ∈ S, State (A t)) (w : ∀ t ∈ S, State (B t))
    (m : ∀ t ∈ S, MomentMatch (A t) (B t)) {C : WithTop ℝ}
    (he : ∀ t (ht : t ∈ S), relativeBits (w t ht) (white_state I) +
      relativeBits (v t ht) (w t ht) = C) :
    ∃ r : ℝ, C = r ∧ ∃! D, Follows L D ∧ EqOn A D J ∧
      (∀ t, Reading (D t) r) ∧ Rigid D := by
  have val (t : ℝ) (ht : t ∈ S) := (matching_bits (v t ht) (w t ht) (m t ht)).symm.trans
    (he t ht)
  obtain ⟨u,hu⟩ := hs.choose_spec.exists
  refine ⟨_,(val u hu).symm,h.from_samples inc hs ?_⟩
  exact fun t ht => ⟨v t ht,WithTop.coe_eq_coe.mp ((val t ht).trans (val u hu).symm)⟩

theorem compact_samples (h : Solves L A J) (inc : S ⊆ J) (hs : Accumulates S)
    (v : ∀ t ∈ S, State (A t)) {G : Type} [Group G] [TopologicalSpace G]
    [IsTopologicalGroup G] [CompactSpace G] [MeasurableSpace G] [BorelSpace G] [T2Space G]
    {U : G → Mat I} (hu : ∀ g, (U g)ᴴ * U g = 1)
    (hm : ∀ g g', U (g*g') = U g * U g') (hc : Continuous U) {C : WithTop ℝ}
    (he : ∀ t (ht : t ∈ S), let w := (compact_average hu hm hc (v t ht)).1
      relativeBits w (white_state I) + relativeBits (v t ht) w = C) :
    ∃ r : ℝ, C = r ∧ ∃! D, Follows L D ∧ EqOn A D J ∧
      (∀ t, Reading (D t) r) ∧ Rigid D :=
  bits_samples h inc hs v (fun t ht => (compact_average hu hm hc (v t ht)).1)
    (fun t ht => (compact_average hu hm hc (v t ht)).2.matching) he

end Unified.Window
