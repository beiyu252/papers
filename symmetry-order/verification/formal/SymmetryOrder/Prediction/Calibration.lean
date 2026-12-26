import SymmetryOrder.Prediction.Analyzer
import Mathlib.Data.Real.Sqrt

noncomputable section

open Real

namespace SymmetryOrder.Prediction

/-!
# Dimensionless calibration and interchange of experiments

An interchangeable pair allows every score to be simulated in the
other experiment with the same signed mean and no larger noise cost.
This is stronger than equality of the two optima.
-/

namespace Trial

variable {A B : Type*} [AddCommGroup A] [AddCommGroup B]

def comparable (P : Trial A) (Q : Trial B) : Prop :=
  (∃ f : B → A, (∀ x, P.signal (f x) = Q.signal x) ∧ ∀ x, P.cost (f x) ≤ Q.cost x) ∧
  (∃ g : A → B, (∀ x, Q.signal (g x) = P.signal x) ∧ ∀ x, Q.cost (g x) ≤ P.cost x)

theorem identical (P : Trial A) : P.comparable P :=
  ⟨⟨id,fun _ => rfl, fun _ => le_rfl⟩,⟨id,fun _ => rfl,fun _ => le_rfl⟩⟩

theorem match_sum {P : Trial A} {Q : Trial B} (h : P.comparable Q)
    (V : AddSubgroup A) (W : AddSubgroup B) : P.sym V + P.ord V = Q.sym W + Q.ord W := by
  obtain ⟨⟨f,l,q⟩,⟨g,l',q'⟩⟩ := h
  exact P.conserved V Q W f g l q l' q'

end Trial

namespace Analyzer

/-- Negative inputs are clipped. All applications prove nonnegativity. -/
def contrast (x y : ℝ) := √(max x 0 / (1+max x 0+max y 0))

theorem valid (x y : ℝ) : |contrast x y| ≤ 1 := by
  have hx : 0 ≤ max x 0 := le_max_right _ _
  have hy : 0 ≤ max y 0 := le_max_right _ _
  rw [contrast,abs_of_nonneg (sqrt_nonneg _),Real.sqrt_le_one]
  rw [div_le_iff₀ (by positivity : 0 < 1+max x 0+max y 0)]
  linarith

def meter (x y : ℝ) := setup (valid x y) (valid y x)

def info (P : Trial Score) := P.sym fixed + P.ord fixed
def decode (i : ℝ) := 2*i/(1-2*i)

variable {x y : ℝ}

theorem channels (hx : 0 ≤ x) (hy : 0 ≤ y) :
    (meter x y).sym fixed = x/(2*(1+x+y)) ∧
    (meter x y).ord fixed = y/(2*(1+x+y)) ∧
    info (meter x y) = (x+y)/(2*(1+x+y)) := by
  obtain ⟨hs,ho,_⟩ := readings (valid x y) (valid y x)
  unfold info meter
  rw [hs,ho]
  simp only [contrast,max_eq_left hx,max_eq_left hy,Real.sq_sqrt (by positivity : 0 ≤ x/(1+x+y)),
    Real.sq_sqrt (by positivity : 0 ≤ y/(1+x+y)),show 1+y+x = 1+x+y by ring]
  refine ⟨?_,?_,?_⟩ <;> field_simp

theorem calibration (hx : 0 ≤ x) (hy : 0 ≤ y) :
    0 ≤ info (meter x y) ∧ info (meter x y) < 1/2 ∧ decode (info (meter x y)) = x+y := by
  rw [(channels hx hy).2.2]
  have hp : 0 < 1+x+y := by positivity
  refine ⟨by positivity,?_,?_⟩
  · field_simp
    linarith
  · unfold decode
    rw [show 1 - 2*((x+y)/(2*(1+x+y))) = 1/(1+x+y) by field_simp; ring]
    field_simp

theorem memory (hx : 0 ≤ x) {P : Trial Score} (h : (meter x 0).comparable P) :
    decode (info P) = x := by
  rw [info,← Trial.match_sum h fixed fixed]
  exact ((calibration hx le_rfl).2.2).trans (add_zero x)

end Analyzer

end SymmetryOrder.Prediction
