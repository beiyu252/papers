import SymmetryOrder.Intrinsic.Raw
import SymmetryOrder.Intrinsic.SliceTest

noncomputable section

open Real Set

namespace SymmetryOrder.Intrinsic.Operator

open Directional.Axes (Six)
open Directional.Filtered (idOp)
open Series (poly margin)

/-!
# Two rounds of finite algebraic operations

The inner index is chosen from numerical norm bounds. The outer
index is the precision shown to the receiver. A single schedule
controls every preparation, including noncommuting volume weights.
-/

def depth (d k M L : ℝ) (m : ℕ) :=
  ⌈2*d^2*k*M*(m:ℝ)*((m:ℝ)+2)/L⌉₊

theorem budget {L : ℝ} (l : 0 < L) (d k M : ℝ) (m : ℕ) :
    d^2*((m:ℝ)*((2*k*margin M (depth d k M L m))/(2*L))) ≤ margin 1 m / 2 := by
  let n := depth d k M L m
  have e : 2*d^2*k*M*(m:ℝ)*((m:ℝ)+2)/L ≤ (n:ℝ) := Nat.le_ceil _
  have a := (div_le_iff₀ l).mp e
  change d^2*((m:ℝ)*((2*k*margin M n)/(2*L))) ≤ margin 1 m / 2
  unfold margin
  field_simp
  nlinarith only [a,l]

variable {A : Type*} [CStarAlgebra A] [po : PartialOrder A] [so : StarOrderedRing A]
    {k L M : ℝ} (D : A) (B : Six (selfAdjoint A))

omit po so in
theorem contraction (a b : A) :
    ‖star D * a * D - star D * b * D‖ ≤ ‖D‖^2*‖a-b‖ := by
  rw [← sub_mul,← mul_sub]
  have e := (norm_mul_le (star D * (a-b)) D).trans
    (mul_le_mul_of_nonneg_right (norm_mul_le (star D) (a-b)) (norm_nonneg D))
  rw [norm_star] at e
  exact e.trans_eq (by ring)

theorem raw_self (k M : ℝ) (n : ℕ) : IsSelfAdjoint (raw k M B n) := by
  have a := IsSelfAdjoint.of_nonneg (ray_power B)
  have c := Series.self (IsSelfAdjoint.of_nonneg (trace_sq B)) M n
  change star _ = _
  simp only [raw,star_add,star_smul,star_trivial,star_one,
    show star (power B) = power B from a,
    show star (poly M ((Directional.Filtered.trace B:A)^2) n) = _ from c]

def polynomial (k M L : ℝ) (m : ℕ) : selfAdjoint A :=
  wrap D (⟨poly L (raw k M B (depth ‖D‖ k M L m)) m,
    Series.self (raw_self B _ _ _) _ _⟩ - k • idOp A)

variable (hk : 0 ≤ k) (b : controlled k M L B)
include hk b

theorem accuracy (m : ℕ) :
    ‖(polynomial D B k M L m:A) - (target D hk B L m:A)‖ ≤ margin 1 m / 2 := by
  let n := depth ‖D‖ k M L m
  have p := bracket B hk b n
  have t := ceiling B hk b
  have h := Series.perturb b.2.1 ((smul_nonneg (sq_nonneg k) zero_le_one).trans (baseline hk B))
    t p.1 ((CStarAlgebra.norm_le_norm_of_nonneg_of_le p.1 p.2).trans t) m
  rw [norm_sub_rev] at h
  have r := (div_le_div_of_nonneg_right (raw_error B hk b n)
    (show 0 ≤ 2*L from mul_nonneg (by norm_num) b.2.1.le))
  have u := h.trans (mul_le_mul_of_nonneg_left r (Nat.cast_nonneg m))
  change ‖star D * (poly L (raw k M B n) m - k • (1:A)) * D -
    star D * (poly L (load k B) m - k • (1:A)) * D‖ ≤ _
  apply le_trans (contraction D _ _)
  rw [sub_sub_sub_cancel_right]
  exact (mul_le_mul_of_nonneg_left u (sq_nonneg ‖D‖)).trans (budget b.2.1 ‖D‖ k M m)

end SymmetryOrder.Intrinsic.Operator
