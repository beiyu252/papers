import SymmetryOrder.Directional.Critical
import SymmetryOrder.Directional.BalanceTest
import SymmetryOrder.Directional.PeakTest

noncomputable section

open Real Set Filter Topology
open scoped Interval ENNReal

namespace SymmetryOrder.Directional.Berger.Output

open Hopf

/-!
# Zeroes and differentiable critical points in biaxial vacuum

The hypotheses use the vacuum field equations with zero cosmological
constant. No particular solution, gauge for the lapse or Taub
parametrization is assumed.
-/

variable {a b U V N : ℝ → ℝ} {s n G : ℝ}

theorem zero_crossing (hg : 0 < G) (h : At a b U V n 0 s)
    (zero : mixed a b U V s = 0) :
    reading G a b U V s = 0 ∧
    ¬ DifferentiableAt ℝ (reading G a b U V) s ∧
    ∀ᶠ t in 𝓝[≠] s, 0 < reading G a b U V t := by
  have nz : power (Y a b s) (U s) (V s) 0 0 0 ≠ 0 :=
    fun e => (descends h ((factors a b U V s).mp e)).1 zero
  have z : signed G a b U V s = 0 := by rw [signed,zero,mul_zero]
  have ne := mul_ne_zero (mul_ne_zero h.lapse.ne'
    (positive hg h.horizontal h.vertical).ne') nz
  rw [absolute hg]
  refine ⟨by simp only [z,abs_zero],cusp z (vacuum G h) ne,?_⟩
  exact ((vacuum G h).eventually_ne (c := 0) ne).mono fun _ ht => abs_pos.mpr ht

theorem stationary (hg : 0 < G) (h : At a b U V n 0 s) :
    HasDerivAt (reading G a b U V) 0 s ↔ V s-U s = 0 ∨ level a b U V s = 0 := by
  constructor
  · intro hd
    have ne : mixed a b U V s ≠ 0 :=
      fun z => (zero_crossing hg h z).2.1 hd.differentiableAt
    have hp := positive hg h.horizontal h.vertical
    have ns : signed G a b U V s ≠ 0 := mul_ne_zero hp.ne' ne
    rw [absolute hg] at hd
    have e := (off_zero (vacuum G h) ns).unique hd
    rw [← factors]
    have f : n * factor G a b s * power (Y a b s) (U s) (V s) 0 0 0 = 0 := by
      split at e
      · exact e
      exact neg_eq_zero.mp e
    exact (mul_eq_zero.mp f).resolve_left (mul_pos h.lapse hp).ne'
  intro z
  have ne := (descends h z).1
  have ns : signed G a b U V s ≠ 0 :=
    mul_ne_zero (positive hg h.horizontal h.vertical).ne' ne
  rw [absolute hg]
  simpa only [(factors a b U V s).mpr z,mul_zero,neg_zero,ite_self]
    using off_zero (vacuum G h) ns

theorem maximum (hg : 0 < G) (field : ∀ᶠ t in 𝓝 s, At a b U V (N t) 0 t)
    (stop : HasDerivAt (reading G a b U V) 0 s) :
    0 < reading G a b U V s ∧ ∀ᶠ t in 𝓝[≠] s, reading G a b U V t < reading G a b U V s := by
  have h := field.self_of_nhds
  obtain ⟨ne,eq,r,hr,dr⟩ := descends h ((stationary hg h).mp stop)
  rw [absolute hg]
  refine ⟨abs_pos.mpr (mul_ne_zero (positive hg h.horizontal h.vertical).ne' ne),?_⟩
  have law : ∀ᶠ t in 𝓝 s, ∃ c : ℝ, 0 < c ∧
      HasDerivAt (fun u => signed G a b U V u ^ 2) (c*testField a b U V t) t := by
    filter_upwards [field] with t ht
    refine ⟨3*N t*(factor G a b t)^2,?_,ledger G ht⟩
    exact mul_pos (mul_pos (by norm_num) ht.lapse)
      (sq_pos_of_pos (positive hg ht.horizontal ht.vertical))
  filter_upwards [peak_test law eq dr hr] with t ht
  exact sq_lt_sq.mp ht

theorem no_plateau (hg : 0 < G) (field : ∀ᶠ t in 𝓝 s, At a b U V (N t) 0 t) :
    ¬ ∀ᶠ t in 𝓝 s, reading G a b U V t = reading G a b U V s := by
  intro h
  have d : HasDerivAt (reading G a b U V) 0 s :=
    (hasDerivAt_const _ _).congr_of_eventuallyEq h
  obtain ⟨t,lt,eq⟩ := ((maximum hg field d).2.and
    (h.filter_mono nhdsWithin_le_nhds)).exists
  exact lt.ne eq

end SymmetryOrder.Directional.Berger.Output
