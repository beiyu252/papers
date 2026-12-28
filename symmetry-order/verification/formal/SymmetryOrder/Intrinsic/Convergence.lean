import SymmetryOrder.Intrinsic.Tail

noncomputable section

open Real Set MeasureTheory
open scoped ENNReal

namespace SymmetryOrder.Intrinsic.Tails

open Directional.Axes (Six)

/-!
# Two necessary and sufficient integrals on arbitrary spaces

All comparisons are made before taking real values of totals.
In particular the conclusion covers the value infinity.
-/

variable {X : Type*} [MeasurableSpace X] (μ : Measure X)

theorem compare {f g : X → ℝ} {c : ℝ} (hc : 0 ≤ c) (h : ∀ x, f x ≤ c*g x) :
    bulk μ (fun x => ENNReal.ofReal (f x)) ≤
      ENNReal.ofReal c * bulk μ (fun x => ENNReal.ofReal (g x)) := by
  unfold bulk
  rw [← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
  exact lintegral_mono fun x => (ENNReal.ofReal_le_ofReal (h x)).trans_eq (ENNReal.ofReal_mul hc)

def finite (f : X → ℝ) := bulk μ (fun x => ENNReal.ofReal (f x)) < ⊤

theorem comparison {f g : X → ℝ} {c : ℝ} (hc : 0 ≤ c)
    (h : ∀ x, f x ≤ c*g x) (b : finite μ g) : finite μ f :=
  lt_of_le_of_lt (compare μ hc h) (ENNReal.mul_lt_top ENNReal.ofReal_lt_top b)

variable (B : X → Six ℝ) {G k : ℝ} (hg : 0 < G) (hk : 0 ≤ k)

def first (x : X) := |trace3 (B x)|
def second (k : ℝ) (x : X) := excess k (spread (B x))
def total (G k : ℝ) (x : X) := density G k (B x)

include hg hk

omit [MeasurableSpace X] in
theorem bounds (x : X) :
    first B x + second B k x ≤ (16*π*G)*total B G k x ∧
    total B G k x ≤ (8*π*G)⁻¹ * (first B x + second B k x) := by
  have p : 0 < 8*π*G := by positivity
  have e := estimate hk (spread_nn (B x)) (trace3 (B x))
  unfold first second total density charge
  rw [show 16*π*G = 2*(8*π*G) by ring,mul_assoc,mul_div_cancel₀ _ p.ne',inv_mul_eq_div]
  exact ⟨e.1,div_le_div_of_nonneg_right e.2 p.le⟩

theorem iff_finite (m : Measurable (first B)) :
    finite μ (total B G k) ↔ finite μ (first B) ∧ finite μ (second B k) := by
  constructor
  · intro h
    constructor
    · exact comparison μ (by positivity : 0 ≤ 16*π*G)
        (fun x => le_trans (le_add_of_nonneg_right (size hk (spread_nn (B x))).1)
          (bounds B hg hk x).1) h
    exact comparison μ (by positivity : 0 ≤ 16*π*G)
      (fun x => le_trans (le_add_of_nonneg_left (abs_nonneg _)) (bounds B hg hk x).1) h
  rintro ⟨a,b⟩
  apply comparison μ (by positivity : 0 ≤ (8*π*G)⁻¹) (fun x => (bounds B hg hk x).2)
  have e (x : X) : ENNReal.ofReal (first B x+second B k x) =
      ENNReal.ofReal (first B x) + ENNReal.ofReal (second B k x) :=
    ENNReal.ofReal_add (abs_nonneg _) (size hk (spread_nn (B x))).1
  unfold finite bulk
  simp_rw [e]
  rw [lintegral_add_left m.ennreal_ofReal]
  exact ENNReal.add_lt_top.mpr ⟨a,b⟩

end SymmetryOrder.Intrinsic.Tails
