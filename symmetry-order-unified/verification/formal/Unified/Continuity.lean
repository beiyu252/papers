import Unified.Sharp
import Mathlib.Analysis.SpecialFunctions.Log.NegMulLog

/-! Continuity without choosing continuous eigenvectors or ordering
eigenvalues. Power sums determine every symmetric sum on the cube. -/
noncomputable section
namespace Unified.Limits
open Finset Matrix SymmetryOrderLaw
open scoped ComplexOrder Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I] [Nonempty I]

theorem compact_snapshots (I : Type) [Fintype I] [DecidableEq I] :
    CompactSpace (Snapshot I) := isCompact_iff_compactSpace.mp state_compact

def cube (I : Type) := Set.Icc (0 : I → ℝ) 1
def moments (X : Snapshot I) (p : I → ℝ) : Prop :=
  ∀ n : ℕ, (X.1 ^ n).trace.re = ∑ i, (p i)^n

omit [Nonempty I] in
theorem spectral_cube (X : Snapshot I) : levelsOf X ∈ cube I := by
  have p := levels_prob X
  exact ⟨p.1,fun i => (single_le_sum (fun j _ => p.1 j) (mem_univ i)).trans_eq p.2⟩

omit [Nonempty I] in
theorem closed_moments (I : Type) [Fintype I] [DecidableEq I] :
    IsClosed {z : Snapshot I × (I → ℝ) | moments z.1 z.2} := by
  unfold moments
  rw [Set.setOf_forall]
  apply isClosed_iInter
  intro n
  apply isClosed_eq
  · exact (realTrace I).continuous.comp ((continuous_subtype_val.comp continuous_fst).pow n)
  · fun_prop

omit [Nonempty I] in
theorem continuous_reading (F : (I → ℝ) → ℝ) (c : ContinuousOn F (cube I))
    (inv : ∀ p q : I → ℝ, (∀ n : ℕ, ∑ i, (p i)^n = ∑ i, (q i)^n) → F p = F q) :
    Continuous (fun X : Snapshot I => F (levelsOf X)) := by
  letI := compact_snapshots I
  apply continuous_iff_isClosed.mpr
  intro s hs
  let K := (cube I) ∩ (F ⁻¹' s)
  have compact : IsCompact K := isCompact_Icc.of_isClosed_subset
    (c.preimage_isClosed_of_isClosed isClosed_Icc hs) Set.inter_subset_left
  let A := (Set.univ ×ˢ K) ∩ {z : Snapshot I × (I → ℝ) | moments z.1 z.2}
  have closed : IsClosed (Prod.fst '' A) :=
    (((isCompact_univ.prod compact).inter_right (closed_moments I)).image continuous_fst).isClosed
  have eq : (fun X : Snapshot I => F (levelsOf X)) ⁻¹' s = Prod.fst '' A := by
    ext X
    constructor
    · intro h
      exact ⟨(X,levelsOf X),⟨⟨Set.mem_univ _,spectral_cube X,h⟩,trace_moment X.2.1.isHermitian⟩,rfl⟩
    · rintro ⟨⟨Y,p⟩,⟨⟨_,_,hp⟩,m⟩,rfl⟩
      change F (levelsOf Y) ∈ s
      rw [inv (levelsOf Y) p (fun n => (trace_moment Y.2.1.isHermitian n).symm.trans (m n))]
      exact hp
  exact eq.symm ▸ closed

theorem level_continuous (I : Type) [Fintype I] [DecidableEq I] [Nonempty I] (b : Bool) :
    Continuous (Cuts.level (ι:=I) b) := by
  cases b
  · have e : Cuts.level (ι:=I) false = fun X => bits (levelsOf X) :=
      funext fun X => (values X).2
    rw [e]
    apply continuous_reading
    · apply Continuous.continuousOn
      exact (continuous_const.add (continuous_finset_sum _ fun i _ =>
        Real.continuous_mul_log.comp (continuous_apply i))).div_const _
    · intro p q h
      unfold bits
      rw [all_statistics h (fun x => x * Real.log x)]
  · have e : Cuts.level (ι:=I) true = fun X => gain (levelsOf X) (1/2) :=
      funext fun X => (values X).1
    rw [e]
    apply continuous_reading (fun p : I → ℝ => gain p (1/2))
    · unfold gain
      apply continuousOn_finset_sum
      intro i _ p hp
      apply ContinuousAt.continuousWithinAt
      have z := mix_pos (weight_pos I) (hp.1 i)
        (show (1/2 : ℝ) ∈ Set.Ioo 0 1 by constructor <;> norm_num)
      unfold atom
      fun_prop (disch := exact z.ne')
    · exact fun _ _ h => all_statistics h _

end Unified.Limits
