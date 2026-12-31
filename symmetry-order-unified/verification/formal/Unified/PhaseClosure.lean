import Unified.Waves
import Mathlib.Analysis.Normed.Module.FiniteDimension

/-!
Closure of the joint phase orbit in a finite-dimensional complex space.
No rational independence of the coordinates is required.
-/
noncomputable section
namespace Unified.Phases

open Set Metric
open scoped ComplexConjugate

variable {J : Type}

def orbit (ω : J → ℝ) (t : ℝ) (i : J) := angle (ω i * t)
def direction (k : J → ℤ) (s : ℝ) := orbit (fun i => (k i : ℝ)) s

def joint (ω : J → ℝ) := closure (range (orbit ω))

variable {ω : J → ℝ} {x y : J → ℂ}

theorem orbit_zero (ω : J → ℝ) : orbit ω 0 = 1 := by
  funext i
  simp [orbit,angle_zero]

theorem orbit_add (ω : J → ℝ) (s t : ℝ) :
    orbit ω (s+t) = orbit ω s * orbit ω t := by
  funext i
  simp only [orbit,mul_add,angle_add,Pi.mul_apply]

theorem orbit_mem (ω : J → ℝ) (t : ℝ) : orbit ω t ∈ joint ω :=
  subset_closure (mem_range_self t)

theorem one_mem (ω : J → ℝ) : 1 ∈ joint ω :=
  orbit_zero ω ▸ orbit_mem ω 0

theorem joint_norm (hx : x ∈ joint ω) (i : J) : ‖x i‖ = 1 := by
  refine closure_minimal (t := {z : J → ℂ | ‖z i‖ = 1}) ?_
    (isClosed_eq (continuous_apply i).norm continuous_const) hx
  rintro _ ⟨t,rfl⟩
  exact angle_norm _

theorem joint_compact [Fintype J] (ω : J → ℝ) : IsCompact (joint ω) := by
  apply (isCompact_closedBall (0 : J → ℂ) 1).of_isClosed_subset isClosed_closure
  intro z hz
  rw [mem_closedBall,dist_zero_right,pi_norm_le_iff_of_nonneg zero_le_one]
  exact fun i => (joint_norm hz i).le

theorem joint_mul (hx : x ∈ joint ω) (hy : y ∈ joint ω) : x*y ∈ joint ω := by
  have step (t : ℝ) : orbit ω t * y ∈ joint ω := by
    refine closure_minimal (t := {z | orbit ω t * z ∈ joint ω}) ?_
      (isClosed_closure.preimage (continuous_const.mul continuous_id)) hy
    rintro _ ⟨r,rfl⟩
    change orbit ω t * orbit ω r ∈ joint ω
    exact (orbit_add ω t r) ▸ orbit_mem ω (t+r)
  refine closure_minimal (t := {z | z * y ∈ joint ω}) ?_
    (isClosed_closure.preimage (continuous_id.mul continuous_const)) hx
  rintro _ ⟨t,rfl⟩
  exact step t

end Unified.Phases
