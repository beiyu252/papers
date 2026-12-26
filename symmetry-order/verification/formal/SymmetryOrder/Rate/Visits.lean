import SymmetryOrder.Rate.UniformBands
import SymmetryOrder.Rate.Shape

noncomputable section

open Real Set
open scoped ENNReal

namespace SymmetryOrder.Rate.Shape.Sharp

/-!
# The four marked visits to the same unit round metric
-/

namespace Rod

variable (w : Rod)

def visit (t v s : ℝ) :=
  scale w t = 1 ∧ f w t = 0 ∧ speed w t = v ∧ fp w t = s

theorem sample {t v s : ℝ} (h : sin t = 0) (hv : 2*w.ε*w.envelope t = v)
    (hs : w.ε*(cos t*M t) = s) : w.visit t v s := by
  have hd := (derivatives w t).1.deriv
  unfold visit
  change scale w t = _ ∧ f w t = _ ∧ deriv (scale w) t = _ ∧ _
  rw [hd]
  change w.a t = _ ∧ w.b t = _ ∧ w.a₁ t = _ ∧ w.b₁ t = _
  simp only [a,b,a₁,b₁,sin_two_mul,cos_two_mul',cos_sq',h]
  refine ⟨by ring,by ring,?_,?_⟩
  · rw [← hv]; ring
  · rw [← hs]; ring

theorem visits :
    w.visit 0 (2*w.ε) w.ε ∧ w.visit π (2*w.ε) (-w.ε) ∧
    w.visit (2*π) ((2+w.L)*w.ε) 0 ∧ w.visit (3*π) ((2-w.L)*w.ε) 0 := by
  have h : 3*π = 2*π+π := by ring
  have e : sin (3*π) = 0 := by rw [h,sin_add,sin_pi,sin_two_pi]; ring
  have c : cos (3*π) = -1 := by rw [h,cos_add,cos_pi,cos_two_pi,sin_pi]; ring
  refine ⟨w.sample sin_zero ?_ ?_,w.sample sin_pi ?_ ?_,w.sample sin_two_pi ?_ ?_,
    w.sample e ?_ ?_⟩
  all_goals
    simp only [envelope,J,M,zero_div,sin_zero,cos_zero,sin_pi,cos_pi,
      sin_pi_div_two,cos_pi_div_two,show 2*π/2 = π by ring,
      show 3*π/2=π+π/2 by ring,cos_two_pi,c,
      sin_add,cos_add]
    ring

theorem room {t v s : ℝ} (u : w.visit t v s) :
    X w t = fun _ => (1:ℝ) := by
  funext x
  simp [X,W,u.1,u.2.1]

theorem radius {t v s : ℝ} (u : w.visit t v s) :
    R w t = Real.sin := by
  funext x
  simp [R,W,u.1,u.2.1]

end Rod

end SymmetryOrder.Rate.Shape.Sharp
