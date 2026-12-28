import SymmetryOrder.Intrinsic.BallScale
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse
import Mathlib.MeasureTheory.Integral.IntervalIntegral.FundThmCalculus

noncomputable section

open Set MeasureTheory Real Topology Filter

namespace SymmetryOrder.Intrinsic.Spherical

/-!
# Which radial weight reproduces all marked round balls?

On a unit round three-sphere a proper shell has weight sin² a.
Its intrinsic radial derivative is cos a. The standard for the ball
comes from the angular instrument, independently of any shell rule.
-/

def shell (w : ℝ → ℝ) (a : ℝ) := 3*sin a^2*w (cos a)

def matchedBalls (w : ℝ → ℝ) :=
  ∀ a ∈ Icc (0:ℝ) π, (∫ x in (0:ℝ)..a, shell w x) = sin a^3

theorem profile (a : ℝ) :
    HasDerivAt (fun t => sin t ^ 3) (3*sin a^2*cos a) a := by
  simpa only [Nat.cast_ofNat] using (hasDerivAt_sin a).pow 3

theorem signed_shell : matchedBalls id := by
  intro a _
  have g : Continuous (shell id) := by unfold shell; fun_prop
  have h := intervalIntegral.integral_eq_sub_of_hasDerivAt
    (f := fun x => sin x^3) (f' := shell id) (fun y _ => profile y)
    (g.intervalIntegrable (0:ℝ) a)
  simpa using h

theorem shell_iff {w : ℝ → ℝ} (c : Continuous w) :
    matchedBalls w ↔ EqOn w id (Icc (-1:ℝ) 1) := by
  constructor
  · intro h
    have g : Continuous (shell w) := by unfold shell; fun_prop
    have v : EqOn w id (Ioo (-1:ℝ) 1) := by
      intro q hq
      have e := cos_arccos hq.1.le hq.2.le
      have l := arccos_pos.mpr hq.2
      have u : arccos q < π := by
        refine (arccos_le_pi _).lt_of_ne ?_
        intro j
        rw [j,cos_pi] at e
        exact hq.1.ne e
      have eq : (fun a => ∫ x in (0:ℝ)..a, shell w x) =ᶠ[𝓝 (arccos q)]
          (fun x => sin x^3) := by
        filter_upwards [Icc_mem_nhds l u] with a ha
        exact h a ha
      have s := intervalIntegral.integral_hasDerivAt_right (g.intervalIntegrable 0 (arccos q))
        (g.stronglyMeasurableAtFilter _ _) g.continuousAt
      have a := s.unique ((profile _).congr_of_eventuallyEq eq)
      have p := sin_pos_of_pos_of_lt_pi l u
      unfold shell at a
      rw [e] at a
      exact mul_left_cancel₀ (by positivity : 3*sin (arccos q)^2 ≠ 0) a
    have z := v.closure c continuous_id
    rwa [closure_Ioo (by norm_num : (-1:ℝ) ≠ 1)] at z
  intro h
  have e : shell w = shell id := by
    funext x
    rw [shell,shell,h (show cos x ∈ Icc (-1:ℝ) 1 from ⟨neg_one_le_cos _,cos_le_one _⟩)]
  intro a ha
  rw [e]
  exact signed_shell a ha

theorem obstruction {w : ℝ → ℝ} (c : Continuous w) (h : matchedBalls w) : w (-1) = -1 :=
  (shell_iff c).mp h (left_mem_Icc.mpr (by norm_num))

end SymmetryOrder.Intrinsic.Spherical
