import Unified.PhaseClosure
import Unified.OrbitModes
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
Scalar eigenfunctions on a bounded two-sided orbit are pure oscillations.
The generator is only real-linear on the matrix space.
-/
noncomputable section
namespace Unified.Phases

open BoundedChain Observations SymmetryOrderLaw Finset
open scoped Matrix.Norms.Operator

theorem solution {f : ℝ → ℂ} {w : ℂ} (d : ∀ t, HasDerivAt f (w * f t) t) (t : ℝ) :
    f t = f 0 * Complex.exp (w * t) := by
  let u (s : ℝ) := f s * Complex.exp (-(w * s))
  have du (s) : HasDerivAt u 0 s := by
    convert (d s).mul (((hasDerivAt_id' s).ofReal_comp.const_mul w).neg.cexp) using 1
    rw [Complex.ofReal_one]
    ring
  have e := is_const_of_deriv_eq_zero (f := u) (fun s => (du s).differentiableAt)
    (fun s => (du s).deriv) t 0
  simp only [u,Complex.exp_neg,Complex.ofReal_zero,mul_zero,Complex.exp_zero,inv_one,mul_one] at e
  exact (div_eq_iff (Complex.exp_ne_zero _)).mp (by rw [div_eq_mul_inv]; exact e)

theorem pure_frequency {f : ℝ → ℂ} {w : ℂ} (h : Bounded f)
    (d : ∀ t, HasDerivAt f (w * f t) t) :
    ∃ r : ℝ, ∀ t, f t = f 0 * angle (r*t) := by
  by_cases eq : f 0 = 0
  · exact ⟨0,fun t => by rw [solution d t,eq,zero_mul,zero_mul]⟩
  have hr : w.re = 0 := by
    by_contra hn
    obtain ⟨B,hB⟩ := h
    have hc := norm_pos_iff.mpr eq
    let y := B / ‖f 0‖ + 1
    have hy : 0 < y := add_pos_of_nonneg_of_pos
      (div_nonneg (hc.le.trans (hB 0)) hc.le) zero_lt_one
    let t := Real.log y / w.re
    have e : (w * t).re = Real.log y := by
      rw [Complex.mul_re,Complex.ofReal_re,Complex.ofReal_im,mul_zero,sub_zero]
      exact mul_div_cancel₀ _ hn
    have b := hB t
    rw [solution d t,norm_mul,Complex.norm_exp,e,Real.exp_log hy] at b
    unfold y at b
    rw [mul_add,mul_div_cancel₀ _ hc.ne',mul_one] at b
    linarith
  refine ⟨w.im,fun t => ?_⟩
  have e : w = (w.im : ℂ) * Complex.I := by
    simpa [hr] using (Complex.re_add_im w).symm
  rw [solution d t,angle,Complex.ofReal_mul]
  exact congrArg (fun a => f 0 * Complex.exp a)
    ((congrArg (fun z : ℂ => z*t) e).trans (by ring))

theorem expand {S : Submodule ℂ (ℝ → ℂ)} [FiniteDimensional ℂ S]
    (T : Module.End ℂ S) (bd : ∀ f : S, Bounded f.val)
    (dt : ∀ (f : S) t, HasDerivAt f.val ((T f).val t) t) :
    ∃ (m : Finset S) (ω : m → ℝ), ∀ f : S, ∃ c : m → ℂ,
      ∀ t, f.val t = ∑ j, c j * orbit ω t j := by
  classical
  obtain ⟨m,mm,sp⟩ := finite_modes T bd dt
  have pure (j : m) : ∃ r : ℝ, ∀ t, j.val.val t = j.val.val 0 * angle (r*t) := by
    obtain ⟨w,hw⟩ := mm j j.2
    apply pure_frequency (w := w) (bd j)
    intro t
    have d := dt j t
    rw [hw] at d
    exact d
  choose ω hω using pure
  refine ⟨m,ω,fun f => ?_⟩
  have e : f ∈ Submodule.span ℂ (Set.range (Subtype.val : m → S)) := by
    rw [Subtype.range_val]
    change f ∈ Submodule.span ℂ (m : Set S)
    rw [sp]
    exact Submodule.mem_top
  obtain ⟨c,rfl⟩ := (Submodule.mem_span_range_iff_exists_fun ℂ).mp e
  refine ⟨fun j => c j * j.val.val 0,fun t => ?_⟩
  rw [Submodule.coe_sum,Finset.sum_apply]
  apply sum_congr rfl
  intro j _
  change c j * j.val.val t = _
  rw [hω j t,mul_assoc]
  rfl

end Unified.Phases
