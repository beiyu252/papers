import SymmetryOrder.Rate.Ordered

noncomputable section

namespace SymmetryOrder.Rate.Tomography

open Prediction Margin

/-!
# From a common order bound to a uniform second-moment estimate

Use the filters s·1 ± x. No spectral decomposition or traciality.
-/

variable {A : Type*} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]

theorem interval (p : State A) {x : selfAdjoint A} {s : ℝ}
    (hs : 0 < s) (h : window (cone A) (unit A) x s) : Test.noise p x ≤ s^2 := by
  let u := s • (1:A)
  have ha : star (x:A) = x := x.property
  have hu : star u = u := by simp [u]
  have h₁ : 0 ≤ p.ev (star (u-x) * (u+x) * (u-x)) := h.1 p _
  have h₂ : 0 ≤ p.ev (star (u+x) * (u-x) * (u+x)) := h.2 p _
  rw [star_sub,hu,ha] at h₁
  rw [star_add,hu,ha] at h₂
  have eq : u * (x:A) = x * u := by simp [u]
  have l : (u-(x:A))*(u+x) = u*u-(x:A)*x := by
    rw [sub_mul,mul_add,mul_add,eq]
    abel
  have m : (u+(x:A))*(u-x) = u*u-(x:A)*x := by
    rw [add_mul,mul_sub,mul_sub,eq]
    abel
  have k := add_nonneg h₁ h₂
  rw [l,m,← map_add,← mul_add,show u-(x:A)+(u+x) = u+u by abel,mul_add,map_add] at k
  have hh : 0 ≤ p.ev ((u*u-(x:A)*x)*u) := by linarith
  have e : star (u*u-(x:A)*x) = u*u-(x:A)*x := by
    rw [star_sub,star_mul,star_mul,ha,hu]
  rw [show (u*u-(x:A)*x)*u = s • (u*u-(x:A)*x) by
    change _ * (s • (1:A)) = _
    rw [mul_smul_comm,mul_one],scale_sa p e] at hh
  have hn := nonneg_of_mul_nonneg_right hh hs
  rw [map_sub,show u*u = (s*s) • (1:A) by simp [u,smul_smul],
    scale_sa p (star_one A),p.unit,mul_one] at hn
  rw [Test.noise,sq]
  exact sub_nonneg.mp hn

theorem widen {x : selfAdjoint A} {s t : ℝ}
    (h : window (cone A) (unit A) x s) (ht : s ≤ t) :
    window (cone A) (unit A) x t := by
  have add := constants (A := A) (sub_nonneg.mpr ht)
  constructor
  · convert (cone A).add_mem add h.1 using 1
    module
  · convert (cone A).add_mem add h.2 using 1
    module

theorem variance (p : State A) (x : selfAdjoint A) :
    p.ev x ^ 2 ≤ Test.noise p x := by
  have h := p.quadratic (Test.centering p x)
  change 0 ≤ p.ev (((x:A)-p.ev x • (1:A))*((x:A)-p.ev x • (1:A))) at h
  simp only [sub_mul,mul_sub,smul_sub,smul_mul_assoc,mul_smul_comm,mul_one,one_mul,
    smul_smul,map_sub,scale_sa p (star_one A),scale_sa p x.property,p.unit] at h
  unfold Test.noise
  linarith

end SymmetryOrder.Rate.Tomography
