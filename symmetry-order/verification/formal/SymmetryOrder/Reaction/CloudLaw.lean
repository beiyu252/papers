import SymmetryOrder.Reaction.CloudSignal

noncomputable section

open Real

namespace SymmetryOrder.Reaction.Cloud

open Intrinsic Intrinsic.Spherical Intrinsic.Spherical.Dust

/-!
# Two independent receivers for the mass of the same isolated body
-/

variable {G u z t x : ℝ} (g : 0 < G) (p : u^2+z^2 ≤ 1)

def trial (p : u^2+z^2 ≤ 1) (G t : ℝ) := contrast _ (legal p G t)

def location (p : u^2+z^2 ≤ 1) (G t x : ℝ) : Sample :=
  let j := (body (factor z)).J t x
  ⟨j.spatial,j.speeds,atom G,spin G u z t,legal p _ _⟩

def reference (p : u^2+z^2 ≤ 1) (G t x a l b : ℝ) :=
  total (trial p G t) (location p G t x) a l b

theorem conserved (G t x a l b : ℝ) :
    reference p G t x a l b = u^2/2 := by
  rw [reference,sum,trial,mixed]
  unfold spin circle
  dsimp
  linear_combination u^2/2 * Real.sin_sq_add_cos_sq (2*unit G*t)

variable (h : 0 < time (factor z) t)
include h g

theorem internal (s y a l b : ℝ) :
    let i := reference p G s y a l b
    let n := norm2 (spin G u z s)
    (body (factor z)).energy G t = (2+Cell.signBit z*√(n-2*i))*standard G := by
  have w := Cell.signed (r := spin G u z s) (p := legal p G s)
    (show reference p G s y a l b = (contrast _ (legal p G s)).I from sum _ _ _ _ _)
  change Cell.signBit z*√(norm2 (spin G u z s)-2*reference p G s y a l b) = z at w
  dsimp only
  rw [w,energy g p h]

theorem external (a : u ≠ 0) (o : 1 < x) (s y m l d b : ℝ) :
    let i := reference p G s y m l d
    let R := (body (factor z)).R t x
    let D := pair (trial p G t) (location p G t x) 0 b
    0 < i ∧ measurement G R i D = (body (factor z)).energy G t := by
  have hi : 0 < reference p G s y m l d := by rw [conserved]; positivity
  have e : reference p G s y m l d = (trial p G t).I := by
    rw [← sum _ (location p G t x) 0 1 b]
    exact (conserved p _ _ _ _ _ _).trans (conserved p _ _ _ _ _ _).symm
  exact ⟨hi,recover h g o _ hi e _ _ _ _⟩

omit h g in
theorem same_space (z w x : ℝ) :
    (body (factor z)).R 0 x = (body (factor w)).R 0 x ∧
      (body (factor z)).A 0 x = (body (factor w)).A 0 x := by
  simp [body,time]

omit h in
theorem separation (p : u^2+z^2 ≤ 1) (q : 0 < z) :
    (body (factor (-z))).energy G 0 < (body (factor z)).energy G 0 := by
  have b : u^2+(-z)^2 ≤ 1 := by rwa [neg_sq]
  have f (c : ℝ) : 0 < time c 0 := by simp [time]
  rw [energy g p (f _),energy g b (f _)]
  exact mul_lt_mul_of_pos_right (by linarith) (by unfold standard; positivity)

end SymmetryOrder.Reaction.Cloud
