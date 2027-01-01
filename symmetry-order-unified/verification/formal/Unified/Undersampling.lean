import Unified.OffDiagonalSignal

/-! The sample constraints are linear in a Hermitian seed and one
real offset. Velocity constraints can be added separately. -/
noncomputable section
namespace Unified.Lower

open Set Filter Topology Matrix SymmetryOrderLaw Contact Module Incidence
open scoped Matrix.Norms.Operator ComplexOrder

variable {I : Type} [Fintype I] [DecidableEq I]

variable {J K : Type} [Fintype J] [Fintype K]

def slope (X : Mat I) (t : ℝ) := total I (speed (spin t X))

def tests (I : Type) [Fintype I] (t : J → ℝ) (u : K → ℝ) :
    Herm I × ℝ →ₗ[ℝ] (I → ℝ) × (J → ℝ) × (K → ℝ) where
  toFun z := (fun i => (z.1.val i i).re,fun j => amplitude z.1.val z.2 (t j),
    fun k => slope z.1.val (u k))
  map_add' x y := by
    apply Prod.ext
    · rfl
    apply Prod.ext
    · funext j
      change amplitude (x.1.val + y.1.val) (x.2+y.2) (t j) =
        amplitude x.1.val x.2 (t j) + amplitude y.1.val y.2 (t j)
      simp only [amplitude,map_add]
      ring
    · funext k
      change slope (x.1.val + y.1.val) (u k) = slope x.1.val (u k) + slope y.1.val (u k)
      simp only [slope,map_add]
  map_smul' r x := by
    apply Prod.ext
    · funext i; exact Complex.smul_re _ _
    apply Prod.ext
    · funext j
      change amplitude (r • x.1.val) (r*x.2) (t j) = r * amplitude x.1.val x.2 (t j)
      simp only [amplitude,map_smul,smul_eq_mul,mul_add]
    · funext k
      change slope (r • x.1.val) (u k) = r • slope x.1.val (u k)
      simp only [slope,map_smul]

omit [DecidableEq I] in
theorem invisible (I : Type) [Fintype I] (t : J → ℝ) (u : K → ℝ)
    (few : Fintype.card I + (Fintype.card J + Fintype.card K) ≤ Fintype.card I ^ 2) :
    ∃ (X : Mat I) (b : ℝ), X.IsHermitian ∧ (∀ i, X i i = 0) ∧
      (∀ j, amplitude X b (t j) = 0) ∧ (∀ k, slope X (u k) = 0) ∧
      ∃ s, amplitude X b s ≠ 0 := by
  have ne : ¬ Function.Injective (tests I t u) := by
    intro h
    have l := LinearMap.finrank_le_finrank_of_injective h
    rw [finrank_prod,herm_dimension,finrank_self,finrank_prod,finrank_prod,
      finrank_pi,finrank_pi,finrank_pi] at l
    omega
  rw [← LinearMap.ker_eq_bot,LinearMap.ker_eq_bot'] at ne
  push Not at ne
  obtain ⟨⟨X,b⟩,z,n⟩ := ne
  have h : X.val.IsHermitian := X.property
  have diag (i : I) : X.val i i = 0 := by
    apply Complex.ext
    · exact congrFun (congrArg Prod.fst z) i
    · exact Complex.conj_eq_iff_im.mp (h.apply i i)
  refine ⟨X.val,b,h,diag,fun j => congrFun (congrArg (fun y => y.2.1) z) j,
    fun k => congrFun (congrArg (fun y => y.2.2) z) k,?_⟩
  by_contra! all
  have xz : X.val = 0 := by
    apply Matrix.ext
    intro i j
    rcases eq_or_ne i j with rfl|ij
    · exact diag i
    exact amplitude_zero h all i j ij
  have bz := all 0
  rw [amplitude,xz,map_zero,map_zero,zero_add] at bz
  exact n (Prod.ext (Subtype.ext xz) bz)

end Unified.Lower
