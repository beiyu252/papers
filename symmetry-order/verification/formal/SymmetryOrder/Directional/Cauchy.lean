import SymmetryOrder.Directional.Tube

noncomputable section

open Set
open scoped Interval

namespace SymmetryOrder.Directional.Response

variable {X : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]
    {s t : ℝ}

/-!
# Two trajectories with the same clock, smooth internal law and ports

No uniform Lipschitz constant, isometry, symplectic structure or
global evolution map is included in the hypotheses.
-/

theorem cauchy {x y : ℝ → X} {F : X → X} {N : ℝ → ℝ} {input : ℝ → X}
    (hf : ContDiff ℝ 1 F) (hn : ContinuousOn N [[s,t]])
    (hx : ∀ u ∈ [[s,t]], HasDerivAt x (N u • F (x u) + input u) u)
    (hy : ∀ u ∈ [[s,t]], HasDerivAt y (N u • F (y u) + input u) u)
    (eq : x s = y s) : x t = y t := by
  obtain ⟨C,hc,h⟩ := tube hf
    (x := x) (fun u hu => (hx u hu).continuousAt.continuousWithinAt)
    (y := y) (fun u hu => (hy u hu).continuousAt.continuousWithinAt) hn
  apply sub_eq_zero.mp
  apply silent_curve (z := fun u => x u-y u) hc _ (sub_eq_zero.mpr eq)
  intro u hu
  refine ⟨_,(hx u hu).fun_sub (hy u hu),?_⟩
  rw [add_sub_add_right_eq_sub,← smul_sub]
  exact h u hu

end SymmetryOrder.Directional.Response
