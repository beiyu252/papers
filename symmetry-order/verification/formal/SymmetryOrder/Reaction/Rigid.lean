import SymmetryOrder.Reaction.PulseTensor

noncomputable section

open Real Set Topology Filter

namespace SymmetryOrder.Reaction.Pulse

/-!
# A timelike curvature-preserving orbit is impossible

A local obstruction rules out a global timelike Killing flow even
though the induced metric never changes on the whole foliation.
-/

theorem slope {T X : ℝ → ℝ} {u v a : ℝ} (p : 0 < a) (h : T 0 = 0)
    (d : HasDerivAt T u 0) (w : HasDerivAt X v 0) :
    HasDerivAt (fun s => invariant a (T s) (X s)) (3*cos (X 0)*u/a^2) 0 := by
  have l := ((d.sin.div_const 2).mul w.cos).const_add 1
  have n : a^2*lapse (T 0) (X 0) ≠ 0 := (mul_pos (by positivity) (positive _ _)).ne'
  convert (((hasDerivAt_const (0:ℝ) (6:ℝ)).div (l.const_mul (a^2)) n).const_sub (12/a^2))
    using 1
  simp only [Pi.mul_apply,h,sin_zero,cos_zero,zero_div,zero_mul,add_zero]
  field_simp
  ring

theorem changing {T X : ℝ → ℝ} {u v a : ℝ} (p : 0 < a) (h : T 0 = 0)
    (q : X 0 ∈ Ioo 0 π) (d : HasDerivAt T u 0) (w : HasDerivAt X v 0)
    (j : ℝ → ℝ) :
    HasDerivAt (fun s => (patch a (T s) (X s) (j s)).scalar)
      (3*cos (X 0)*u/a^2) 0 := by
  apply (slope p h d w).congr_of_eventuallyEq
  filter_upwards [w.continuousAt.eventually (isOpen_Ioo.mem_nhds q)] with s hs
  exact (equations p hs (T s) (j s)).2.1

def timelike (N a u v angularSq : ℝ) :=
  0 ≤ angularSq ∧ a^2*v^2 + angularSq < N^2*u^2

theorem obstruction {T X : ℝ → ℝ} {u v a ω : ℝ} (p : 0 < a) (h : T 0 = 0)
    (x : X 0 = π/3) (d : HasDerivAt T u 0) (w : HasDerivAt X v 0)
    (j : ℝ → ℝ) (l : timelike (lapse (T 0) (X 0)) a u v ω) (b : ℝ) :
    ¬ (∀ᶠ s in 𝓝 (0:ℝ), (patch a (T s) (X s) (j s)).scalar = b) := by
  have q : X 0 ∈ Ioo 0 π := by rw [x]; constructor <;> linarith [pi_pos]
  have u' : u ≠ 0 := by
    rintro rfl
    obtain ⟨s,t⟩ := l
    nlinarith [sq_nonneg (a*v)]
  intro f
  have y := (changing p h q d w j).unique ((hasDerivAt_const (0:ℝ) b).congr_of_eventuallyEq f)
  rw [x,cos_pi_div_three] at y
  exact (div_ne_zero (mul_ne_zero (by norm_num) u') (by positivity)) y

end SymmetryOrder.Reaction.Pulse
