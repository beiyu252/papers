import SymmetryOrder.Directional.TemporalMeter
import SymmetryOrder.Directional.ScalarTwins

noncomputable section

open Real Set

namespace SymmetryOrder.Directional.Taub

open Berger Matter.Standing
open Berger.Trace (record)

/-!
# The exact order threshold for the scalar time channel

The lower bound and the recovery identity hold on the same
physical pair, for every choice of the reference time.
-/

def comparison {J : Set ℝ} (M : Ensemble Bool J) (z : J) (G C : ℝ) :=
  ∀ s : J,
    let q := record M left right s
    let T := reported M s G
    twice (q false) = twice (q true) ∧
    Trace.third (q false) z ≠ Trace.third (q true) z ∧
    C*T true z < T false z ∧
    ∀ x, Trace.infer (q x) z = M.snap z x ∧
      Trace.total G (Trace.radius (q x) z) (q x) z = T x z

theorem optimal {G : ℝ} (hg : 0 < G) (C : ℝ) :
    ∃ (r : ℝ) (J : Set ℝ) (M : Ensemble Bool J) (h : matched M r),
      trial M ⟨0,h.2.1⟩ G r ∧ comparison M ⟨0,h.2.1⟩ G C := by
  let r := |C|+1
  have hp : 0 < r := by unfold r; positivity
  have gt : C < r^2 := by
    unfold r
    nlinarith [sq_nonneg |C|,le_abs_self C,abs_nonneg C]
  obtain ⟨J,M,h,w⟩ := two_histories hp.ne' hg
  let z : J := ⟨0,h.2.1⟩
  refine ⟨r,J,M,h,w,?_⟩
  intro s
  have gap := third_gap h hp.ne' s
  have e := w.2.2 s
  refine ⟨gap.1,gap.2.2,(mul_lt_mul_of_pos_right gt e.1).trans_eq e.2.1.symm,?_⟩
  intro x
  have eq := h.2.2.2.2 x
  simp only [Orbit.snapshot,Prod.mk.injEq] at eq
  exact (Trace.timed M left right s z distinct h.1 h.2.2.1 h.2.2.2.1 hg x
    (eq.1.trans eq.2.1.symm)).2.2

end SymmetryOrder.Directional.Taub
