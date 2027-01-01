import Unified.StepParameters

/-! A finite schedule independent of the generator. The auxiliary
steps can leave the observation interval. They occur only in the
algebraic parameterization of the extended solution. -/
noncomputable section
namespace Unified.FiniteTests

open Set SymmetryOrderLaw Matrix Contact Module
open scoped Matrix.Norms.Operator

variable {D : Type} [AddCommGroup D] [Module ℝ D] [FiniteDimensional ℝ D]
  {F : Type} [AddCommGroup F] [Module ℝ F] [FiniteDimensional ℝ F]

variable {I : Type} [Fintype I] [DecidableEq I]

attribute [local instance] finite_parameters

def grid (a h k : ℝ) : Set ℝ := {t | ∃ n m : ℕ, t = a + n*h + m*k}

theorem two_steps (I : Type) [Fintype I] [DecidableEq I]
    {a h k b : ℝ} {S : Set ℝ} (hs : Accumulates S) (hb : b ∈ S) (sub : S ⊆ grid a h k) :
    ∃ T : Set ℝ, T.Finite ∧ T ⊆ S ∧ b ∈ T ∧
      ∀ L : End ℝ (Mat I), Certificate L b T := by
  have repr (t : S) : ∃ n m : ℕ, (t : ℝ) = a + n*h + m*k := sub t.property
  choose n m eq using repr
  let R (t : S) := sample (I := I) (n t) (m t)
  obtain ⟨T,ft,inc,mem,q⟩ :=
    finite_selection hs hb R (fun t => polynomial_sample _ _) (generator I)
  refine ⟨T,ft,inc,mem,fun L => q L ?_⟩
  intro A d
  let z : Fin 3 → End ℝ (Mat I) := ![L,transition L h,transition L k]
  refine ⟨(A a,z),rfl,?_⟩
  intro t
  change (transition L k)^[m t] ((transition L h)^[n t] (A a)) = A t
  rw [shifted d,shifted d,eq]

def schedule (a δ : ℝ) (n : ℕ) := a + δ * Int.fract (n * Real.sqrt 2)

theorem schedule_inj {a δ : ℝ} (hd : 0 < δ) : Function.Injective (schedule a δ) := by
  intro m n e
  have f := mul_left_cancel₀ hd.ne' (add_left_cancel e)
  obtain ⟨z,hz⟩ := Int.fract_eq_fract.mp f
  by_contra ne
  have h : (m : ℤ) - n ≠ 0 := sub_ne_zero.mpr (by exact_mod_cast ne)
  apply (irrational_sqrt_two.intCast_mul h).ne_int z
  rw [Int.cast_sub,Int.cast_natCast,Int.cast_natCast,sub_mul,hz]

theorem schedule_range (a : ℝ) {δ : ℝ} (hd : 0 < δ) :
    range (schedule a δ) ⊆ Ico a (a+δ) := by
  rintro _ ⟨n,rfl⟩
  exact ⟨le_add_of_nonneg_right (mul_nonneg hd.le (Int.fract_nonneg _)),
    add_lt_add_left (mul_lt_of_lt_one_right hd (Int.fract_lt_one _)) _⟩

theorem schedule_grid (a δ : ℝ) : range (schedule a δ) ⊆
    grid a (δ * Real.sqrt 2) (-δ) := by
  rintro _ ⟨n,rfl⟩
  refine ⟨n,⌊n * Real.sqrt 2⌋₊,?_⟩
  have h : 0 ≤ (n : ℝ) * Real.sqrt 2 := by positivity
  have e : (⌊n * Real.sqrt 2⌋₊ : ℝ) = ⌊n * Real.sqrt 2⌋ := by
    rw [← Int.natCast_floor_eq_floor h,Int.cast_natCast]
  rw [schedule,Int.fract,e]
  ring

theorem uniform (I : Type) [Fintype I] [DecidableEq I] (a : ℝ) {δ : ℝ} (hd : 0 < δ) :
    ∃ T : Set ℝ, T.Finite ∧ T ⊆ range (schedule a δ) ∧ a ∈ T ∧
      ∀ L : End ℝ (Mat I), Certificate L a T := by
  have sub : range (schedule a δ) ⊆ Icc a (a+δ) :=
    (schedule_range a hd).trans Ico_subset_Icc_self
  have hs := bounded_samples (isCompact_Icc.isBounded.subset sub)
    (infinite_range_of_injective (schedule_inj hd))
  exact two_steps I hs ⟨0,by simp [schedule]⟩ (schedule_grid a δ)

end Unified.FiniteTests
