import SymmetryOrder.Rate.SectionalRates

noncomputable section

open Real Filter
open scoped Topology

namespace SymmetryOrder.Rate.Shape

variable {P : Type} [Motion P]

/-!
# Differentiate stress components rather than assume their balance
-/

variable {ε : P} {x : ℝ} (h : small ε) (hx : 0 < sin x)
include h hx

theorem time_density (t : ℝ) :
    HasDerivAt (fun z => density ε z x)
      (Warp.densityT (jet ε t x 1) (-2*s ε t x) (s ε t x) (Ds ε t x)) t := by
  obtain ⟨_,ha,hw,_⟩ := points h t x
  obtain ⟨da,db⟩ := acceleration ha hw
  apply ((((temporal_K h hx t).add ((temporal_L h t x hx).const_mul 2)).add
    ((da.const_mul 2).mul db)).add (db.pow 2)).congr_deriv
  simp only [Warp.densityT,jet,Nat.cast_ofNat,Nat.reduceSub,pow_one]
  ring

theorem space_pressure (t : ℝ) :
    HasDerivAt (firstP ε t)
      (Warp.pressureX (jet ε t x 1) (s ε t x) (Dv ε t x) * X ε t x) x := by
  obtain ⟨_,ha,hw,_⟩ := points h t x
  have db := (gradients ha hw).2
  apply (((spatial_K h hx t).neg.sub (db.pow 2)).sub
    ((spatial_v h t x).const_mul 2)).congr_deriv
  simp only [Warp.pressureX,jet,Nat.cast_ofNat,Nat.reduceSub,pow_one]
  ring

theorem time_flux (t : ℝ) :
    HasDerivAt (fun z => j ε z x) (Warp.fluxT (jet ε t x 1) (s ε t x) (Dv ε t x)) t := by
  obtain ⟨_,ha,hw,_⟩ := points h t x
  obtain ⟨da,db⟩ := acceleration ha hw
  have e := ((((da.sub db).mul (mixed ha hw hx).1).sub (temporal_s h t x)).const_mul 2)
  apply HasDerivAt.congr_of_eventuallyEq _ (Eventually.of_forall (fun r =>
    (momentum (points h r x).2.1 (points h r x).2.2.1 hx 1).symm))
  apply e.congr_deriv
  simp only [Warp.fluxT,jet,Pi.sub_apply]
  ring

theorem space_flux (t : ℝ) :
    HasDerivAt (j ε t)
      (Warp.fluxX (jet ε t x 1) (-2*s ε t x) (s ε t x) (Ds ε t x)*X ε t x) x := by
  obtain ⟨_,ha,hw,_⟩ := points h t x
  obtain ⟨da,db⟩ := gradients ha hw
  have e := ((((da.sub db).mul (mixed ha hw hx).2).sub (spatial_s h t x)).const_mul 2)
  have ne : ∀ᶠ z in 𝓝 x, 0 < sin z := continuous_sin.continuousAt.eventually (Ioi_mem_nhds hx)
  apply HasDerivAt.congr_of_eventuallyEq _ (ne.mono fun r hr =>
    (momentum (points h t r).2.1 (points h t r).2.2.1 hr 1).symm)
  apply e.congr_deriv
  simp only [Warp.fluxX,Warp.L,jet,Pi.sub_apply]
  ring

end SymmetryOrder.Rate.Shape
