import Unified.RapidTolerance

/-! A bounded time domain also makes the obstruction purely
polynomial in the real time coordinate. -/
noncomputable section
namespace Unified.Nearby

open Set Filter Topology Matrix SymmetryOrderLaw Contact Tolerance
open scoped ComplexOrder Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I]
  {L : Mat I →ₗ[ℝ] Mat I} {A : ℝ → Mat I} {X Y : Mat I}
  {a c δ : ℝ} {f g ε : ℝ → ℝ} {J S : Set ℝ}

open Polynomial

def lowerPoly (T : Finset ℝ) (R : ℝ) : ℝ[X] :=
  ∏ a ∈ T, C R⁻¹ * (Polynomial.X - C a)

theorem poly_eval (T : Finset ℝ) (R t : ℝ) :
    (lowerPoly T R).eval t = ∏ a ∈ T, R⁻¹ * (t-a) := by
  simp only [lowerPoly,eval_prod,eval_mul,eval_sub,eval_X,eval_C]

theorem poly_nonzero (T : Finset ℝ) {R : ℝ} (p : 0 < R) :
    lowerPoly T R ≠ 0 := by
  apply Finset.prod_ne_zero_iff.mpr
  intro b _
  exact mul_ne_zero (C_ne_zero.mpr (inv_ne_zero p.ne')) (X_sub_C_ne_zero _)

theorem common_scale (T : Finset ℝ) (bd : Bornology.IsBounded S) :
    ∃ R : ℝ, 1 ≤ R ∧ ∀ t ∈ S, ∀ b ∈ T, |t-b| ≤ R := by
  obtain ⟨B,h⟩ := (bd.union T.finite_toSet.isBounded).exists_norm_le
  refine ⟨max 1 (B+B),le_max_left _ _,fun t ht b hb => ?_⟩
  rw [← Real.norm_eq_abs]
  exact ((norm_sub_le _ _).trans (add_le_add
    (h t (Or.inl ht)) (h b (Or.inr hb)))).trans (le_max_right _ _)

theorem poly_bound {T : Finset ℝ} {R t : ℝ} (p : 1 ≤ R)
    (b : ∀ u ∈ T, |t-u| ≤ R) (m : a ∈ T) :
    |(lowerPoly T R).eval t| ≤ 1 ∧ |(lowerPoly T R).eval t| ≤ |t-a| := by
  have z : 0 < R := zero_lt_one.trans_le p
  have u (x) (hx : x ∈ T) : |R⁻¹ * (t-x)| ≤ 1 := by
    rw [abs_mul,abs_of_pos (inv_pos.mpr z),inv_mul_le_iff₀ z,mul_one]
    exact b x hx
  rw [poly_eval,← Finset.mul_prod_erase _ _ m,abs_mul]
  have v : |∏ x ∈ T.erase a, R⁻¹ * (t-x)| ≤ 1 := by
    rw [Finset.abs_prod]
    exact Finset.prod_le_one (fun _ _ => abs_nonneg _) (fun x hx => u x (Finset.mem_of_mem_erase hx))
  have e := mul_le_of_le_one_right (abs_nonneg (R⁻¹ * (t-a))) v
  refine ⟨e.trans (u a m),e.trans ?_⟩
  rw [abs_mul,abs_of_pos (inv_pos.mpr z)]
  exact mul_le_of_le_one_left (abs_nonneg _) (inv_le_one_of_one_le₀ p)

end Unified.Nearby
