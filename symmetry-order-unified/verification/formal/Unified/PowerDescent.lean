import Unified.FiniteReturn
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv
import Mathlib.Analysis.Complex.CauchyIntegral

/-!
The substitution u = v^q. A logarithm is used only as a pointwise
selector. Holomorphy across its cut follows from periodicity and the
existence of a local logarithm at each nonzero point.
-/
noncomputable section
namespace Unified.Monodromy

open Set Filter Topology LogPeriods Metric

theorem local_log {x : ℂ} (hx : x ≠ 0) :
    ∃ g : ℂ → ℂ, AnalyticAt ℂ g x ∧ g x = Complex.log x ∧
      ∀ᶠ z in 𝓝 x, Complex.exp (g z) = z := by
  have a : AnalyticAt ℂ Complex.log 1 :=
    DifferentiableOn.analyticAt (fun _ h => (Complex.differentiableAt_log h).differentiableWithinAt)
      (Complex.isOpen_slitPlane.mem_nhds Complex.one_mem_slitPlane)
  let g (z : ℂ) := Complex.log (z / x) + Complex.log x
  have d : AnalyticAt ℂ (fun z => z / x) x := analyticAt_id.div analyticAt_const hx
  refine ⟨g,(a.comp_of_eq d (div_self hx)).fun_add analyticAt_const,?_,?_⟩
  · simp [g,hx]
  filter_upwards [eventually_ne_nhds hx] with z hz
  unfold g
  rw [Complex.exp_add,Complex.exp_log (div_ne_zero hz hx),Complex.exp_log hx,
    div_mul_cancel₀ _ hx]

def descend (q : ℕ) (F : ℂ → ℂ) (v : ℂ) := F (q * Complex.log v)

variable {r : ℝ} {q : ℕ} {F : ℂ → ℂ}

theorem Repeats.on_exp (hf : Repeats r q F) (s : ℂ) (hs : (q : ℂ) * s ∈ half r) :
    descend q F (Complex.exp s) = F (q * s) := by
  classical
  let G (z : ℂ) := if z ∈ half r then F z else 0
  have pg : Function.Periodic G ((q:ℂ) * period) := by
    intro z
    simp only [G,turn_mem]
    split
    · next h => exact hf _ h
    · rfl
  obtain ⟨n,hn⟩ := Complex.exp_eq_exp_iff_exists_int.mp (Complex.exp_log (Complex.exp_ne_zero s))
  have he : (q:ℂ) * Complex.log (Complex.exp s) = q * s + n * ((q : ℂ) * period) := by
    rw [hn,period]
    ring
  have mem : (q:ℂ) * Complex.log (Complex.exp s) ∈ half r := by
    simpa [half,Complex.mul_re,Complex.log_re,Complex.norm_exp] using hs
  have eq := pg.int_mul n ((q:ℂ) * s)
  rw [← he] at eq
  simpa only [G,if_pos mem,if_pos hs,descend] using eq

theorem log_small (hq : 0 < q) (r : ℝ) :
    ∀ᶠ v in 𝓝[≠] (0:ℂ), (q : ℂ) * Complex.log v ∈ half r := by
  have hp : 0 < (q : ℝ) := by exact_mod_cast hq
  filter_upwards [self_mem_nhdsWithin,
    mem_nhdsWithin_of_mem_nhds (ball_mem_nhds (0 : ℂ) (Real.exp_pos (r/q)))] with v nv hv
  rw [mem_ball,dist_zero_right] at hv
  have h := (Real.log_lt_iff_lt_exp (norm_pos_iff.mpr (show v ≠ 0 from nv))).mpr hv
  have e := (lt_div_iff₀ hp).mp h
  simpa [half,Complex.mul_re,Complex.log_re,mul_comm] using e

theorem Repeats.holomorphic (hf : Repeats r q F) (hq : 0 < q)
    (an : AnalyticOnNhd ℂ F (half r)) :
    ∀ᶠ v in 𝓝[≠] (0:ℂ), AnalyticAt ℂ (descend q F) v := by
  filter_upwards [log_small hq r,self_mem_nhdsWithin] with v hv nv
  obtain ⟨g,hg,ev,eg⟩ := local_log (x := v) nv
  have a : AnalyticAt ℂ (fun z => (q:ℂ) * g z) v := analyticAt_const.fun_mul hg
  have h : (q:ℂ) * g v ∈ half r := by rwa [ev]
  apply ((an _ h).comp_of_eq a rfl).congr
  filter_upwards [eg,a.continuousAt.eventually ((half_open r).mem_nhds h)] with z ez hz
  exact (hf.on_exp (g z) hz).symm.trans (congrArg (descend q F) ez)

end Unified.Monodromy
