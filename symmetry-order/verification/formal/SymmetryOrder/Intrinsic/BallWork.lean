import SymmetryOrder.Intrinsic.Einstein
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.Deriv.Inv

noncomputable section

namespace SymmetryOrder.Intrinsic.Spherical.Jet

open Directional.Berger Index

/-!
# Time and radial derivatives of the calibrated sphere signal

The two local identities retain the off-diagonal terms. They are
computed from jets and the curvature contraction. No boundary
condition, field equation or energy balance is a premise.
-/

variable (p : Jet)

def dT := -2*p.u*p.l + 2*p.u*p.Tu - 2*p.b*p.Tb
def dX := -2*p.b*p.l + 2*p.u*p.Xu - 2*p.b*p.Xb

theorem time :
    3*p.u*p.round + p.dT = p.b*p.einstein T X - p.u*p.einstein X X := by
  rw [p.tensor]
  simp only [block,round,dT,timeSphere,transport]
  ring

theorem radial_eq :
    3*p.b*p.round + p.dX = p.b*p.einstein T T - p.u*p.einstein X T := by
  rw [p.tensor]
  simp only [block,round,dX,cross,momentum]
  ring

def mass (G R U q : ℝ) := R * (1+U^2-q^2)/(2*G)
def read (G : ℝ) (R u b : ℝ → ℝ) (s : ℝ) := mass G (R s) (R s*u s) (R s*b s)

theorem form {R : ℝ} (h : 0 < R) (l : p.l = 1/R^2) (G : ℝ) :
    mass G R (R*p.u) (R*p.b) = R^3*p.round/(2*G) := by
  rw [mass,round,l]
  congr 1
  field_simp

variable {R u b : ℝ → ℝ} {s : ℝ}

theorem differentiate {d du db : ℝ}
    (r : HasDerivAt R (d*R s) s) (x : HasDerivAt u du s) (y : HasDerivAt b db s)
    (G : ℝ) :
    HasDerivAt (read G R u b)
      (R s * (d*(1+(R s*u s)^2-(R s*b s)^2) +
        2*R s^2*(u s*(d*u s+du)-b s*(d*b s+db)))/(2*G)) s := by
  have e := (r.mul ((((r.mul x).pow 2).const_add 1).sub ((r.mul y).pow 2))).div_const (2*G)
  convert e using 1
  simp only [Pi.sub_apply,Pi.mul_apply,Pi.pow_apply,Nat.cast_ofNat]
  ring

variable (h : 0 < R s) (l : p.l = 1/R s^2) (a : u s = p.u) (c : b s = p.b)
include h l a c

theorem temporal_deriv (r : HasDerivAt R (p.u*R s) s)
    (x : HasDerivAt u p.Tu s) (y : HasDerivAt b p.Tb s) (G : ℝ) :
    HasDerivAt (read G R u b)
      (R s^3*(p.b*p.einstein T X-p.u*p.einstein X X)/(2*G)) s := by
  rw [← p.time]
  convert differentiate r x y G using 1
  rw [a,c,round,dT,l]
  congr 1
  field_simp
  ring

theorem radial_deriv (r : HasDerivAt R (p.b*R s) s)
    (x : HasDerivAt u p.Xu s) (y : HasDerivAt b p.Xb s) (G : ℝ) :
    HasDerivAt (read G R u b)
      (R s^3*(p.b*p.einstein T T-p.u*p.einstein X T)/(2*G)) s := by
  rw [← p.radial_eq]
  convert differentiate r x y G using 1
  rw [a,c,round,dX,l]
  congr 1
  field_simp
  ring

end SymmetryOrder.Intrinsic.Spherical.Jet
