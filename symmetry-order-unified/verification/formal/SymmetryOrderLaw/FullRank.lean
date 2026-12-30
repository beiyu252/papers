import SymmetryOrderLaw.Histories
import Mathlib.Topology.Order.DenselyOrdered

/-!
The physical trial is required only at full-rank nonuniform inputs.
A single response must have overlap at most epsilon above every
eigenvalue, equivalently at most epsilon above the least one.
-/

namespace SymmetryOrderLaw

open Matrix Finset
open scoped Matrix.Norms.Operator ComplexOrder

noncomputable section

variable {d : Type} [Fintype d] [DecidableEq d]
variable {Γ : Set (ℝ → Mat d)} {K : Set (Mat d)} {ρ σ : ℝ → Mat d}

def fullTrials (K : Set (Mat d)) : Set (Mat d) := {X | X ∈ K ∧ X.PosDef}

def MinimumApprox (K : Set (Mat d)) : Prop :=
  ∀ U ∈ K, ∀ h : U.PosDef, (∀ c : ℝ, U ≠ c • (1 : Mat d)) →
    ∀ ε : ℝ, 0 < ε → ∃ W ∈ K, ∀ i, reading U W ≤ h.1.eigenvalues i + ε

omit [DecidableEq d] in
theorem full_rank_dense (cv : Convex ℝ K) (valid : ∀ X ∈ K, State X)
    (rich : ∃ A ∈ K, A.PosDef) : K ⊆ closure (fullTrials K) := by
  obtain ⟨A,ha,hp⟩ := rich
  intro X hx
  let f : ℝ → Mat d := fun t => t • A + (1-t) • X
  have h : Set.MapsTo f (Set.Ioc 0 1) (fullTrials K) := by
    intro t ht
    have qt : 0 ≤ 1 - t := sub_nonneg.mpr ht.2
    exact ⟨cv ha hx ht.1.le qt (by linarith),
      (hp.smul ht.1).add_posSemidef ((valid X hx).1.smul qt)⟩
  have ct : Continuous f :=
    (continuous_id.smul continuous_const).add
      ((continuous_const.sub continuous_id).smul continuous_const)
  have at_zero : (0:ℝ) ∈ closure (Set.Ioc 0 1) := by
    rw [closure_Ioc zero_ne_one]
    exact ⟨le_rfl,zero_le_one⟩
  simpa [f] using h.closure ct at_zero

theorem low_trials_of_eigenvalues (valid : ∀ X ∈ K, State X)
    (low : MinimumApprox K) : ApproxTrials K (fullTrials K) := by
  rintro U ⟨hu,hp⟩ Y hy ε hε
  by_cases he : ∃ c : ℝ, U = c • (1 : Mat d)
  · obtain ⟨c,hc⟩ := he
    refine ⟨U,hu,?_⟩
    have hm (B : Mat d) (hb : State B) : reading U B = c := by
      rw [hc,read_left,reading,one_mul,hb.2,mul_one]
    rw [hm U (valid _ hu), hm Y hy]
    exact le_add_of_nonneg_right hε.le
  obtain ⟨W,hw,hw'⟩ := low U hu hp (not_exists.mp he) ε hε
  refine ⟨W,hw,?_⟩
  let a := hp.1
  have eq : reading U W - ε =
      ∑ b ∈ levels a, (reading U W - ε) * reading (block a b) Y := by
    rw [← Finset.mul_sum,level_sum a hy,mul_one]
  rw [← sub_le_iff_le_add, eq, ← level_mean a Y]
  refine sum_le_sum fun b hb => ?_
  obtain ⟨i,_,rfl⟩ := mem_image.mp hb
  exact mul_le_mul_of_nonneg_right (sub_le_iff_le_add.mpr (hw' i)) (block_nonneg a _ hy)

/-- Main operational theorem. Work on the actual common support. Only
the preparation guarantee below is additional to the history hypotheses.
No operator on unprepared inputs is supplied by the caller. -/
theorem law_from_full_rank (h : HistoryData Γ K) (mem : ρ ∈ Γ)
    (rich : ∃ A ∈ K, A.PosDef) (low : MinimumApprox K)
    (hs : ∀ t, (σ t).IsHermitian) (avg : ∀ t, MomentMatch (ρ t) (σ t)) :
    let hh := fun t => (h.valid _ (h.inside ρ mem t)).1.isHermitian
    SpectrallyConstant ρ hh ∧
    ∀ u v, symmetricInfo (hs u) + orderedInfo (hh u) (hs u) =
      symmetricInfo (hs v) + orderedInfo (hh v) (hs v) :=
  law_from_histories h mem (fun _ hU => hU.1)
    (full_rank_dense h.convex h.valid rich) (low_trials_of_eigenvalues h.valid low) hs avg

end

end SymmetryOrderLaw
