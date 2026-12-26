import SymmetryOrder.Gravity.Return
import SymmetryOrder.Gravity.GasFromTracks

noncomputable section

open Real Set MeasureTheory

namespace SymmetryOrder.Radial.ProperRound

/-!
# An explicit whole-slice convention, with its cost

Integrate the unsigned radial variation of geometric sphere mass.
This rule counts both hemispheres with the same orientation convention.
It is an extra choice, not a universal gravitational charge.
-/

def variation (f : ℝ → ℝ) := ∫ x in (0:ℝ)..π, |deriv f x|
def rate (c x : ℝ) := 3*c*(sin x)^2*cos x

theorem slope (c x : ℝ) :
    HasDerivAt (fun y => c*(sin y)^3) (rate c x) x := by
  refine (((hasDerivAt_sin x).pow 3).const_mul c).congr_deriv ?_
  simp [rate]
  ring

theorem two_caps {c : ℝ} (hc : 0 ≤ c) :
    variation (fun y => c*(sin y)^3) = 2*c := by
  have hh : Continuous (rate c) := by unfold rate; fun_prop
  have h₁ : (∫ x in (0:ℝ)..π/2, |rate c x|) = c := by
    calc
      _ = ∫ x in (0:ℝ)..π/2, rate c x := by
        apply intervalIntegral.integral_congr
        intro x hx
        rw [uIcc_of_le (by positivity : (0:ℝ) ≤ π/2)] at hx
        apply abs_of_nonneg
        exact mul_nonneg (by positivity)
          (cos_nonneg_of_neg_pi_div_two_le_of_le (by linarith [hx.1,pi_pos]) hx.2)
      _ = c := by
        rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (fun x _ => slope c x)
          (hh.intervalIntegrable _ _)]
        simp
  have h₂ : (∫ x in π/2..π, |rate c x|) = c := by
    calc
      _ = ∫ x in π/2..π, -rate c x := by
        apply intervalIntegral.integral_congr
        intro x hx
        rw [uIcc_of_le (by linarith [pi_pos] : π/2 ≤ π)] at hx
        apply abs_of_nonpos
        exact mul_nonpos_of_nonneg_of_nonpos (by positivity)
          (cos_nonpos_of_pi_div_two_le_of_le hx.1 (by linarith [hx.2,pi_pos]))
      _ = c := by
        rw [intervalIntegral.integral_neg,
          intervalIntegral.integral_eq_sub_of_hasDerivAt (fun x _ => slope c x)
            (hh.intervalIntegrable _ _)]
        simp
  have hd : deriv (fun y => c*(sin y)^3) = rate c := funext fun y => (slope c y).deriv
  rw [variation,hd,← intervalIntegral.integral_add_adjacent_intervals
    (hh.abs.intervalIntegrable 0 (π/2)) (hh.abs.intervalIntegrable (π/2) π),h₁,h₂]
  ring

variable {G t r : ℝ} {a : ℝ → ℝ}

theorem total (hg : 0 < G) (ha : 0 < a t) :
    variation ((metric a).mass G t) = 2*(metric a).mass G t (π/2) := by
  rw [equator ha]
  have he : (metric a).mass G t = fun χ => peak G (a t) (deriv a t)*(sin χ)^3 :=
    funext fun χ => profile ha _ χ
  rw [he,two_caps (by unfold peak; positivity)]

/-- The choice can also be characterized by additivity at the equator
and the endpoint mass differences on the two monotone arcs. -/
theorem unique_under_caps (hg : 0 < G) (ha : 0 < a t) (F : ℝ → ℝ → ℝ)
    (hn : F 0 (π/2) = (metric a).mass G t (π/2) - (metric a).mass G t 0)
    (hs : F (π/2) π = (metric a).mass G t (π/2) - (metric a).mass G t π)
    (h : F 0 π = F 0 (π/2) + F (π/2) π) :
    F 0 π = variation ((metric a).mass G t) := by
  rw [h,hn,hs,total hg ha,profile ha G 0,profile ha G π,sin_zero,sin_pi]
  ring

theorem signed_zero (ha : 0 < a t) (G : ℝ) :
    (metric a).mass G t π - (metric a).mass G t 0 = 0 := by
  rw [profile ha,profile ha,sin_zero,sin_pi]
  ring

theorem gas {ι : Type*} [Fintype ι] (b : Kinetic.Gas ι)
    (hg : 0 < G) (hr : b.source a G r) (ht : b.source a G t)
    (hc : b.stable r t) (ha : a r ≤ a t) :
    let E := fun s => variation ((metric a).mass G s)
    b.invariant r t ∧ E t = 2 * b.forecast r (a t) ∧
    a r/a t * E r ≤ E t ∧ E t ≤ E r ∧ (a r = a t → E r = E t) := by
  obtain ⟨h,e,l,u,k⟩ := b.scale_law hg hr ht hc ha
  dsimp only
  rw [total hg hr.1,total hg ht.1,mul_left_comm (a r/a t)]
  exact ⟨h,congrArg (fun x => 2*x) e,by linarith,by linarith,
    fun he => congrArg (fun x => 2*x) (k he)⟩

end SymmetryOrder.Radial.ProperRound

namespace SymmetryOrder.Radial.ScalarCycle

open ProperRound

theorem variation_gap {G : ℝ} (hg : 0 < G) :
    variation (model.mass G π) - variation (model.mass G 0) = 1/(128*G) := by
  have h (x : ℝ) : variation (model.mass G x) = 2*top G x := total hg (pos x)
  rw [h,h,← mul_sub,(gap hg).2.2.1]
  ring

theorem whole_failure {G : ℝ} (hg : 0 < G) {I S : Type*} {tag : ℝ → I}
    (ht : ∀ t u, tag t = tag u) (scale : ℝ → Prop → S) :
    ¬ ∃ F : I × S → ℝ, ∀ t, variation (model.mass G t) = F (datum tag scale t) := by
  rintro ⟨F,h⟩
  have he := variation_gap hg
  rw [h,h,same ht scale,sub_self] at he
  exact (by positivity : 0 < 1/(128*G)).ne he

end SymmetryOrder.Radial.ScalarCycle
