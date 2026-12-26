import SymmetryOrder.Rate.Readings
import SymmetryOrder.Rate.Slice
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Pow

noncomputable section

namespace SymmetryOrder.Rate

/-!
# Inverting the observable partition

An earlier sum fixes an unknown contrast at a later event. No later
order measurement or free contrast normalization is needed.
-/

variable {A B C : Type*} [AddCommGroup A] [AddCommGroup B] [AddCommGroup C]
    [Module ℝ A] [Module ℝ B] [Module ℝ C]
    {P : Experiment A} {Q : Experiment B} {U : Experiment C}

def reference (Q : Experiment B) (z : ℝ) := Q.even z + Q.odd z

structure Link (P : Experiment A) (Q : Experiment B) (U : Experiment C) where
  start : Slice P Q
  stop : Slice P U
  cost : Quadratic P
  initially : start.dense
  later : stop.dense

namespace Link

variable (L : Link P Q U)
include L

theorem transport (z : ℝ) : reference Q z = U.I :=
  L.start.baseline L.stop L.cost L.initially L.later 1 z

theorem across (z x : ℝ) : Q.even z + Q.odd z = U.even x + U.odd x :=
  L.start.conserved L.stop L.cost L.initially L.later 1 z 1 x

theorem decode {z : ℝ} (hp : 0 < reference Q z) (x : ℝ) :
    0 < U.even x ∧ signed (reference Q z) (U.even x) (U.turned x) = x ∧
    squared (reference Q z) (U.even x) = x^2 := by
  rw [L.transport] at hp ⊢
  exact ⟨U.above hp x,(U.inverse hp x).1,(U.inverse hp x).2.1⟩

theorem between {z : ℝ} (hp : 0 < reference Q z) (x y : ℝ) :
    reference Q z * (1 / U.even x - 1 / U.even y) = x^2-y^2 := by
  have h := (L.decode hp x).2.2
  have k := (L.decode hp y).2.2
  unfold squared at h k
  rw [mul_sub,mul_one_div,mul_one_div]
  linarith

end Link

/-- The same single late symmetric reading can mean either a darkening
state or a growing rate, without a link to a reference measurement. -/
theorem ambiguity :
    (1/4:ℝ)/(1+0^2) = (1/2)/(1+1^2) ∧ (0:ℝ)^2 ≠ 1^2 := by norm_num

/-- A dynamic prediction, also valid at zero rate. -/
theorem transfer {x : ℝ → ℝ} {t v : ℝ} (h : HasDerivAt x v t)
    {I : ℝ} {s o : ℝ → ℝ} (hs : ∀ t, s t = I/(1+x t^2))
    (ho : ∀ t, s t + o t = I) :
    HasDerivAt s (-(2*I*x t*v)/(1+x t^2)^2) t ∧
    HasDerivAt o (2*I*x t*v/(1+x t^2)^2) t := by
  have e : HasDerivAt s (-(2*I*x t*v)/(1+x t^2)^2) t := by
    rw [show s = fun u => I/(1+x u^2) from funext hs]
    apply ((hasDerivAt_const t I).div ((h.pow 2).const_add 1)
      (by positivity : 1+(x t)^2 ≠ 0)).congr_deriv
    norm_num
    ring
  refine ⟨e,?_⟩
  rw [show o = fun u => I-s u from funext fun u => by linarith [ho u]]
  exact (HasDerivAt.const_sub I e).congr_deriv (by ring)

/-- Certified inversion of nonzero brackets. No linearization in the
errors and no extension across a vanishing lower bound. -/
theorem ratio_band {l i j a s b : ℝ} (hl : 0 ≤ l) (ha : 0 < a)
    (h₁ : l ≤ i) (h₂ : i ≤ j) (h₃ : a ≤ s) (h₄ : s ≤ b) :
    l/b ≤ i/s ∧ i/s ≤ j/a := by
  have hp := ha.trans_le h₃
  exact ⟨div_le_div₀ (hl.trans h₁) h₁ hp h₄,
    div_le_div₀ (hl.trans (h₁.trans h₂)) h₂ ha h₃⟩

theorem signed_band {l i j a s b d r u v : ℝ} (ha : 0 < a)
    (h₁ : l ≤ i) (h₂ : i ≤ j) (h₃ : a ≤ s) (h₄ : s ≤ b)
    (h₅ : u ≤ d) (h₆ : d ≤ v) (hr : signed i s d = r) :
    (2*u-j)/(2*(if 0 ≤ 2*u-j then b else a)) ≤ r ∧
    r ≤ (2*v-l)/(2*(if 0 ≤ 2*v-l then a else b)) := by
  have hs := ha.trans_le h₃
  have hb := hs.trans_le h₄
  rw [← hr,signed]
  constructor
  · apply le_trans _ (div_le_div_of_nonneg_right (by linarith : 2*u-j ≤ 2*d-i) (by positivity))
    split <;> rw [div_le_div_iff₀ (by positivity) (by positivity)] <;> nlinarith
  · apply le_trans (div_le_div_of_nonneg_right (by linarith : 2*d-i ≤ 2*v-l) (by positivity))
    split <;> rw [div_le_div_iff₀ (by positivity) (by positivity)] <;> nlinarith

end SymmetryOrder.Rate
