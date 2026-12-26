import SymmetryOrder.Rate.PairStates
import SymmetryOrder.Rate.Dispersion

noncomputable section

namespace SymmetryOrder.Rate.Tomography

open Prediction Margin

/-!
# Sharp minimax witness of a hidden history observable

A sequence of different states obstructing different approximants
can be replaced by one fixed pair. At threshold r > 0 the resulting
gap is 2r and the pooled squared error is at least r² for every
representative on the slice.
-/

variable {A B : Type*} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]
    [Ring B] [StarRing B] [Algebra ℝ B] [StarModule ℝ B]

variable (j : B →⋆ₐ[ℝ] A) (x : selfAdjoint A) (r : ℝ)

def obstruction :=
  ∀ b : selfAdjoint B, ∃ p : State A, r^2 ≤ Test.noise p (Test.lift j b - x)

def pairGap := ∃ p q : State A, agree j p q ∧ p.ev x - q.ev x = 2*r

def fixedState :=
  ∃ p : State A, ∀ b : selfAdjoint B, r^2 ≤ Test.noise p (Test.lift j b - x)

omit [StarModule ℝ B] in
theorem to_order (hr : 0 < r) (h : obstruction j x r) : reach j x r := by
  intro b s w
  by_contra! hs
  obtain ⟨t,ht,hu⟩ := exists_between (max_lt hs hr)
  obtain ⟨p,hp⟩ := h b
  have ht₀ := (le_max_right _ _).trans_lt ht
  have hx := interval p ht₀ (widen w ((le_max_left _ _).trans ht.le))
  have e : Test.noise p (x-Test.lift j b) = Test.noise p (Test.lift j b-x) := by
    rw [← neg_sub (Test.lift j b) x]
    simp only [Test.noise,AddSubgroup.coe_neg,neg_mul_neg]
  rw [e] at hx
  exact (show t^2 < r^2 by nlinarith).not_ge (hp.trans hx)

omit [StarModule ℝ B] in
theorem pooled (p q : State A) (ha : agree j p q) (hd : p.ev x - q.ev x = 2*r)
    (b : selfAdjoint B) :
    r^2 ≤ Test.noise (Test.pool p q) (Test.lift j b - x) := by
  let y := Test.lift j b - x
  have gap : p.ev y - q.ev y = -(2*r) := by
    change p.ev (j (b:B)-x) - q.ev (j (b:B)-x) = _
    rw [map_sub,map_sub,ha b]
    linarith
  have key : r^2 ≤ (p.ev y ^ 2 + q.ev y ^ 2)/2 := by
    have he := congrArg (fun z : ℝ => z^2) gap
    dsimp at he
    nlinarith [sq_nonneg (p.ev y+q.ev y)]
  exact key.trans (div_le_div_of_nonneg_right
    (add_le_add (variance p y) (variance q y)) (by norm_num))

theorem minimax (h : bounded A) (hr : 0 < r) :
    (obstruction j x r ↔ pairGap j x r) ∧ (pairGap j x r ↔ fixedState j x r) := by
  have one (ho : obstruction j x r) : pairGap j x r := by
    obtain ⟨p₀,_⟩ := ho 0
    exact hidden p₀ h hr.le (to_order j x r hr ho)
  have two (hp : pairGap j x r) : fixedState j x r := by
    obtain ⟨p,q,ha,hd⟩ := hp
    exact ⟨Test.pool p q,pooled j x r p q ha hd⟩
  have three (hf : fixedState j x r) : obstruction j x r := by
    obtain ⟨p,hp⟩ := hf
    exact fun b => ⟨p,hp b⟩
  exact ⟨⟨one,three ∘ two⟩,⟨two,one ∘ three⟩⟩

end SymmetryOrder.Rate.Tomography
