import SymmetryOrder.Intrinsic.GainMass

noncomputable section

open Set Real

namespace SymmetryOrder.Intrinsic.Spherical.Radio

open Prediction Rate Directional Body

/-!
# The exact role of conservation in a one-report mass protocol

Simultaneous gains cancel their own reference. A single symmetry
report and a stored reference give the same squared mass exactly
when the current sum equals that reference. Loss of contrast has a
separately measurable effect on the squared estimate.
-/

variable {V : Type*} [AddCommGroup V] [Module ℝ V] (B : Experiment V)

def other (j : Jet) := ord B j.speeds (counter j.spatial 0)

variable (b : 0 < B.I)
include b

theorem simultaneous (j : Jet) (v : Tidal.emptyOrbit j) :
    0 < send B j ∧ other B j / send B j = 9/5*j.round^2 := by
  have e : send B j + other B j = B.I := Intrinsic.sum B _ _
  have p := (Intrinsic.predictions B j.spatial j.speeds 0).1
  rw [(Tidal.spread_eq v).1,(Tidal.spread_eq v).2] at p
  have h : 0 < send B j := by
    rw [send,p]
    positivity
  refine ⟨h,?_⟩
  have r := ratio B b (Intrinsic.sum B) j v
  rw [squared,← e,add_div,div_self h.ne'] at r
  linarith

variable {G : ℝ} (g : 0 < G) (P : Line) {A : ℝ → ℝ} (h : P.interior A)
    {L x : ℝ} (v : P.surrounding L) (a : L < x)
include g h v a

theorem scale :
    (P.R x)^6 * (other B (P.J x) / send B (P.J x)) =
      (36/5)*G^2*(P.entire A G)^2 := by
  obtain ⟨r,l⟩ := (h.2.1 x (v.1.trans a)).2.1
  have w : P.entire A G = (P.R x)^3*(P.J x).round/(2*G) :=
    (P.total h v g a).trans ((P.J x).form r l G)
  rw [(simultaneous B b _ (v.2 x a)).2,w]
  field_simp
  ring

theorem discrepancy (i : ℝ) :
    (P.R x)^6 * squared i (send B (P.J x)) - (36/5)*G^2*(P.entire A G)^2 =
      (P.R x)^6 * ((i-B.I)/send B (P.J x)) := by
  have p := (simultaneous B b _ (v.2 x a)).1
  have e : send B (P.J x) + other B (P.J x) = B.I := Intrinsic.sum B _ _
  rw [← scale B b g P h v a,squared,← e]
  field_simp
  ring

theorem reference_test (i : ℝ) :
    (P.R x)^6 * squared i (send B (P.J x)) = (36/5)*G^2*(P.entire A G)^2 ↔
      i = B.I := by
  have r := (h.2.1 x (v.1.trans a)).2.1.1
  have p := (simultaneous B b _ (v.2 x a)).1
  rw [← sub_eq_zero,discrepancy B b g P h v a,mul_eq_zero,div_eq_zero_iff,
    sub_eq_zero]
  simp [r.ne',p.ne']

end SymmetryOrder.Intrinsic.Spherical.Radio
