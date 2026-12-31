import Unified.Oscillations
import Unified.Continuity

/-!
The matrix orbit is a linear evaluation of the joint phase tuple.
The level set of the continuous entropy statistic on the compact
state space has closed image in the ambient matrix space.
-/
noncomputable section
namespace Unified.Phases

open SymmetryOrderLaw Finset Observations Limits
open scoped Matrix.Norms.Operator

variable {I J : Type} [Fintype I] [DecidableEq I] [Fintype J]
    {M : Mat I →ₗ[ℝ] Mat I} {A : ℝ → Mat I}

def evaluate (B : J → Mat I) (z : J → ℂ) : Mat I := ∑ j, z j • B j

omit [Fintype I] [DecidableEq I] in
theorem evaluate_cont (B : J → Mat I) : Continuous (evaluate B) :=
  continuous_finset_sum _ fun j _ => (continuous_apply j).smul continuous_const

omit [Fintype I] [DecidableEq I] in
theorem evaluation (B : J → Mat I) (z : J → ℂ) (i l : I) :
    evaluate B z i l = ∑ j, z j * B j i l := by
  simp only [evaluate,Matrix.sum_apply,Matrix.smul_apply,smul_eq_mul]

theorem expansion (hv : ∀ t, State (A t)) (ode : Follows M A) :
    ∃ (m : Finset (Space A)) (ω : m → ℝ) (B : m → Mat I), ∀ t, A t = evaluate B (orbit ω t) := by
  haveI := finite A
  obtain ⟨T,dt⟩ := time_operator ode
  obtain ⟨m,ω,h⟩ := expand T (bounded state_compact hv) dt
  choose c hc using fun i l : I => h ⟨_,Matrix.entryLinearMap ℝ ℂ i l,rfl⟩
  refine ⟨m,ω,fun j i l => c i l j,fun t => ?_⟩
  ext i l
  rw [evaluation]
  exact (hc i l t).trans (sum_congr rfl fun _ _ => mul_comm _ _)

def natural (X : Snapshot I) := ∑ i, levelsOf X i * Real.log (levelsOf X i)

theorem natural_cont (I : Type) [Fintype I] [DecidableEq I] :
    Continuous (natural (I := I)) := by
  apply continuous_reading (fun p : I → ℝ => ∑ i, p i * Real.log (p i))
  · exact (continuous_finset_sum _ fun i _ =>
      Real.continuous_mul_log.comp (continuous_apply i)).continuousOn
  exact fun _ _ h => all_statistics h (fun x => x * Real.log x)

theorem closed_level (c : ℝ) :
    IsClosed {X : Mat I | ∃ h : State X, natural ⟨X,h⟩ = c} := by
  letI := compact_snapshots I
  have h := (isClosed_eq (natural_cont I) (continuous_const (y := c))).isCompact
  have e : {X : Mat I | ∃ h : State X, natural ⟨X,h⟩ = c} =
      Subtype.val '' {X : Snapshot I | natural X = c} := by
    ext X
    constructor
    · rintro ⟨hx,eq⟩
      exact ⟨⟨X,hx⟩,eq,rfl⟩
    · rintro ⟨⟨Y,hy⟩,e,rfl⟩
      exact ⟨hy,e⟩
  rw [e]
  exact (h.image continuous_subtype_val).isClosed

theorem extend_level {ω : J → ℝ} {B : J → Mat I} {c : ℝ}
    (hv : ∀ t, State (A t)) (he : ∀ t, natural ⟨A t,hv t⟩ = c)
    (rep : ∀ t, A t = evaluate B (orbit ω t)) :
    ∀ z ∈ joint ω, ∃ h : State (evaluate B z), natural ⟨evaluate B z,h⟩ = c := by
  refine closure_minimal ?_ ((closed_level c).preimage (evaluate_cont B))
  rintro _ ⟨t,rfl⟩
  change ∃ h : State (evaluate B (orbit ω t)), natural ⟨_,h⟩ = c
  rw [← rep]
  exact ⟨hv t,he t⟩

end Unified.Phases
