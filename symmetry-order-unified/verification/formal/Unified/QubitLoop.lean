import Unified.QubitSphere
import Unified.HarmonicRank

/-! The loop is a finite sum of harmonics and has constant
spectrum, but it crosses itself. -/
noncomputable section
namespace Unified.ShortExamples

open Set Filter Topology Matrix SymmetryOrderLaw Contact Window Realization
open scoped Matrix.Norms.Operator ComplexOrder

open Real

def loop (t : ℝ) :=
  qubit (cos (2*t)) (sin (2*t)*cos t) (sin (2*t)*sin t)

theorem sphere (t : ℝ) :
    cos (2*t)^2 + (sin (2*t)*cos t)^2 + (sin (2*t)*sin t)^2 = 1 := by
  rw [mul_pow,mul_pow,add_assoc,← mul_add,cos_sq_add_sin_sq,mul_one,cos_sq_add_sin_sq]

theorem loop_rigid : Rigid loop := by
  refine ⟨fun t => pure_state (sphere t),fun s t => ?_⟩
  apply same_multiplicity
  intro n
  change ∑ i, (pure_state (sphere s)).1.1.eigenvalues i ^ n =
    ∑ i, (pure_state (sphere t)).1.1.eigenvalues i ^ n
  rw [← trace_moment (pure_state (sphere s)).1.1,← trace_moment (pure_state (sphere t)).1.1]
  cases n with
  | zero => rw [pow_zero,pow_zero]
  | succ k => rw [pure_moment (sphere s),pure_moment (sphere t)]

def origin : Two := !![1/2,0; 0,1/2]
def axisX : Two := !![0,1/4; 1/4,0]
def axisY : Two := !![0,Complex.I/4; -(Complex.I/4),0]
def axisZ : Two := !![1/2,0; 0,-(1/2)]

theorem harmonic (t : ℝ) :
    loop t = wave 0 0 origin t + wave 2 0 axisZ t +
      wave 1 axisX axisY t + wave 3 axisX (-axisY) t := by
  have e : sin (3*t) = 2*sin (2*t)*cos t - sin t := by
    have h := Real.sin_sub (2*t) t
    rw [show 2*t - t = t by ring] at h
    rw [show 3*t = 2*t + t by ring,Real.sin_add]
    linarith
  have g : cos (3*t) = cos t - 2*sin (2*t)*sin t := by
    have h := Real.cos_sub (2*t) t
    rw [show 2*t - t = t by ring] at h
    rw [show 3*t = 2*t + t by ring,Real.cos_add]
    linarith
  apply Matrix.ext
  intro i j
  fin_cases i <;> fin_cases j <;>
    simp [loop,qubit,wave,origin,axisZ,axisX,axisY,e,g,Complex.real_smul] <;> ring

theorem loop_small : Small loop := by
  have e := funext harmonic
  rw [e]
  exact (((small_wave _ _ _).add (small_wave _ _ _)).add (small_wave _ _ _)).add
    (small_wave _ _ _)

end Unified.ShortExamples
