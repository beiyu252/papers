import SymmetryOrder.Directional.Moments

noncomputable section

namespace SymmetryOrder.Directional.Filtered

open Prediction Rate
open Axes (Six)

/-!
# The six-direction average with noncommuting entries

Shear is subtracted as an operator before taking filtered squares.
Consequently a vanishing mean need not signal rest.
-/

variable {A : Type*} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]
    (ω : State A) (B : A)

def second (x : Six (selfAdjoint A)) := (∑ i, moment ω B (x i))/6
def trace (K : Six (selfAdjoint A)) := K 0 + K 1 + K 2
def theta (K : Six (selfAdjoint A)) := (1/3:ℝ) • trace K
def shear (K : Six (selfAdjoint A)) :=
  Axes.pack (K 0-theta K) (K 1-theta K) (K 2-theta K) (K 3) (K 4) (K 5)
def size (K : Six (selfAdjoint A)) :=
  moment ω B (K 0)+moment ω B (K 1)+moment ω B (K 2)+
    2*(moment ω B (K 3)+moment ω B (K 4)+moment ω B (K 5))

omit [Algebra ℝ A] [StarModule ℝ A] in
theorem nonneg (x : Six (selfAdjoint A)) : 0 ≤ second ω B x :=
  div_nonneg (Finset.sum_nonneg fun _ _ => second_positive _ _ _) (by norm_num)

theorem homogeneous (a : ℝ) (x : selfAdjoint A) :
    moment ω B (a • x) = a^2*moment ω B x := by
  change raw ω B ((a • (x:A))*B) = _
  rw [smul_mul_assoc,scale]
  rfl

theorem split6 (K : Six (selfAdjoint A)) :
    second ω B (Axes.read K) = (moment ω B (trace K) + 2*size ω B K)/15 := by
  rw [second,Axes.six]
  simp only [Axes.read,Axes.p0,Axes.p1,Axes.p2,Axes.p3,Axes.p4,Axes.p5]
  rw [show ∀ a b c d e f : ℝ, a+b+c+d+e+f=(a+b)+(c+d)+(e+f) by intros; ring,
    opposite,opposite,opposite,avg,avg,avg,trace,threefold,size]
  rw [mul_pow,Axes.g_sq,Axes.weights.2.2.2]
  have hp : Axes.p^2+Axes.q^2 = 3/5 := by
    nlinarith [Axes.weights.2.2.1,Axes.weights.2.2.2]
  rw [show Axes.p^2 = 3/5-Axes.q^2 by linarith]
  ring

theorem subtract (x y z : selfAdjoint A) :
    moment ω B (x - (1/3:ℝ) • (x+y+z)) =
      2/3*moment ω B x+1/3*moment ω B (y+z)-2/9*moment ω B (x+y+z) := by
  have e : x - (1/3:ℝ) • (x+y+z) = (2/3:ℝ) • x + (-1/3:ℝ) • (y+z) := by module
  rw [e,avg,add_assoc x y z]
  ring

theorem decomposition (K : Six (selfAdjoint A)) :
    size ω B (shear K) = size ω B K - moment ω B (trace K)/3 := by
  have rot (x y z : selfAdjoint A) : x+y+z = y+z+x := by abel
  have h₁ := subtract ω B (K 0) (K 1) (K 2)
  have h₂ := subtract ω B (K 1) (K 2) (K 0)
  have h₃ := subtract ω B (K 2) (K 0) (K 1)
  rw [← rot (K 0)] at h₂
  rw [rot (K 2)] at h₃
  simp only [size,shear,theta,trace,Axes.p0,Axes.p1,Axes.p2,Axes.p3,Axes.p4,Axes.p5]
  linarith only [h₁,h₂,h₃,threefold ω B (K 0) (K 1) (K 2)]

theorem isotropic (K : Six (selfAdjoint A)) :
    second ω B (Axes.read K) =
      moment ω B (theta K) + (2/15)*size ω B (shear K) := by
  rw [split6,theta,homogeneous,decomposition]
  ring

end SymmetryOrder.Directional.Filtered
