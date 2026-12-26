import SymmetryOrder.Rate.Compression
import SymmetryOrder.Rate.Components

noncomputable section

open Real Set MeasureTheory
open scoped ENNReal

namespace SymmetryOrder.Rate.Shape
namespace Lens

/-!
# Two plane calculations on a unit round slice

Only time and the extrinsic curvature change between the visits.
The deformation below is an auxiliary map of the spatial sphere.
Neither the spacetime nor the physical experiment is deformed.
-/

def diag (d h a : ℝ) := (h-d*a^2)/h^2
def off (d h a b : ℝ) := -(d*a*b)/h^2

theorem metric (d x a b δ : ℝ) (h : 0 < 1-d*x^2) :
    (δ-d*a*b)/(1-d*x^2)-d^2*x^2*a*b/(1-d*x^2)^2 =
      (δ*(1-d*x^2)-d*a*b)/(1-d*x^2)^2 := by
  field_simp
  ring

theorem area_gram {d : ℝ} (a : 0 ≤ d) (h : d ≤ 1/1000) (f : Frame) :
    let b := 1-d*f.x^2
    diag d b f.u*diag d b f.v - off d b f.u f.v ^ 2 = jac d f ^ 2 := by
  have hb : 0 < 1-d*f.x^2 := by nlinarith [f.bounds.1]
  have hs : 0 ≤ 1-d+d*f.n^2 := by nlinarith [mul_nonneg a (sq_nonneg f.n)]
  dsimp only [jac,diag,off]
  conv_rhs => rw [div_pow,Real.sq_sqrt hs,← pow_mul, show (3:ℕ)*2 = 2*3 by decide,
    pow_mul,Real.sq_sqrt hb.le]
  field_simp
  linear_combination -(1-d*f.x^2)*d * f.unit

theorem volume_gram {d : ℝ} (h : d ≤ 1/1000) (f : Frame) :
    let b := 1-d*f.x^2
    let l := diag d b f.u
    let m := diag d b f.v
    let r := diag d b f.n
    let s := off d b f.u f.v
    let p := off d b f.u f.n
    let q := off d b f.v f.n
    l*m*r + 2*s*p*q - l*q^2 - m*p^2 - r*s^2 = weight d f.x ^ 2 := by
  have hb : 0 < 1-d*f.x^2 := by nlinarith [f.bounds.1]
  dsimp only [weight,diag,off]
  conv_rhs => rw [div_pow,Real.sq_sqrt (show 0 ≤ 1-d by linarith)]
  field_simp
  linear_combination -(1-d*f.x^2)^2*d * f.unit

theorem visits (ε θ : ℝ) :
    β ε 0 θ = ε*(3-cos θ^2) ∧ α ε 0 θ = 2*ε*cos θ^2 ∧
    β ε π θ = ε*(1+cos θ^2) ∧ α ε π θ = ε*(4-2*cos θ^2) := by
  simp [α,β,c,Shape.D,W,fp,f,drift,scale,wave,Original.scale,Original.f,Original.fp,Original.drift,Real.cos_sq' θ]
  repeat' apply And.intro
  all_goals ring

theorem restriction (k ε : ℝ) (f : Frame) :
    let p := principal k f
    let q := 3*k
    1 + (ε*(p-q*f.u^2) * (ε*(p-q*f.v^2)) - (-ε*q*f.u*f.v)^2) = K ε k f := by
  dsimp only [K,D]
  ring

end Lens
end SymmetryOrder.Rate.Shape
