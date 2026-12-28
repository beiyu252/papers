import SymmetryOrder.Intrinsic.Principal
import SymmetryOrder.Directional.Realization

noncomputable section

open Real Set MeasureTheory

namespace SymmetryOrder.Intrinsic.Squashed

open Directional Directional.Berger Directional.Berger.Matter
open Directional.Berger.Index
open Directional.Hopf (twist)

/-!
# The curvature and readout of a biaxial three-sphere

The spatial Riemann block is computed directly from the frame
connection. All three off-diagonal entries are checked. The two
horizontal directions have the same scale a.
-/

def spatial (a b : ℝ) :=
  Intrinsic.diagonal (twist a b^2) (twist a b^2) (4*(1/a)^2-3*twist a b^2)
def rates (U V : ℝ) := Intrinsic.diagonal U U V
def size (a b : ℝ) := 2*π^2*a^2*b
def first (a b U V : ℝ) := twist a b^2+U*V
def last (a b U : ℝ) := 4*(1/a)^2-3*twist a b^2+U^2
def value (G k a b U V : ℝ) :=
  size a b * charge G k (2*first a b U V + last a b U)
    (4/5*(first a b U V-last a b U)^2)

theorem block (a b U V : ℝ) :
    gauss (spatial a b) (rates U V) =
      Intrinsic.diagonal (first a b U V) (first a b U V) (last a b U) := by
  rw [rates,principal]
  simp [spatial,Intrinsic.diagonal,first,last,mul_comm,pow_two]

set_option maxHeartbeats 900000 in
theorem geometric {a b : ℝ} (ha : 0 < a) (hb : 0 < b) (U V u v k j : ℝ) :
    let r := curvature U V (twist a b) (2/b) u v k j
    gauss (spatial a b) (rates U V) =
      Axes.pack (r Index.Y Z Z Index.Y) (r Z X X Z) (r X Index.Y Index.Y X)
        (r Index.Y Z X Z) (r Z X Index.Y X) (r X Index.Y Z Index.Y) := by
  dsimp only
  rw [block]
  have e : 2/b * twist a b = 2*(1/a)^2 := by unfold twist; field_simp
  simp only [one_div,inv_pow] at e
  simp [Intrinsic.diagonal,curvature,Berger.directional,Berger.sum,gamma,bracket,first,last]
  congr 1 <;> linarith

theorem amount_eq (G k a b U V : ℝ) :
    amount G k (size a b) (spatial a b) (rates U V) = value G k a b U V := by
  rw [amount,block,Intrinsic.diagonal,density,pairwise,value]
  simp [trace3]
  ring_nf
  simp

theorem constraint (p : Path) (Λ t : ℝ) :
    2*first (p.a t) (p.b t) (p.U t) (p.V t) + last (p.a t) (p.b t) (p.U t) =
      Λ + p.dust Λ t + p.light t := by
  unfold first last Path.dust Berger.residual Path.x Path.y Berger.Y
  ring

theorem from_scale {p : Path} {t Λ N : ℝ} (h : p.On N Λ t) (G k : ℝ) :
    spatialLaw G k (2*π^2) N (p.a t) (p.a t) (p.b t)
      (deriv p.a t) (deriv p.a t) (deriv p.b t) (spatial (p.a t) (p.b t)) =
      value G k (p.a t) (p.b t) (p.U t) (p.V t) := by
  have a := h.ah
  have b := h.bh
  have n := h.lapse
  rw [spatialLaw,h.ha.deriv,h.hb.deriv,show N*p.U t*p.a t/(N*p.a t) = p.U t by field_simp,
    show N*p.V t*p.b t/(N*p.b t) = p.V t by field_simp,
    show 2*π^2*p.a t*p.a t*p.b t = size (p.a t) (p.b t) by unfold size; ring]
  exact amount_eq _ _ _ _ _ _

end SymmetryOrder.Intrinsic.Squashed
