import SymmetryOrder.Intrinsic.Pedestal
import SymmetryOrder.Intrinsic.Sectional

noncomputable section

open Real Matrix

namespace SymmetryOrder.Intrinsic

open Directional.Axes

/-!
# Two opposite biases and an isotropic comparator

For fixed bias and gravitational standard the laboratory tests
determine one output. The proof does not assert that the apparatus
measures the unique physical energy of a gravitating spacetime.
-/

def density (G k : ℝ) (B : Six ℝ) := charge G k (trace3 B) (spread B)

def load (L : Bank) (k : ℝ) (B : Six ℝ) :=
  max (L (biased B k)) (L (biased B (-k)))

def pass (L : Bank) (G k : ℝ) (B : Six ℝ) (e : ℝ) : Prop :=
  0 ≤ e ∧ L (fun _ => k + 8*π*G*e) = load L k B

def instrument (L : Bank) (G k : ℝ) : Prop :=
  Tests L ∧ ∀ B, ∃ e, pass L G k B e

theorem max_pair {k : ℝ} (hk : 0 ≤ k) (m v : ℝ) :
    max ((m+k)^2+v) ((m+ -k)^2+v) = (k+|m|)^2+v := by
  rcases le_total 0 m with hm | hm
  · rw [abs_of_nonneg hm,max_eq_left (by nlinarith only [mul_nonneg hk hm])]
    ring
  rw [abs_of_nonpos hm,max_eq_right (by nlinarith only [mul_nonpos_of_nonneg_of_nonpos hk hm])]
  ring

variable {G k : ℝ} {L : Bank}

theorem to_trace (h : Tests L) (hk : 0 ≤ k) (B : Six ℝ) :
    load L k B = (k + |trace3 B|)^2 + spread B := by
  rw [load,unique h,scalar,scalar,max_pair hk]

theorem physical (hg : 0 < G) (hk : 0 ≤ k) (h : Tests L) (B : Six ℝ) (e : ℝ) :
    pass L G k B e ↔ e = density G k B := by
  have pos : 0 < 8*π*G := by positivity
  rw [pass,h.reference,to_trace h hk,add_comm k (8*π*G*e),density,charge,eq_div_iff pos.ne',mul_comm e,
    ← identifies hk (spread_nn B),balance]
  exact and_congr (by rw [mul_nonneg_iff_of_pos_left pos]) Iff.rfl

theorem realizable (hg : 0 < G) (hk : 0 ≤ k) : instrument square G k :=
  ⟨available,fun B => ⟨_,(physical hg hk available B _).2 rfl⟩⟩

theorem nonnegative (hg : 0 < G) (k : ℝ) (B : Six ℝ) : 0 ≤ density G k B :=
  charge_nn hg _ _ (spread_nn _)

theorem zero {G k : ℝ} (hg : 0 < G) (hk : 0 ≤ k) (B : Six ℝ) :
    density G k B = 0 ↔ B = 0 := by
  rw [density,charge,div_eq_zero_iff,or_iff_left (show 8*π*G ≠ 0 by positivity),
    vanishes hk (spread_nn _),zero_test]

theorem positive (hg : 0 < G) (hk : 0 ≤ k) {B : Six ℝ} (h : B ≠ 0) :
    0 < density G k B := (nonnegative hg k B).lt_of_ne (Ne.symm (mt (zero hg hk B).1 h))

theorem covariant {R : Mat} {C C' H H' : Six ℝ} (orth : R*Rᵀ = 1)
    (hc : mat C' = Rᵀ * mat C * R) (hh : mat H' = Rᵀ * mat H * R) (G k : ℝ) :
    density G k (gauss C' H') = density G k (gauss C H) := by
  obtain ⟨e,f⟩ := rotate orth hc hh
  rw [density,density,e,f]

end SymmetryOrder.Intrinsic
