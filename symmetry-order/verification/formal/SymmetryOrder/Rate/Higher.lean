import SymmetryOrder.Rate.Source
import SymmetryOrder.Rate.Rates

noncomputable section

open Real Filter
open scoped Topology

namespace SymmetryOrder.Rate.Shape

variable {P : Type} [Motion P]

/-!
# Third derivatives needed by the two independent field equations

The possibly singular frame is only used where 0 < sin χ.
The polar limits are handled by regular coefficients.
-/

def H (ε : P) (t x : ℝ) := Q ε t x / R ε t x
def Ds (ε : P) (t x : ℝ) := 2*fp ε t*(cos x^2-sin x^2)/scale ε t/X ε t x
def Dv (ε : P) (t x : ℝ) := 2*D ε t*s ε t x+2*fpp ε t*sin x*cos x/scale ε t

variable {ε : P} (h : small ε)
include h

theorem spatial_s (t x : ℝ) : HasDerivAt (s ε t) (Ds ε t x*X ε t x) x := by
  have hw := points h t x
  have hX : 0 < X ε t x := div_pos hw.2.1 (pow_pos hw.2.2.1 2)
  apply ((((hasDerivAt_sin x).const_mul (2*fp ε t)).mul
    (hasDerivAt_cos x)).div_const (scale ε t)).congr_deriv
  rw [Ds,div_mul_cancel₀ _ hX.ne']
  ring

theorem spatial_v (t x : ℝ) : HasDerivAt (v ε t) (Dv ε t x*X ε t x) x := by
  obtain ⟨_,ha,hw,_⟩ := points h t x
  have hc : HasDerivAt (c ε t) (s ε t x*X ε t x) x := by
    exact ((gradients ha hw).2.sub_const (D ε t)).congr_of_eventuallyEq
      (Eventually.of_forall fun z => (add_sub_cancel_left (D ε t) (c ε t z)).symm)
  have hg : HasDerivAt (g ε t) (2*fpp ε t*sin x*cos x/scale ε t*X ε t x) x := by
    apply ((((hasDerivAt_sin x).pow 2).const_mul (fpp ε t)).div (Wx ε t x) hw.ne').congr_deriv
    norm_num
    rw [X]
    field_simp
    unfold W
    ring
  apply (((hc.const_mul (2*D ε t)).const_add (E ε t)).add hg).congr_deriv
  unfold Dv
  ring

theorem temporal_s (t x : ℝ) :
    HasDerivAt (fun z => s ε z x) (Warp.st (jet ε t x 1) (s ε t x) (Dv ε t x)) t := by
  have ha := (points h t x).2.1
  have d := derivatives ε t
  apply (((((d.2.2.2.const_mul 2).mul_const (sin x)).mul_const
    (cos x))).div d.1 ha.ne').congr_deriv
  simp only [Warp.st,jet,Dv,α,β,D,s]
  field_simp
  ring

theorem temporal_L (t x : ℝ) (hx : 0 < sin x) :
    HasDerivAt (fun z => kr ε z x)
      (Warp.Lt (jet ε t x 1) (-2*s ε t x) (s ε t x) (Ds ε t x)) t := by
  obtain ⟨_,ha,hw,_⟩ := points h t x
  have df := (derivatives ε t).2.2.1
  have dy := df.mul_const (sin x^2)
  have db := ((Wt ε t x).pow 2).mul ((dy.const_mul 3).const_add 1)
  have dk := (Wt ε t x).mul ((dy.const_mul 9).const_add 5)
  have dm := ((df.const_mul 2).mul_const (cos x^2)).mul dk
  apply (((Wt ε t x).mul (db.sub dm)).div
    ((derivatives ε t).1.pow 2) (pow_pos ha _).ne').congr_deriv
  simp only [Pi.mul_apply,Pi.pow_apply,Pi.sub_apply,Warp.Lt,Warp.L,jet,neg_neg,
    Nat.cast_ofNat,Nat.reduceSub,pow_one,α,c,D,kr,s,Ds,X,R,Q,y,B,Bp]
  field_simp
  unfold W
  ring

end SymmetryOrder.Rate.Shape
