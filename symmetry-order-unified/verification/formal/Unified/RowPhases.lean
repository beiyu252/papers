import Unified.UnitaryCoordinates

/-! Only two Hermitian matrices are needed to choose the coordinates.
Repeated eigenvalues and zero off-diagonal entries require no exclusions. -/
noncomputable section
namespace Unified.Incidence

open Set Filter Topology Metric MeasureTheory Module
open scoped ENNReal ContDiff

open Matrix SymmetryOrderLaw Contact
open scoped ComplexOrder Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I]

variable {J : Type} [Fintype J]


open SymmetryOrder.Kraus (mixed)
variable {L : End ℝ (Mat I)} {A : ℝ → Mat I} {t : J → ℝ}

theorem choose_angle (z : ℂ) : ∃ u : ℂ, star u * u = 1 ∧ (z*u).im = 0 := by
  by_cases h : z = 0
  · exact ⟨1,by simp,by simp [h]⟩
  refine ⟨star z / (‖z‖ : ℂ),?_,?_⟩
  · have m : ‖star z / (‖z‖ : ℂ)‖ = 1 := by
      rw [norm_div,norm_star,Complex.norm_real,Real.norm_of_nonneg (norm_nonneg _)]
      exact div_self (norm_ne_zero_iff.mpr h)
    rw [Sampling.modulus,m,one_pow,Complex.ofReal_one]
  · rw [← mul_div_assoc,mul_comm z,Sampling.modulus,← Complex.ofReal_div,Complex.ofReal_im]

omit [Fintype I] [DecidableEq I] in
theorem diagonal_real {X : Mat I} (h : X.IsHermitian) (i : I) : (X i i).im = 0 :=
  Complex.conj_eq_iff_im.mp (congrFun (congrFun h i) i)

theorem set_row (a : I) {Y : Mat I} (h : Y.IsHermitian) :
    ∃ u : unitaryGroup I ℂ, (∀ x : I → ℂ, rotate u (diagonal x) = diagonal x) ∧
      ∀ j, (rotate u Y a j).im = 0 := by
  choose r hr vr using fun j => choose_angle (Y a j)
  let v (j : I) : ℂ := if j = a then 1 else r j
  have hv (j : I) : star (v j) * v j = 1 := by
    by_cases k : j = a
    · simp [v,k]
    · simpa only [v,if_neg k] using hr j
  have mem : diagonal v ∈ unitaryGroup I ℂ := by
    apply mem_unitaryGroup_iff.mpr
    change diagonal v * (diagonal v)ᴴ = 1
    rw [diagonal_conjTranspose,diagonal_mul_diagonal,← diagonal_one]
    exact congrArg diagonal (funext fun i => (mul_comm _ _).trans (hv i))
  let u : unitaryGroup I ℂ := ⟨diagonal v,mem⟩
  refine ⟨u,fun x => ?_,fun j => ?_⟩
  · change (diagonal v)ᴴ * diagonal x * diagonal v = _
    rw [diagonal_conjTranspose,diagonal_mul_diagonal,diagonal_mul_diagonal]
    apply congrArg diagonal
    funext i
    rw [Pi.star_apply,mul_right_comm,hv,one_mul]
  change (((diagonal v)ᴴ * Y * diagonal v) a j).im = _
  rw [diagonal_conjTranspose,mul_diagonal,diagonal_mul,Pi.star_apply,
    show v a = 1 by simp [v],star_one,one_mul]
  by_cases e : j = a
  · subst j
    simpa [v] using diagonal_real h a
  · simpa only [v,if_neg e] using vr j

end Unified.Incidence
