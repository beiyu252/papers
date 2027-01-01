import Unified.NoetherianTests

/-! Polynomials in the matrix entries for Hermiticity, power sums
and stationarity. Adjoint is linear over the reals. -/
noncomputable section
namespace Unified.FiniteTests

open Set SymmetryOrderLaw Matrix Contact Module
open scoped Matrix.Norms.Operator

variable {D : Type} [AddCommGroup D] [Module ℝ D] [FiniteDimensional ℝ D]
  {F : Type} [AddCommGroup F] [Module ℝ F] [FiniteDimensional ℝ F]

variable {I : Type} [Fintype I] [DecidableEq I]

def Entries (A : D → Mat I) : Prop := ∀ i j, Poly (fun x => A x i j)

omit [DecidableEq I] [Fintype I] in
theorem Vector.entries {A : D → Mat I} (h : Vector A) : Entries A :=
  fun i j => h (Matrix.entryLinearMap ℝ ℂ i j)

omit [DecidableEq I] [Fintype I] in
theorem Vector.adjoint {A : D → Mat I} (h : Vector A) : Entries (fun x => (A x)ᴴ) := by
  let adj : Mat I →ₗ[ℝ] Mat I :=
    { toFun := star
      map_add' := star_add
      map_smul' := by intro r X; simp only [RingHom.id_apply,star_smul,star_trivial] }
  exact fun i j => h ((Matrix.entryLinearMap ℝ ℂ i j).comp adj)

omit [DecidableEq I] in
theorem Entries.mul {A B : D → Mat I} (ha : Entries A) (hb : Entries B) :
    Entries (fun x => A x * B x) := by
  intro i j
  simp only [Matrix.mul_apply]
  exact poly_sum fun k => (ha i k).mul (hb k j)

theorem Entries.pow {A : D → Mat I} (ha : Entries A) (n : ℕ) :
    Entries (fun x => A x ^ n) := by
  induction n with
  | zero => simp only [pow_zero]; exact fun i j => const _
  | succ n ih => simp only [pow_succ]; exact ih.mul ha

omit [DecidableEq I] in
theorem Entries.trace {A : D → Mat I} (ha : Entries A) :
    Poly (fun x => (A x).trace) := poly_sum fun i => ha i i

def test (A : Mat I) (r : ℕ → ℂ) : (I × I) ⊕ ℕ → ℂ
  | .inl (i,j) => Aᴴ i j - A i j
  | .inr n => r n

omit [DecidableEq I] [Fintype I] in
theorem test_iff {A : Mat I} {r : ℕ → ℂ} :
    (∀ k, test A r k = 0) ↔ A.IsHermitian ∧ ∀ n, r n = 0 := by
  constructor
  · exact fun h => ⟨Matrix.ext fun i j => sub_eq_zero.mp (h (.inl (i,j))),
      fun n => h (.inr n)⟩
  · rintro ⟨h,g⟩ (⟨i,j⟩|n)
    · exact sub_eq_zero.mpr (congrFun (congrFun h i) j)
    · exact g n

omit [DecidableEq I] [Fintype I] in
theorem select_tests {K : Type} {A : K → D → Mat I} (ha : ∀ t, Vector (A t))
    {r : K → D → ℕ → ℂ} (hr : ∀ t n, Poly (fun x => r t x n)) :
    ∃ T : Set K, T.Finite ∧ ∀ x : D,
      (∀ t ∈ T, (A t x).IsHermitian ∧ ∀ n, r t x n = 0) →
      ∀ t, (A t x).IsHermitian ∧ ∀ n, r t x n = 0 := by
  have p : ∀ t k, Poly (fun x => test (A t x) (r t x) k) := by
    rintro t (⟨i,j⟩|n)
    · exact ((ha t).adjoint i j).sub ((ha t).entries i j)
    · exact hr t n
  obtain ⟨T,ht,h⟩ := compress p
  exact ⟨T,ht,fun x he t => test_iff.mp (h x (fun u hu => test_iff.mpr (he u hu)) t)⟩

end Unified.FiniteTests
