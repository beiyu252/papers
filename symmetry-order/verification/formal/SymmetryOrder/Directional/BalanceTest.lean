import SymmetryOrder.Directional.Power
import Mathlib.Analysis.Calculus.Deriv.Abs
import Mathlib.Analysis.Calculus.MeanValue

noncomputable section

open Real Set Filter Topology
open scoped Interval ENNReal

namespace SymmetryOrder.Directional.Berger.Output

open Hopf

/-!
# A criterion for constancy of the measured magnitude

Constancy includes intervals on which the signed signal vanishes.
At such a zero no division by the signal is permissible.
-/

theorem off_zero {f : ℝ → ℝ} {s r : ℝ} (d : HasDerivAt f r s) (ne : f s ≠ 0) :
    HasDerivAt (fun t => |f t|) (if 0 < f s then r else -r) s := by
  rcases ne.lt_or_gt with hn | hp
  · rw [if_neg hn.not_gt]
    exact (hasDerivAt_abs_neg hn).comp s d |>.congr_deriv (neg_one_mul _)
  rw [if_pos hp]
  exact (hasDerivAt_abs_pos hp).comp s d |>.congr_deriv (one_mul _)

theorem flat {f : ℝ → ℝ} {s r : ℝ} (d : HasDerivAt f r s)
    (h : ∀ᶠ t in 𝓝 s, |f t| = |f s|) : r = 0 := by
  have hd : HasDerivAt (fun t => |f t|) 0 s :=
    (hasDerivAt_const _ _).congr_of_eventuallyEq h
  by_cases hz : f s = 0
  · by_contra ne
    exact cusp hz d ne hd.differentiableAt
  have e := (off_zero d hz).unique hd
  split at e
  · exact e
  exact neg_eq_zero.mp e

theorem criterion {f c g : ℝ → ℝ} {J : Set ℝ} (op : IsOpen J) (con : OrdConnected J)
    (laws : ∀ s ∈ J, 0 < c s ∧ HasDerivAt f (c s*g s) s) :
    (∀ s ∈ J, ∀ t ∈ J, |f s| = |f t|) ↔ ∀ t ∈ J, g t = 0 := by
  constructor
  · intro same t ht
    have e := flat (laws t ht).2 ((eventually_mem_set.mpr (op.mem_nhds ht)).mono
      fun s hs => same s hs t ht)
    exact (mul_eq_zero.mp e).resolve_left (laws t ht).1.ne'
  intro zero s hs t ht
  have df : DifferentiableOn ℝ f J := fun u hu =>
    (laws u hu).2.differentiableAt.differentiableWithinAt
  have dz : J.EqOn (deriv f) 0 := by
    intro u hu
    rw [(laws u hu).2.deriv,zero u hu,mul_zero]
    rfl
  rw [op.is_const_of_deriv_eq_zero con.isPreconnected df dz hs ht]

def source (p : Matter.Path) (Λ t : ℝ) :=
  power (p.y t) (p.U t) (p.V t) Λ (p.dust Λ t) (p.light t)

theorem test {G : ℝ} (hg : 0 < G) (p : Matter.Path) {N : ℝ → ℝ} {Λ : ℝ}
    {J : Set ℝ} (op : IsOpen J) (con : OrdConnected J) (field : ∀ s ∈ J, p.On (N s) Λ s) :
    (∀ s ∈ J, ∀ t ∈ J,
      reading G p.a p.b p.U p.V s = reading G p.a p.b p.U p.V t) ↔
      ∀ t ∈ J, source p Λ t = 0 := by
  rw [absolute hg]
  exact criterion (c := fun t => N t * factor G p.a p.b t) op con fun s hs =>
    ⟨mul_pos (field s hs).lapse (positive hg (field s hs).ah (field s hs).bh),
      coupled G (field s hs)⟩

end SymmetryOrder.Directional.Berger.Output
