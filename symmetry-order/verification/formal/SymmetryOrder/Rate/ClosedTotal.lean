import SymmetryOrder.Rate.Returned
import SymmetryOrder.Rate.Variation

noncomputable section

open Set Real
open scoped ENNReal

namespace SymmetryOrder.Rate

open Radial.ProperRound hiding total

/-!
# Two regular centres and a whole-slice energy

The same minimal budget that gives the mass of a monotone end
counts both hemispheres. Here it equals the integral of absolute
derivatives, rather than the signed integral.
-/

theorem two_sides {f : ℝ → ℝ} {a b c : ℝ} (hab : a ≤ b) (hbc : b ≤ c)
    (l : MonotoneOn f (Icc a b)) (r : AntitoneOn f (Icc b c))
    (ha : f a = 0) (hc : f c = 0) :
    total f (Icc a c) = ENNReal.ofReal (2*f b) := by
  have hb : 0 ≤ f b := ha ▸ l (left_mem_Icc.mpr hab) (right_mem_Icc.mpr hab) hab
  rw [← glue _ hab hbc,rising hab l,falling hbc r,ha,hc,sub_zero,
    ← ENNReal.ofReal_add hb hb,two_mul]

theorem round_profile {m : ℝ} (h : 0 ≤ m) :
    total (fun x => m*sin x^3) (Icc (0:ℝ) π) = ENNReal.ofReal (2*m) := by
  have e : 0 ≤ π/2 := by positivity
  have f : π/2 ≤ π := by linarith [pi_pos]
  have l : MonotoneOn (fun x => m*sin x^3) (Icc 0 (π/2)) := by
    intro x hx y hy hxy
    apply mul_le_mul_of_nonneg_left _ h
    exact pow_le_pow_left₀ (sin_nonneg_of_nonneg_of_le_pi hx.1 (hx.2.trans f))
      (sin_le_sin_of_le_of_le_pi_div_two (by linarith [hx.1,pi_pos]) hy.2 hxy) _
  have r : AntitoneOn (fun x => m*sin x^3) (Icc (π/2) π) := by
    intro x hx y hy hxy
    have d : sin y ≤ sin x := by
      rw [← Real.sin_pi_sub y,← Real.sin_pi_sub x]
      exact sin_le_sin_of_le_of_le_pi_div_two (by linarith [hy.2,pi_pos])
        (by linarith [hx.1]) (by linarith)
    exact mul_le_mul_of_nonneg_left
      (pow_le_pow_left₀ (sin_nonneg_of_nonneg_of_le_pi (e.trans hy.1) hy.2) d _) h
  simpa using two_sides e f l r (by simp) (by simp)

variable {A B D : Type*} [AddCommGroup A] [AddCommGroup B] [AddCommGroup D]
    [Module ℝ A] [Module ℝ B] [Module ℝ D]
    {P : Experiment A} {Q : Experiment B} {U : Experiment D}
    {G z : ℝ} {a : ℝ → ℝ} {t : ℝ}

theorem closed (L : Link P Q U) (hp : 0 < reference Q z)
    (hg : 0 < G) (ha : 0 < a t) :
    let E := total ((metric a).mass G t) (Icc 0 π)
    E = ENNReal.ofReal (wholeRead G (a t) (reference Q z) (U.even (deriv a t))) ∧
    E = ENNReal.ofReal (a t*(1+(deriv a t)^2)/G) ∧
    0 < E ∧ E < ∞ := by
  have eq := calibrated_equator L hp hg ha (standard G (a t))
  have e : (metric a).mass G t = fun x => peak G (a t) (deriv a t) * sin x^3 :=
    funext fun x => profile ha G x
  have h : Rate.total ((metric a).mass G t) (Icc 0 π) =
      ENNReal.ofReal (variation ((metric a).mass G t)) := by
    have hm : 0 ≤ peak G (a t) (deriv a t) := by unfold peak; positivity
    rw [e,round_profile hm,two_caps hm]
  dsimp only
  rw [h,← eq.2.2.1,eq.2.2.2.1]
  exact ⟨rfl,rfl,ENNReal.ofReal_pos.mpr (by positivity),ENNReal.ofReal_lt_top⟩

end SymmetryOrder.Rate
