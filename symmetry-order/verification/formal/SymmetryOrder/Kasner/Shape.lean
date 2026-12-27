import SymmetryOrder.Kasner.Area
import SymmetryOrder.Kasner.Exponents
import SymmetryOrder.Kasner.Foliation

noncomputable section

open Real Set
open scoped ENNReal

namespace SymmetryOrder.Kasner

/-!
# From the area factor to a complete period of the mass profile

The minimum of the *signed* mass occurs at π. Its two endpoint
values are negative, not zero. No fictitious cap appears.
-/

open Rate
open Leaf (F J A B)

def change (P : Powers) (y : ℝ) := P.p*A y + (P.r-P.p)*B y

def weight (P : Powers) (y : ℝ) :=
  √(F y)*(P.p*F y + (P.r-P.p)*(y*J y))

variable (P : Powers) {y z : ℝ}

theorem subtract (y : ℝ) : weight P y - P.p = change P y := by
  unfold weight change A B
  ring

theorem base : weight P 0 = P.p := by simp [weight,Leaf.zero]

theorem gain_pos (hy : 0 < y) : 0 < change P y :=
  add_pos_of_nonneg_of_pos (mul_nonneg P.pos.le (Leaf.ann hy.le))
    (mul_pos (sub_pos.mpr P.order) (Leaf.bp hy))

theorem growth (hy : 0 ≤ y) (h : y ≤ z) : change P y ≤ change P z :=
  add_le_add (mul_le_mul_of_nonneg_left (Leaf.am hy h) P.pos.le)
    (mul_le_mul_of_nonneg_left (Leaf.bm hy h) (sub_nonneg.mpr P.order.le))

theorem ratio_bound (hy : 0 < y) (h : y ≤ z) :
    change P z * y ≤ change P y * z := by
  unfold change
  rw [add_mul,add_mul,mul_assoc,mul_assoc,mul_assoc,mul_assoc]
  exact add_le_add (mul_le_mul_of_nonneg_left (Leaf.aratio hy h) P.pos.le)
    (mul_le_mul_of_nonneg_left (Leaf.bratio hy h) (sub_nonneg.mpr P.order.le))

theorem ordered (hy : 0 ≤ y) (h : y ≤ z) : weight P y ≤ weight P z := by
  rw [← sub_le_sub_iff_right P.p,subtract,subtract]
  exact growth P hy h

def profile (C y v : ℝ) := C*P.q*weight P (Graph.level y v)

variable {C : ℝ}

theorem descends (hc : 0 < C) (hy : 0 ≤ y) :
    AntitoneOn (profile P C y) (Icc 0 π) := by
  intro s hs t ht h
  exact mul_le_mul_of_nonpos_left
    (ordered P (Graph.nonneg hy s) (Graph.rise hy hs ht h))
    (mul_neg_of_pos_of_neg hc P.neg).le

theorem returns (hc : 0 < C) (hy : 0 ≤ y) :
    MonotoneOn (profile P C y) (Icc π (2*π)) := by
  intro s hs t ht h
  exact mul_le_mul_of_nonpos_left
    (ordered P (Graph.nonneg hy t) (Graph.fall hy hs ht h))
    (mul_neg_of_pos_of_neg hc P.neg).le

theorem endpoint (C y : ℝ) :
    profile P C y 0 = C*P.q*P.p ∧ profile P C y (2*π) = C*P.q*P.p ∧
    profile P C y π = C*P.q*weight P y := by
  simp [profile,Graph.level,Graph.start,Graph.last,Graph.middle,base]

theorem variation (hc : 0 < C) (hy : 0 ≤ y) :
    total (profile P C y) (Icc 0 (2*π)) = ENNReal.ofReal (2*C*(-P.q)*change P y) := by
  have h : π ≤ 2*π := by linarith only [pi_pos]
  obtain ⟨h₁,h₂,h₃⟩ := endpoint P C y
  rw [← glue _ pi_pos.le h,falling pi_pos.le (descends P hc hy),rising h (returns P hc hy),
    h₁,h₂,h₃]
  have hd : 0 ≤ C*P.q*P.p - C*P.q*weight P y := by
    rw [← h₁,← h₃]
    exact sub_nonneg.mpr (descends P hc hy (left_mem_Icc.mpr pi_pos.le)
      (right_mem_Icc.mpr pi_pos.le) pi_pos.le)
  rw [← ENNReal.ofReal_add hd hd,← subtract]
  congr 1
  ring

end SymmetryOrder.Kasner
