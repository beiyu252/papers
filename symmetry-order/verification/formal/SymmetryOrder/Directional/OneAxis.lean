import SymmetryOrder.Directional.Einstein
import SymmetryOrder.Directional.HopfSweep
import SymmetryOrder.Directional.Gains

noncomputable section

open Real Filter Set Topology
open scoped ENNReal

namespace SymmetryOrder.Directional.Hopf

open Rate Rate.Directions

open Berger

/-!
# A single horizontal measurement on an LRS vacuum slice

This special reduction uses the Einstein constraint. No division by
the horizontal speed is required. It therefore includes turning points.
-/

def gravity (G Λ a b w : ℝ) :=
  peak a b ^ 3/(2*G) * |Λ - 4*(1/a)^2 + 3*twist a b^2 - w|

theorem eliminate {x y U V Λ : ℝ} (h : Berger.residual x y U V Λ = 0) :
    2*psi y U V = Λ - 4*x^2 + 3*y^2 - U^2 := by
  unfold Berger.residual at h
  unfold psi
  linarith

theorem single {a b U V : ℝ → ℝ} {N Λ s : ℝ} (h : At a b U V N Λ s) (G : ℝ) :
    energy G (a s) (b s) (U s) (V s) = gravity G Λ (a s) (b s) (U s^2) := by
  have e := eliminate h.constraint
  unfold Berger.Y at e
  rw [energy,gravity,← e,abs_mul,abs_of_pos (by norm_num : (0:ℝ) < 2)]
  ring

def principal (R U V : ℝ) := Axes.pack (R*U) (R*V) (R*U) 0 0 0

theorem horizontal_rod (R U V : ℝ) : Axes.read (principal R U V) 4 = R*U := by
  simp [Axes.read,principal,Axes.p,Axes.q]
  ring

variable {A : Type*} [AddCommGroup A] [Module ℝ A] (P : Experiment A)

def tap (a U V : ℝ) := P.even (Axes.read (principal a U V) 4)

theorem measured {a b U V : ℝ → ℝ} {N Λ s i : ℝ} (h : At a b U V N Λ s)
    (hi : 0 < i) (eq : P.I = i) (G : ℝ) :
    gravity G Λ (a s) (b s) (squared i (tap P (a s) (U s) (V s)) / (a s)^2) =
      energy G (a s) (b s) (U s) (V s) := by
  rw [tap,horizontal_rod,← eq,(P.inverse (by rwa [eq]) _).2.1,mul_pow,
    mul_div_cancel_left₀ _ (pow_ne_zero _ h.horizontal.ne'),single h]

theorem regular {G U V : ℝ} (h : Berger.residual 1 1 U V 0 = 0) :
    energy G 1 1 U V = peak 1 1 ^ 3/(2*G) * (1+U^2) := by
  have e : psi (twist 1 1) U V = -(1+U^2)/2 := by
    norm_num [twist]
    linarith only [eliminate h]
  rw [energy,e,abs_div,abs_neg,abs_of_pos (by positivity : 0 < 1+U^2),
    abs_of_pos (by norm_num : (0:ℝ) < 2)]
  ring

theorem round {G U V i : ℝ} (h : Berger.residual 1 1 U V 0 = 0)
    (hi : 0 < i) (eq : P.I = i) :
    energy G 1 1 U V = peak 1 1 ^ 3/(2*G) * (i/tap P 1 U V) := by
  rw [regular h,tap,horizontal_rod,one_mul,(P.readings _).1,eq]
  have hp : 0 < 1+U^2 := by positivity
  congr 1
  field_simp

end SymmetryOrder.Directional.Hopf
