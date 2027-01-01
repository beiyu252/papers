import Unified.IntervalGenerator
import Unified.AffineCoordinates

/-! Reparametrize the moment curve by a strictly increasing cubic
clock. The clock stops at zero without being constant. -/
noncomputable section
namespace Unified.Relations

open Set Module SymmetryOrderLaw Window Matrix Incidence
open scoped Matrix.Norms.Operator ComplexOrder

variable {I : Type} [Fintype I] [DecidableEq I] {n : ℕ}

def segment : Set ℝ := Icc (-1) 1

def clock (t : ℝ) := (t^3 + 1) / 2

theorem clock_inj : Function.Injective clock := by
  intro t s h
  unfold clock at h
  apply (show Odd (3:ℕ) from ⟨1,rfl⟩).pow_injective
  linarith

theorem clock_mem {t : ℝ} (ht : t ∈ segment) : clock t ∈ Icc (0:ℝ) 1 := by
  have m : StrictMono (fun t : ℝ => t^3) := (show Odd (3:ℕ) from ⟨1,rfl⟩).strictMono_pow
  have l := m.monotone ht.1
  have u := m.monotone ht.2
  unfold clock
  exact ⟨by linarith,by linarith⟩

def curve (n : ℕ) (t : ℝ) : Coeff (n+1) := fun i => clock t ^ i.val

theorem curve_analytic (n : ℕ) (t : ℝ) : AnalyticAt ℝ (curve n) t := by
  have h : AnalyticAt ℝ clock t :=
    ((analyticAt_id.fun_pow 3).fun_add analyticAt_const).fun_div analyticAt_const
      (by norm_num : (2:ℝ) ≠ 0)
  apply ContDiffAt.analyticAt
  exact contDiffAt_pi.mpr fun i => (h.fun_pow i.val).contDiffAt

theorem flat (n : ℕ) : HasDerivAt (curve n) 0 0 := by
  have h : HasDerivAt clock 0 0 := by
    simpa [clock] using ((((hasDerivAt_id' (0:ℝ)).pow 3).add_const 1).div_const 2)
  apply hasDerivAt_pi.mpr
  intro i
  have e := h.pow i.val
  rw [mul_zero] at e
  exact e

variable {D : Coeff (n+1) →ₗ[ℝ] Mat I}

omit [DecidableEq I] in
theorem regular (D : Coeff (n+1) →ₗ[ℝ] Mat I) : Regular (D ∘ curve n) segment := by
  have a (t) := (D.toContinuousLinearMap.analyticAt _).comp (curve_analytic n t)
  exact ⟨fun t _ => (a t).continuousAt.continuousWithinAt,fun t _ => (a t).differentiableAt⟩

theorem impossible (h : Function.Injective D) (p : 0 < n) :
    ¬ ∃ L, Solves L (D ∘ curve n) segment := by
  rintro ⟨L,d⟩
  have z : (0:ℝ) ∈ interior segment := by rw [segment,interior_Icc];exact ⟨by norm_num,zero_lt_one⟩
  have w := D.toContinuousLinearMap.hasFDerivAt.comp_hasDerivAt _ (flat n)
  rw [map_zero] at w
  have g := (d.equation 0 z).unique w
  have k : Follows L (fun _ => (D ∘ curve n) 0) := fun t => by
    rw [g];exact hasDerivAt_const _ _
  have e := d.agree k (interior_subset z) rfl (show (1:ℝ) ∈ segment from ⟨by norm_num,le_rfl⟩)
  have q : curve n 1 = curve n 0 := h e
  have u := congrFun q ⟨1,by omega⟩
  norm_num [curve,clock] at u

end Unified.Relations
