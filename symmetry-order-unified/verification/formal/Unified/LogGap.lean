import Unified.Dilution
import Mathlib.Analysis.Calculus.MeanValue

/-! A strict equality test for entropy as a function of the shifted
characteristic polynomial. No simplicity or full-rank hypothesis. -/
noncomputable section
namespace Unified.Hybrid
open Finset Filter Topology

theorem log_gap {x y z a b : ℝ} (hx : 0 < x) (hy : 0 < y)
    (ha : 0 < a) (hb : 0 < b) (ab : a+b = 1) (hz : z = a*x+b*y) :
    0 ≤ Real.log z - a*Real.log x - b*Real.log y ∧
    (Real.log z - a*Real.log x - b*Real.log y = 0 → x = y) := by
  by_cases eq : x = y
  · subst y
    have h : z = x := by rw [hz,← add_mul,ab,one_mul]
    rw [h]
    exact ⟨by linarith [congrArg (fun r => r * Real.log x) ab],fun _ => rfl⟩
  have p : 0 < z := hz.symm ▸ add_pos (mul_pos ha hx) (mul_pos hb hy)
  have nz : x/z ≠ 1 := by
    intro h
    rw [div_eq_one_iff_eq p.ne'] at h
    apply eq
    apply mul_left_cancel₀ hb.ne'
    linarith [congrArg (fun r => r*x) ab]
  have u := Real.log_lt_sub_one_of_pos (div_pos hx p) nz
  have v := Real.log_le_sub_one_of_pos (div_pos hy p)
  rw [Real.log_div hx.ne' p.ne'] at u
  rw [Real.log_div hy.ne' p.ne'] at v
  have m : a*(x/z)+b*(y/z)=1 := by
    rw [← mul_div_assoc,← mul_div_assoc,← add_div,← hz,div_self p.ne']
  have g : 0 < Real.log z - a*Real.log x - b*Real.log y := by
    linarith [mul_lt_mul_of_pos_left u ha,mul_le_mul_of_nonneg_left v hb.le,
      congrArg (fun r => r * Real.log z) ab]
  exact ⟨g.le,fun h => (g.ne' h).elim⟩

theorem quotient_rigidity {F D : ℝ → ℝ} {v : ℝ} (hv : 0 < v)
    (c : Continuous F) (h0 : F 0 = 0) (h1 : F v = 0) (d0 : HasDerivAt F 0 0)
    (d : ∀ x ∈ Set.Ioo 0 v, HasDerivAt F (D x) x)
    (sgn : ∀ x ∈ Set.Ioo 0 v, 0 ≤ F x - x*D x) :
    ∀ x ∈ Set.Ioo 0 v, F x - x*D x = 0 := by
  let H (t : ℝ) := F t / t
  have ch : Continuous H := by
    rw [continuous_iff_continuousAt]
    intro x
    by_cases e : x = 0
    · subst x
      apply continuousWithinAt_compl_self.mp
      change Tendsto H (𝓝[≠] 0) (𝓝 (F 0/0))
      simpa [H,h0,div_eq_mul_inv,mul_comm] using d0.tendsto_slope_zero
    · exact c.continuousAt.div continuousAt_id e
  have dh (x : ℝ) (hx : x ∈ Set.Ioo 0 v) :
      HasDerivAt H ((D x*x-F x)/x^2) x := by
    simpa only [mul_one,H] using (d x hx).fun_div (hasDerivAt_id' x) hx.1.ne'
  have mono : AntitoneOn H (Set.Icc 0 v) := by
    apply antitoneOn_of_deriv_nonpos (convex_Icc _ _) ch.continuousOn
    · rw [interior_Icc]
      exact fun x hx => (dh x hx).differentiableAt.differentiableWithinAt
    · rw [interior_Icc]
      intro x hx
      rw [(dh x hx).deriv]
      exact div_nonpos_of_nonpos_of_nonneg (by linarith [sgn x hx]) (sq_nonneg _)
  have zero (x : ℝ) (hx : x ∈ Set.Ioo 0 v) : H x = 0 := by
    have h : x ∈ Set.Icc 0 v := ⟨hx.1.le,hx.2.le⟩
    have a := mono (Set.left_mem_Icc.mpr hv.le) h hx.1.le
    have b := mono h (Set.right_mem_Icc.mpr hv.le) hx.2.le
    simpa [H,h1] using (le_antisymm a (by simpa [H,h1] using b))
  intro x hx
  have z := (dh x hx).congr_of_eventuallyEq (f₁:=fun _ => 0)
    (eventually_of_mem (isOpen_Ioo.mem_nhds hx) (fun t ht => (zero t ht).symm))
  have h := z.unique (hasDerivAt_const x 0)
  have e := (div_eq_zero_iff.mp h).resolve_right (pow_ne_zero _ hx.1.ne')
  linarith

end Unified.Hybrid
