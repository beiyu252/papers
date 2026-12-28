import SymmetryOrder.Intrinsic.Principal
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.Calculus.Deriv.Inv

noncomputable section

open Real

namespace SymmetryOrder.Intrinsic

/-!
# Finite departures from a static cell

Finite endpoint data suffice. There is no division by a vanishing
signal or subtraction of two infinite totals. The differential
form uses a differentiable absolute trace and a nonzero square root.
-/

def difference (k m v n w : ℝ) :=
  ((|n|-|m|)*(2*k+|m|+|n|) + w-v) /
    (2*k + response k m v + response k n w)

theorem change (k m n : ℝ) {v w : ℝ} (hv : 0 ≤ v) (hw : 0 ≤ w) :
    response k n w - response k m v = difference k m v n w := by
  have a := sq_sqrt (add_nonneg (sq_nonneg (k+|m|)) hv)
  have b := sq_sqrt (add_nonneg (sq_nonneg (k+|n|)) hw)
  unfold difference response
  by_cases e : 2*k + (√((k+|m|)^2+v)-k) + (√((k+|n|)^2+w)-k) = 0
  · rw [e,div_zero]
    linarith only [e,sqrt_nonneg ((k+|m|)^2+v),sqrt_nonneg ((k+|n|)^2+w)]
  rw [eq_div_iff e]
  linarith only [a,b]

theorem finite_change (G k V W : ℝ) (C H C' H' : Directional.Axes.Six ℝ) :
    let B := gauss C H
    let B' := gauss C' H'
    amount G k W C' H' - amount G k V C H =
      (W-V)*density G k B +
        W*difference k (trace3 B) (spread B) (trace3 B') (spread B')/(8*π*G) := by
  dsimp only
  rw [← change _ _ _ (spread_nn _) (spread_nn _)]
  unfold amount density charge
  ring

theorem stable (k m n : ℝ) {v w : ℝ} (hv : 0 ≤ v) (hw : 0 ≤ w) :
    |response k n w - response k m v| ≤ √((|n|-|m|)^2+(√w-√v)^2) := by
  let x := k+|m|
  let y := k+|n|
  have s : 0 ≤ √(y^2+w)*√(x^2+v) := by positivity
  have d : y*x + √w*√v ≤ √(y^2+w)*√(x^2+v) := by
    apply le_of_sq_le_sq _ s
    rw [mul_pow (√(y^2+w)),sq_sqrt (by positivity),sq_sqrt (by positivity)]
    have e := sq_nonneg (y*√v-x*√w)
    nlinarith only [e,congrArg (fun t => x^2*t) (sq_sqrt hw),
      congrArg (fun t => y^2*t) (sq_sqrt hv),congrArg (fun t => t*√v^2) (sq_sqrt hw),
      congrArg (fun t => w*t) (sq_sqrt hv)]
  apply le_of_sq_le_sq _ (sqrt_nonneg _)
  rw [sq_abs,sq_sqrt (by positivity)]
  unfold response
  dsimp [x,y] at d
  linarith only [d,sq_sqrt (by positivity : 0 ≤ (k+|m|)^2+v),
    sq_sqrt (by positivity : 0 ≤ (k+|n|)^2+w),sq_sqrt hw,sq_sqrt hv]

theorem derivative {k G : ℝ} {V m v : ℝ → ℝ} {t r u w : ℝ}
    (a : HasDerivAt V r t) (b : HasDerivAt (fun s => |m s|) u t)
    (c : HasDerivAt v w t) (p : 0 < (k+|m t|)^2+v t) :
    HasDerivAt (fun s => V s*charge G k (m s) (v s))
      (r*charge G k (m t) (v t)+V t*((2*(k+|m t|)*u+w)/(2*(k+response k (m t) (v t))))/(8*π*G)) t := by
  have h := ((((((b.const_add k).pow 2).add c).sqrt p.ne').sub_const k).div_const (8*π*G))
  convert a.mul h using 1
  simp only [charge,response,Pi.add_apply,Pi.pow_apply,Nat.cast_ofNat]
  rw [add_sub_cancel]
  ring

end SymmetryOrder.Intrinsic
