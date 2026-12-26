import SymmetryOrder.Rate.Higher

noncomputable section

open Real Filter
open scoped Topology

namespace SymmetryOrder.Rate.Shape

variable {P : Type} [Motion P]

variable {ε : P} (h : small ε) {x : ℝ} (hx : 0 < sin x)
include h hx

theorem K_formula (t : ℝ) : kt ε t x = 1/R ε t x^2 - H ε t x^2 := by
  obtain ⟨_,ha,hw,_⟩ := points h t x
  exact (tangential ha hw hx 1).symm

theorem temporal_K (t : ℝ) : HasDerivAt (fun z => kt ε z x)
    (Warp.Kt (jet ε t x 1) (s ε t x)) t := by
  obtain ⟨_,ha,hw,_⟩ := points h t x
  have hr := (regular ha hw hx).2
  have a := ((hasDerivAt_const t (1:ℝ)).div
    ((first ha hw).2.pow 2) (pow_pos hr 2).ne').sub ((mixed ha hw hx).1.pow 2)
  apply HasDerivAt.congr_of_eventuallyEq _ (Eventually.of_forall (K_formula h hx))
  apply a.congr_deriv
  simp only [Pi.pow_apply,Warp.Kt,Warp.K,jet,Nat.cast_ofNat,Nat.reduceSub,pow_one]
  field_simp
  ring

theorem spatial_K (t : ℝ) : HasDerivAt (kt ε t)
    (Warp.Kx (jet ε t x 1)*X ε t x) x := by
  obtain ⟨_,ha,hw,_⟩ := points h t x
  have hr := (regular ha hw hx).2
  have er : HasDerivAt (R ε t) (Q ε t x*X ε t x) x := by
    apply (Rx ε t x).congr_deriv
    unfold Q X
    field_simp
  have a := ((hasDerivAt_const x (1:ℝ)).div
    (er.pow 2) (pow_pos hr 2).ne').sub ((mixed ha hw hx).2.pow 2)
  have ne : ∀ᶠ z in 𝓝 x, 0 < sin z :=
    (continuous_sin.continuousAt).eventually (Ioi_mem_nhds hx)
  apply HasDerivAt.congr_of_eventuallyEq _ (ne.mono fun _ hz => K_formula h hz t)
  apply a.congr_deriv
  simp only [Pi.pow_apply,Warp.Kx,Warp.K,Warp.L,jet,neg_neg,Nat.cast_ofNat,Nat.reduceSub,pow_one]
  field_simp
  ring

end SymmetryOrder.Rate.Shape
