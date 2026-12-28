import SymmetryOrder.Reaction.SmoothLevels

noncomputable section

open Real
open scoped ContDiff

namespace SymmetryOrder.Reaction.Spectrum

open Intrinsic.Delay

/-!
# Strictly increasing levels and a pressure bound in both sectors

For positive u, four times the square of 1+u/2 bounds
1+u+u^2. This controls both the switch and its derivative.
-/

theorem growth {u : ℝ} (h : 0 < u) :
    exp (-u)*(1+u+u^2) ≤ 4 := by
  rw [exp_neg,inv_mul_le_iff₀ (exp_pos _)]
  have q := add_one_le_exp (u/2)
  have w : (u/2+1)^2 ≤ exp (u/2)^2 :=
    pow_le_pow_left₀ (by positivity) q 2
  rw [sq (exp _),← exp_add,show u/2+u/2 = u by ring] at w
  nlinarith

theorem slope (j : Bool) (a : ℝ) :
    0 ≤ deriv (cut j) a ∧ cut j a+a*deriv (cut j) a ≤ 4 := by
  rcases le_or_gt a 1 with h|h
  · have p := prior j h
    rw [p.2.2.2,p.1]
    norm_num
  cases j
  · simp [cut,off]
  · have v := sub_pos.mpr h
    have d := (d_gate (a-1)).comp a ((hasDerivAt_id' a).sub_const 1)
    have z : deriv (cut true) a = (a-1)⁻¹^2 * expNegInvGlue (a-1) := by
      change deriv (expNegInvGlue ∘ fun t => t-1) a = _
      rw [d.deriv,gates,mul_one]
    rw [z]
    simp only [cut,if_true,expNegInvGlue,if_neg v.not_ge]
    refine ⟨by positivity,?_⟩
    apply le_trans _ (growth (inv_pos.mpr v))
    exact le_of_eq (by field_simp; ring)

theorem formula (j : Bool) (a : ℝ) :
    deriv (curve j) a = 1-(cut j a+a*deriv (cut j) a)/5 := by
  have p := (smooth_cut j).differentiable (by simp) a
  have d := (hasDerivAt_id' a).mul ((p.hasDerivAt.div_const 5).const_sub 1)
  change deriv ((fun x : ℝ => x) * fun x => 1-cut j x/5) a = _
  rw [d.deriv]
  ring

theorem increasing (j : Bool) {a : ℝ} (h : 0 < a) :
    0 < deriv (curve j) a ∧ a*deriv (curve j) a ≤ curve j a := by
  obtain ⟨p,q⟩ := slope j a
  rw [formula,curve]
  exact ⟨by linarith,mul_le_mul_of_nonneg_left (by nlinarith) h.le⟩

theorem pressure (j : Bool) {a : ℝ} (h : 0 < a) {r : Tri} (p : ball r) :
    let ρ := (density (curve j) a).mean r
    let w := (stress (curve j) a).mean r
    (-ρ/3 ≤ w ∧ w < 0) := by
  obtain ⟨f,g⟩ := increasing j h
  have b : 0 < 3+r.2.2 := by linarith [(abs_le.mp (bounds p).2.2).1]
  dsimp only
  rw [(values _ _ _).1,(values _ _ _).2.1]
  constructor
  · field_simp
    nlinarith [mul_le_mul_of_nonneg_right g b.le]
  · exact div_neg_of_neg_of_pos (neg_neg_of_pos (by positivity)) (by positivity)

end SymmetryOrder.Reaction.Spectrum
