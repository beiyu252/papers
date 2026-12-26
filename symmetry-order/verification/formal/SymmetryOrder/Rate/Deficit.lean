import SymmetryOrder.Rate.PolarMoment
import SymmetryOrder.Rate.WeightedArc

noncomputable section

open Real Set MeasureTheory Filter Topology
open scoped ENNReal

namespace SymmetryOrder.Rate.Shape.Sharp

/-!
# An area surplus controls every even height moment of a separator
-/

open Ripple

variable {X : Type*} [MeasurableSpace X] {μ : Measure X} [IsProbabilityMeasure μ]
    {b : ℝ}

def attenuate (c : Fin 4 → X → ℝ) (m : ℕ) (w : X × X) :=
  1 - dot c w ^ (2*m)

structure Sampling (μ : Measure X) (b : ℝ) where
  c : Fin 4 → X → ℝ
  f : X → ℝ
  coord : ∀ i, UnitTest (c i)
  sign : UnitTest f
  zero : ∫ x, f x ∂μ = 0
  base : Arc (μ.prod μ) (1/2) b
  bits : ∀ᵐ w ∂μ.prod μ, tensor f w = 1 - 2*|base.ends.q w - base.ends.p w|
  law : ∀ m, EvenWeight base (attenuate c m)

namespace Sampling

variable (s : Sampling μ b)

include s in
theorem area : 1 ≤ b := by
  linarith [area_bound s.base.checked]

omit [IsProbabilityMeasure μ] in
theorem bounded_weight (m : ℕ) :
    UnitTest (attenuate s.c m) :=
  ⟨(s.law m).meas, fun u => by
    rw [abs_of_nonneg ((s.law m).range u).1]
    exact ((s.law m).range u).2⟩

theorem deficit (m : ℕ) :
    (∫ u, tensor s.f u * dot s.c u ^ (2*m) ∂μ.prod μ) ≤ b - 1 := by
  let w := attenuate s.c m
  let ν := μ.prod μ
  have h := s.law m
  have hw := s.bounded_weight m
  have hi : Integrable (tensor s.f) ν := (s.sign.int μ).mul_prod (s.sign.int μ)
  have hj := (positive_kernel μ s.coord (2*m) s.sign).1
  have hz : (∫ u, tensor s.f u ∂ν) = 0 := by
    unfold ν tensor
    rw [integral_prod_mul,s.zero,zero_mul]
  have hk : Integrable (fun u => |s.base.ends.q u - s.base.ends.p u|) ν :=
    (s.base.ends.iq.sub s.base.ends.ip).abs
  have hl : Integrable (fun u => w u * |s.base.ends.q u - s.base.ends.p u|) ν :=
    hk.bdd_mul hw.measurable.aestronglyMeasurable
      ⟨1, fun u => by rw [norm_eq_abs]; exact hw.bound u⟩
  have eq : (∫ u, tensor s.f u - tensor s.f u * dot s.c u ^ (2*m) ∂ν) =
      ∫ u, w u - 2*(w u * |s.base.ends.q u - s.base.ends.p u|) ∂ν := by
    apply integral_congr_ae
    filter_upwards [s.bits] with u hu
    rw [hu]
    unfold w attenuate
    ring
  rw [integral_sub hi hj,integral_sub (hw.int ν) (hl.const_mul 2),
    integral_const_mul,hz] at eq
  have hp := (abs_le.mp (hw.mean ν)).2
  have t := h.endpoint
  change (∫ u, w u * |s.base.ends.q u - s.base.ends.p u| ∂ν) ≤ (∫ u, w u ∂ν) * b / 2 at t
  change (∫ u, tensor s.f u * dot s.c u ^ (2*m) ∂ν) ≤ b - 1
  nlinarith only [t,eq,mul_nonneg (sub_nonneg.mpr hp) (sub_nonneg.mpr s.area)]

def height (x : X) := (s.c 0 x)^2

theorem even (m : ℕ) :
    |∫ x, s.f x * s.height x ^ m ∂μ| ≤ √(b-1) := by
  have aux := (positive_kernel μ s.coord (2*m) s.sign).2.trans (s.deficit m)
  simp only [pow_mul] at aux
  simpa only [sqrt_sq_eq_abs,height] using sqrt_le_sqrt aux

end Sampling

end SymmetryOrder.Rate.Shape.Sharp
