import Unified.JointForms
import Unified.SquareGap

/-! No perturbation is introduced when the two quadratic forms have a
common null direction. Their quotient is realized by a linear complement. -/
noncomputable section
namespace Unified.Pencil
open Set Submodule

variable {V : Type*} [AddCommGroup V] [Module ℝ V]

def Forms.restrict (B : Forms V) (U : Submodule ℝ V) : Forms U where
  P := B.P.compl₁₂ U.subtype U.subtype
  Q := B.Q.compl₁₂ U.subtype U.subtype
  ps x y := B.ps x y
  qs x y := B.qs x y
  pn x := B.pn x
  qn x := B.qn x

theorem radical (P : V →ₗ[ℝ] V →ₗ[ℝ] ℝ)
    (sym : ∀ x y, P x y = P y x) (pos : ∀ x, 0 ≤ P x x)
    {x : V} (h : P x x = 0) : P x = 0 := by
  ext y
  change P x y = 0
  have small : (P x y)^2 ≤ (P y y)*0 := by
    refine Cosmos.parabola (le_refl 0) (fun r => ?_)
    have p := pos (y-r • x)
    simp only [map_sub,map_smul,LinearMap.sub_apply,LinearMap.smul_apply,smul_eq_mul,h,
      sym y x] at p
    linarith
  nlinarith [sq_nonneg (P x y)]

variable (B : Forms V)

def common (B : Forms V) := LinearMap.ker B.P ⊓ LinearMap.ker B.Q

theorem null_iff (x : V) : B.P x x + B.Q x x = 0 ↔ x ∈ common B := by
  constructor
  · intro hz
    obtain ⟨a,b⟩ := (add_eq_zero_iff_of_nonneg (B.pn x) (B.qn x)).mp hz
    exact ⟨radical B.P B.ps B.pn a,radical B.Q B.qs B.qn b⟩
  · rintro ⟨p,q⟩
    change B.P x = 0 at p
    change B.Q x = 0 at q
    simp [p,q]

theorem positive_diagonal [FiniteDimensional ℝ V]
    (definite : ∀ x, B.P x x + B.Q x x = 0 → x = 0) : Nonempty (Diagonal B) := by
  letI h : InnerProductSpace.Core ℝ V := {
    inner x y := B.P x y + B.Q x y
    conj_inner_symm x y := by
      change B.P y x + B.Q y x = B.P x y + B.Q x y
      rw [B.ps,B.qs]
    re_inner_nonneg x := add_nonneg (B.pn x) (B.qn x)
    add_left x y z := by
      change B.P (x+y) z + B.Q (x+y) z = _ + _
      simp only [map_add,LinearMap.add_apply]
      ring
    smul_left x y a := by
      change B.P (a • x) y + B.Q (a • x) y = a * (B.P x y + B.Q x y)
      simp only [map_smul,LinearMap.smul_apply,smul_eq_mul,mul_add]
    definite := definite
  }
  letI := InnerProductSpace.Core.toNormedAddCommGroup (𝕜 := ℝ) (F := V)
  letI := InnerProductSpace.ofCore h
  exact normalized_model B fun _ => rfl

theorem equal_squares (P : V →ₗ[ℝ] V →ₗ[ℝ] ℝ) (sym : ∀ x y, P x y = P y x)
    {x y : V} (h : x-y ∈ LinearMap.ker P) : P x x = P y y := by
  rw [LinearMap.mem_ker,map_sub,sub_eq_zero] at h
  rw [h,sym y x,h]

theorem finite_diagonal [FiniteDimensional ℝ V] : Nonempty (Diagonal B) := by
  obtain ⟨U,c⟩ := Submodule.exists_isCompl (common B)
  have definite (x : U) (z : (B.restrict U).P x x + (B.restrict U).Q x x = 0) : x = 0 := by
    exact Subtype.ext (Submodule.disjoint_def.mp c.disjoint x ((null_iff B _).mp z) x.property)
  obtain ⟨D⟩ := positive_diagonal _ definite
  let f := U.linearProjOfIsCompl (common B) c.symm
  have inv (x : V) : x - (f x : V) ∈ common B := by
    rw [← linearProjOfIsCompl_apply_eq_zero_iff c.symm,map_sub,
      linearProjOfIsCompl_apply_left,sub_self]
  refine ⟨D.n,D.s,D.r.comp f,D.onto.comp (linearProjOfIsCompl_surjective c.symm),?_,?_⟩
  · exact fun x => (equal_squares B.P B.ps (inv x).1).trans (D.first (f x))
  · exact fun x => (equal_squares B.Q B.qs (inv x).2).trans (D.second (f x))

end Unified.Pencil
