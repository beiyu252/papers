import SymmetryOrder.Reaction.Planes
import SymmetryOrder.Reaction.Vision

noncomputable section

open Real

namespace SymmetryOrder.Reaction.Cell

open FrameTest

/-!
# An algebraic test on the four coefficients of the device
-/

def rankTest (D : Coupling) (y : Tri) :=
  responsive D y ∨ det D.first.v D.second.v D.third.v ≠ 0

def blind (D : Coupling) (y r : Tri) :=
  inner3 (K D y).v r = 0 ∧ slopes D r = 0 ∧ slopes D (turn (K D y).v r) = 0

variable {D : Coupling} {y r : Tri}

theorem axes_off (h : ¬ responsive D y) :
    let k := (K D y).v
    wedge D.first.v k = 0 ∧ wedge D.second.v k = 0 ∧ wedge D.third.v k = 0 := by
  unfold responsive at h
  push Not at h
  exact ⟨by simpa [arm] using h (1,0,0),
    by simpa [arm] using h (0,1,0),by simpa [arm] using h (0,0,1)⟩

theorem missing_spin (h : ¬ rankTest D y) :
    ∃ u, u ≠ 0 ∧ blind D y u := by
  rw [rankTest,not_or,not_not] at h
  let k := (K D y).v
  obtain ⟨a,b,c⟩ := axes_off h.1
  have z (u : Tri) : slopes D (turn (K D y).v u) = 0 := by
    have e (t : Tri) (p : wedge t (K D y).v = 0) :
        inner3 t (turn (K D y).v u) = 0 := by
      have w := orientation (K D y).v t u
      rw [p,show inner3 0 u = 0 by simp [inner3]] at w
      linarith
    rw [slopes,e _ a,e _ b,e _ c]
    rfl
  by_cases e : k = 0
  · obtain ⟨u,p,w⟩ := missing h.2
    exact ⟨u,p,by change inner3 k u = 0; simp [e,inner3],w,z u⟩
  obtain ⟨u,p,w⟩ := side k e
  exact ⟨u,p,w _ (own k k).1,by rw [slopes,w _ a,w _ b,w _ c]; rfl,z u⟩

theorem rescale (b : blind D y r) (f : ℝ) : blind D y (f • r) := by
  have h (z : Tri) : inner3 z (f • r) = f * inner3 z r := by simp [inner3]; ring
  have v (p : Tri) : slopes D (f • p) = f • slopes D p := by
    ext <;> simp [slopes,inner3] <;> ring
  have w (p : Tri) : turn p (f • r) = f • turn p r := by
    ext <;> simp [turn,wedge] <;> ring
  simp only [blind,h,b.1,w,v,b.2.1,b.2.2,smul_zero,mul_zero,and_self]

theorem antipodes (h : ¬ rankTest D y) :
    ∃ u, norm2 u = 1 ∧ blind D y u ∧ blind D y (-u) ∧ u ≠ -u := by
  obtain ⟨r,p,w⟩ := missing_spin h
  have n := lt_of_le_of_ne (positive_sq r) (Ne.symm (mt (zero_test r).mp p))
  let u := (√(norm2 r))⁻¹ • r
  have s : norm2 u = 1 := by
    have f (b : ℝ) : norm2 (b • r) = b^2 * norm2 r := by simp [norm2,inner3]; ring
    unfold u
    rw [f,inv_pow,sq_sqrt n.le,inv_mul_cancel₀ n.ne']
  have g : blind D y u := rescale w _
  refine ⟨u,s,g,by simpa using rescale g (-1),?_⟩
  intro e
  have v : (2:ℝ) • u = 0 := by rw [two_smul]; exact add_eq_zero_iff_eq_neg.mpr e
  have f := (smul_eq_zero.mp v).resolve_left (by norm_num)
  rw [(zero_test _).mpr f] at s
  norm_num at s

end SymmetryOrder.Reaction.Cell
