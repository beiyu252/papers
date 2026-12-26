import SymmetryOrder.Rate.Stretch

noncomputable section

open scoped ENNReal

namespace SymmetryOrder.Rate.Stretch

open Directions

/-!
# Combining the scale response, including regular end caps

Two observations at distinct squared speeds predict a third local
profile. This interpolation applies before taking total variation.
-/

variable {K ι W : Type*} [LinearOrder ι]

def fill (C : W → ι → Option K) (f : K → ℝ) (w : W) (i : ι) : ℝ :=
  match C w i with
  | none => 0
  | some s => f s

def law (C : W → ι → Option K) (S : Set ι) (m A B : K → ℝ) (a v : ℝ) :=
  let profile := fill C m
  let Y := fill C A
  let Z := fill C B
  (∀ w i, profile w i = a*(Y w i+v^2*Z w i)) ∧
  (∀ w, total (profile w) S = ENNReal.ofReal a * total (affine Y Z (v^2) w) S) ∧
  low profile S = ENNReal.ofReal a * reduced Y Z S (v^2)

theorem combine (C : W → ι → Option K) (S : Set ι) (m A B : K → ℝ)
    {a : ℝ} (ha : 0 < a) (v : ℝ)
    (h : ∀ w i k, C w i = some k → m k = a*(A k+v^2*B k)) :
    law C S m A B a v := by
  have hs (w : W) (i : ι) :
      fill C m w i = a*(fill C A w i+v^2*fill C B w i) := by
    unfold fill
    cases e : C w i with
    | none => simp
    | some k => exact h w i k e
  exact ⟨hs,split _ _ S _ ha v hs⟩

def predict (a b c u v w m n : ℝ) :=
  c*((v^2-w^2)*(m/a)+(w^2-u^2)*(n/b))/(v^2-u^2)

theorem extrapolate {A B a b c u v w m n : ℝ} (ha : 0 < a) (hb : 0 < b) (h : v^2 ≠ u^2)
    (hm : m = a*(A+u^2*B)) (hn : n = b*(A+v^2*B)) :
    predict a b c u v w m n = c*(A+w^2*B) := by
  rw [predict,hm,hn,mul_div_cancel_left₀ _ ha.ne',mul_div_cancel_left₀ _ hb.ne']
  rw [div_eq_iff (sub_ne_zero.mpr h)]
  ring

theorem third (C : W → ι → Option K) (S : Set ι) {A B m n y : K → ℝ}
    {a b c u v w : ℝ} (ha : 0 < a) (hb : 0 < b) (h : v^2 ≠ u^2)
    (hm : law C S m A B a u) (hn : law C S n A B b v) (hy : law C S y A B c w) :
    let pred := fun s i => predict a b c u v w (fill C m s i) (fill C n s i)
    fill C y = pred ∧ low (fill C y) S = low pred S := by
  intro pred
  have eq : fill C y = pred := by
    funext s i
    exact (hy.1 s i).trans (extrapolate ha hb h (hm.1 s i) (hn.1 s i)).symm
  exact ⟨eq,congrArg (fun f => low f S) eq⟩

end SymmetryOrder.Rate.Stretch
