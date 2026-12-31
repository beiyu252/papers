import Unified.LaurentCircle
import Unified.PhaseReduction

/-!
Two complex continuation proofs use the same reduction to circles.
This reduction needs only the positive branch criterion on a circle.
-/
noncomputable section
namespace Unified.Phases

open SymmetryOrderLaw ProductParameter
open scoped Matrix.Norms.Operator

variable {I J : Type} [Fintype I] [DecidableEq I] [Fintype J]
    {M : Mat I →ₗ[ℝ] Mat I} {A : ℝ → Mat I}

def observable (B : J → Mat I) (n : ℕ) (z : J → ℂ) := realTrace I ((evaluate B z) ^ n)

theorem moments_of_circles (crit : CircleCriterion I) {B : J → Mat I} {ω : J → ℝ} {c : ℝ}
    (level : ∀ z ∈ joint ω, ∃ h : State (evaluate B z), natural ⟨_,h⟩ = c)
    (n : ℕ) (k : J → ℤ) (hk : Perp ω k) (z : J → ℂ) (hz : z ∈ joint ω) (s : ℝ) :
    observable B n (z * direction k s) = observable B n z := by
  choose hv he using fun t => level _ (joint_mul hz (reaches hk t))
  have h := circle_of crit B z k hv he
  have e : realTrace I (arc B z k s ^ n) = realTrace I (arc B z k 0 ^ n) := by
    exact (trace_moment (hv s).1.1 n).trans
      ((powers_of_multiplicity _ _ (h s 0) n).trans (trace_moment (hv 0).1.1 n).symm)
  have dz : direction k 0 = 1 := orbit_zero _
  simpa only [arc,dz,mul_one,observable] using e

theorem phase_moments (crit : CircleCriterion I) {B : J → Mat I} {ω : J → ℝ} {c : ℝ}
    (hv : ∀ t, State (A t)) (he : ∀ t, natural ⟨A t,hv t⟩ = c)
    (rep : ∀ t, A t = evaluate B (orbit ω t)) :
    SpectrallyConstant A (fun t => (hv t).1.1) := by
  have level := extend_level hv he rep
  intro u v
  apply same_multiplicity
  intro n
  rw [← trace_moment (hv u).1.1,← trace_moment (hv v).1.1,rep u,rep v]
  have h := transfer (observable B n) (moments_of_circles crit level n)
  exact (h u).trans (h v).symm

theorem from_criterion (crit : CircleCriterion I) (hv : ∀ t, State (A t)) (ode : Follows M A)
    (he : ∀ u v, entropyRead _ (hv u) = entropyRead _ (hv v)) :
    SpectrallyConstant A (fun t => (hv t).1.1) := by
  obtain ⟨m,ω,B,rep⟩ := expansion hv ode
  apply phase_moments crit (c := entropyRead _ (hv 0) * Real.log 2 - Real.log (Fintype.card I))
    hv _ rep
  intro t
  have h := (bits_deficit (hv t).1.1.eigenvalues).trans (he t 0)
  unfold bits at h
  have e := (div_eq_iff (Real.log_pos (by norm_num : (1:ℝ) < 2)).ne').mp h
  exact eq_sub_of_add_eq (by rw [add_comm]; exact e)

end Unified.Phases
