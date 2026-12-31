import Unified.IntegralCoordinates
import Unified.Waves
import Mathlib.Algebra.Algebra.Operations

/-!
The finite Fourier algebra seen along a real orbit and an integer
direction. Every term with zero time frequency is constant in both
variables, precisely because the direction respects resonances.
-/
noncomputable section
namespace Unified.Phases

open Finset ProductParameter
open scoped Pointwise

variable {J : Type} [Fintype J] {ω : J → ℝ} {k : J → ℤ}

def harmonic (ω : J → ℝ) (k n : J → ℤ) :=
  wave (∑ i, n i • ω i) (∑ i, n i • (k i : ℝ))

def poly (ω : J → ℝ) (k : J → ℤ) : Submodule ℂ (ℝ → ℝ → ℂ) :=
  Submodule.span ℂ (Set.range (harmonic ω k))

theorem harmonic_mem (ω : J → ℝ) (k n : J → ℤ) : harmonic ω k n ∈ poly ω k :=
  Submodule.subset_span (Set.mem_range_self _)

theorem poly_one (ω : J → ℝ) (k : J → ℤ) : 1 ∈ poly ω k := by
  simpa only [harmonic,Pi.zero_apply,zero_smul,sum_const_zero,wave_unit]
    using harmonic_mem ω k 0

theorem poly_mul {f g : ℝ → ℝ → ℂ} (hf : f ∈ poly ω k) (hg : g ∈ poly ω k) :
    f * g ∈ poly ω k := by
  have h := Submodule.mul_mem_mul hf hg
  unfold poly at *
  rw [Submodule.span_mul_span] at h
  refine Submodule.span_mono ?_ h
  rintro _ ⟨_,⟨m,rfl⟩,_,⟨n,rfl⟩,rfl⟩
  exact ⟨m+n,by simp only [harmonic,Pi.add_apply,add_smul,sum_add_distrib,wave_mul]⟩

theorem poly_pow {f : ℝ → ℝ → ℂ} (hf : f ∈ poly ω k) (n : ℕ) : f ^ n ∈ poly ω k := by
  induction n with
  | zero => rw [pow_zero]; exact poly_one _ _
  | succ n ih => rw [pow_succ]; exact poly_mul ih hf

theorem resonant (hk : Perp ω k) (n : J → ℤ) (h : ∑ i, n i • ω i = 0) :
    ∑ i, n i • (k i : ℝ) = 0 := by
  have e := congrArg (fun a : ℤ => (a : ℝ)) (hk n h)
  simp only [Int.cast_sum,Int.cast_mul,Int.cast_zero] at e
  simpa only [zsmul_eq_mul,mul_comm] using e

theorem translated (hk : Perp ω k) {f : ℝ → ℝ → ℂ} (hf : f ∈ poly ω k)
    (a b : ℝ) : Primitive (fun t => f (t-a) 0 - f t b) := by
  induction hf using Submodule.span_induction with
  | mem f h =>
    obtain ⟨n,rfl⟩ := h
    exact wave_primitive _ _ _ _ (resonant hk n)
  | zero => simp only [Pi.zero_apply,sub_self]; exact Primitive.zero
  | add f g _ _ h₁ h₂ =>
    simp only [Pi.add_apply,add_sub_add_comm]
    exact h₁.add h₂
  | smul c f _ h =>
    simp only [Pi.smul_apply,smul_eq_mul,← mul_sub]
    exact h.scale c

end Unified.Phases
