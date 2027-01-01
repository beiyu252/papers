import Unified.PositiveReading
import Unified.SmallClock

/-! Conjugation by phases reduces the entropy reading to a function
of one real modulus, with all other coordinates equal to one. -/
noncomputable section
namespace Unified.Tolerance

open Set Filter Topology Matrix SymmetryOrderLaw Contact
open scoped Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I]
  {L : Mat I →ₗ[ℝ] Mat I} {A : ℝ → Mat I}
  {a c : ℝ} {f g ε : ℝ → ℝ} {J S : Set ℝ}


open Sampling
open scoped ComplexOrder

variable {N : Type} [Fintype N] [DecidableEq N]

def axis (N : Type) (s : ℝ) : Option N → ℂ :=
  fun | none => s | some _ => 1

omit [Fintype N] [DecidableEq N] in
theorem axis_bound {s : ℝ} (h : |s| ≤ 1) (j : Option N) : ‖axis N s j‖ ≤ 1 := by
  cases j
  · simpa [axis] using h
  · simp [axis]

theorem amplitude_analytic (s : ℝ) : AnalyticAt ℝ (fun t => pack (axis N t)) s := by
  let u : Option N → ℂ := fun | none => 1 | some _ => 0
  have b : axis N = fun t => axis N 0 + t • u := by
    funext t i
    cases i <;> simp [axis,u,Complex.real_smul]
  have an : AnalyticAt ℝ (axis N) s := by
    rw [b]
    exact analyticAt_const.fun_add (analyticAt_id.fun_smul analyticAt_const)
  have v := (side.toContinuousLinearMap.analyticAt _).comp an
  simp only [affine]
  exact analyticAt_const.fun_smul (analyticAt_const.fun_add v)

theorem gain_control (N : Type) [Fintype N] [DecidableEq N] :
    ∃ c δ : ℝ, 0 < δ ∧ δ ≤ 1 ∧
      ∀ y : ℝ, 0 ≤ y → y ≤ 1 → Close (pack (axis N (δ*y))) c y := by
  have v : ∀ᶠ t : ℝ in 𝓝 0, State (pack (axis N t)) := by
    filter_upwards [Ioo_mem_nhds (by norm_num : (-1:ℝ) < 0) zero_lt_one] with t ht
    exact valid (axis_bound (abs_le.mpr ⟨ht.1.le,ht.2.le⟩))
  exact small_reading (A := fun t => pack (axis N t)) amplitude_analytic v
    (positive (axis_bound (by simp)))

omit [Fintype N] [DecidableEq N] in
theorem reduce_phase {z : N → ℂ} (hz : ∀ i, ‖z i‖ = 1)
    (h : (N → ℂ) →ₗ[ℝ] ℂ) :
    ∃ r : Option N → ℂ, (∀ i, ‖r i‖ = 1) ∧
      attach h z = r * axis N ‖h z‖ := by
  have m : ∃ u : ℂ, ‖u‖ = 1 ∧ h z = u * (‖h z‖ : ℂ) := by
    by_cases w : h z = 0
    · exact ⟨1,norm_one,by simp [w]⟩
    have ne := norm_ne_zero_iff.mpr w
    refine ⟨h z / (‖h z‖ : ℂ),?_,(div_mul_cancel₀ _ (Complex.ofReal_ne_zero.mpr ne)).symm⟩
    rw [norm_div,Complex.norm_real,Real.norm_eq_abs,abs_of_nonneg (norm_nonneg _),div_self ne]
  obtain ⟨u,hu,eq⟩ := m
  refine ⟨fun | none => u | some i => z i,?_,?_⟩
  · rintro (_|i)
    · exact hu
    · exact hz i
  funext i
  cases i
  · exact eq
  · exact (mul_one _).symm

end Unified.Tolerance
