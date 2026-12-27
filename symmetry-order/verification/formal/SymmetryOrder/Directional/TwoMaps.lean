import SymmetryOrder.Directional.Cofactor

noncomputable section

open Real

namespace SymmetryOrder.Directional.Axes.Two

/-!
# Orthogonal coordinates for two independent obstructions

P is the three-dimensional part producing the marked determinant.
Z is its kernel for the polarized bilinear form. The six-reading
quadratic norm has no cross term between P and Z.
-/

abbrev Three := Fin 3 → ℝ
abbrev Tests := Six ℝ →ₗ[ℝ] (Fin 2 → ℝ)

def onPlane : Three →ₗ[ℝ] Six ℝ where
  toFun a := pack (a 0+a 1) (a 0-a 1) (-(2/3)*a 0) (a 2) 0 0
  map_add' a b := by ext i; fin_cases i <;> simp [pack] <;> ring
  map_smul' r a := by ext i; fin_cases i <;> simp [pack] <;> ring

def outside : Three →ₗ[ℝ] Six ℝ where
  toFun b := pack 0 0 (b 0) 0 (b 1) (b 2)
  map_add' a b := by ext i; fin_cases i <;> simp [pack]
  map_smul' r a := by ext i; fin_cases i <;> simp [pack]

def channels : Six ℝ →ₗ[ℝ] Six ℝ where
  toFun := read
  map_add' a b := by ext i; fin_cases i <;> simp [read,pack] <;> ring
  map_smul' r a := by ext i; fin_cases i <;> simp [read,pack] <;> ring

theorem kernel (L : Three →ₗ[ℝ] (Fin 2 → ℝ)) :
    ∃ z, z ≠ 0 ∧ L z = 0 := by
  have h : ¬ Function.Injective L := by
    intro hi
    have he := LinearMap.finrank_le_finrank_of_injective hi
    simp [Three] at he
  obtain ⟨z,hz,hne⟩ := (Submodule.ne_bot_iff _).mp (mt LinearMap.ker_eq_bot.mp h)
  exact ⟨z,hne,LinearMap.mem_ker.mp hz⟩

def weight (b : Three) := 3*b 0^2 + 4*b 1^2 + 4*b 2^2

theorem strictly {z : Three} (nz : z ≠ 0) : 0 < weight z := by
  by_contra! h
  unfold weight at h
  apply nz
  funext i
  change z i = 0
  have e : z 0 = 0 ∧ z 1 = 0 ∧ z 2 = 0 := by
    refine ⟨?_,?_,?_⟩ <;> nlinarith [sq_nonneg (z 0),sq_nonneg (z 1),sq_nonneg (z 2)]
  fin_cases i
  · exact e.1
  · exact e.2.1
  · exact e.2.2

def marked (z : Six ℝ) := z 0*z 1-z 3^2

theorem diagonal (a b : Three) :
    square (read (onPlane a+outside b)) =
      (20/3*a 0^2+4*(a 1^2+a 2^2)+weight b)/15 ∧
    marked (onPlane a+outside b) = a 0^2-a 1^2-a 2^2 := by
  rw [energy]
  simp [onPlane,outside,marked,weight,theta,frobenius]
  constructor <;> ring

end SymmetryOrder.Directional.Axes.Two
