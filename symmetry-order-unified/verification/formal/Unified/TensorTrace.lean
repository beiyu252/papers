import Mathlib.Data.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.LinearAlgebra.Dimension.Constructions

/-! The number of TT amplitudes is derived from momentum transversality
and vanishing trace. The six coordinates are xx, yy, zz, xy, xz, yz. -/
noncomputable section
namespace Unified.Polarization
open Module

abbrev Triple := ℝ × ℝ × ℝ
abbrev Six := Triple × Triple

def constraints (a b c : ℝ) : Six →ₗ[ℝ] Triple × ℝ where
  toFun v :=
    ((v.1.1*a+v.2.1*b+v.2.2.1*c,
      v.2.1*a+v.1.2.1*b+v.2.2.2*c,
      v.2.2.1*a+v.2.2.2*b+v.1.2.2*c),
      v.1.1+v.1.2.1+v.1.2.2)
  map_add' x y := by ext <;> simp <;> ring
  map_smul' r x := by ext <;> simp <;> ring

def entry (N D s x y a b δ : ℝ) :=
  (2*N*(x*b+a*y)-2*D*a*b+(s*N-D)*(N*δ-a*b))/(2*N^2)

def solve (a b c x y z s : ℝ) : Six :=
  let L := entry (a^2+b^2+c^2) (x*a+y*b+z*c) s
  ((L x x a a 1,L y y b b 1,L z z c c 1),(L x y a b 0,L x z a c 0,L y z b c 0))

theorem onto {a b c : ℝ} (nz : 0 < a^2+b^2+c^2) :
    Function.Surjective (constraints a b c) := by
  rintro ⟨⟨x,y,z⟩,s⟩
  refine ⟨solve a b c x y z s,?_⟩
  ext <;> simp only [constraints,solve,entry,LinearMap.coe_mk,AddHom.coe_mk] <;>
    field_simp [nz.ne'] <;> ring

theorem two_modes {a b c : ℝ} (nz : 0 < a^2+b^2+c^2) :
    finrank ℝ (LinearMap.ker (constraints a b c)) = 2 := by
  have e := LinearMap.finrank_range_add_finrank_ker (constraints a b c)
  rw [LinearMap.range_eq_top.mpr (onto nz),finrank_top] at e
  simp only [Six,Triple,Module.finrank_prod,Module.finrank_self] at e
  change 4 + finrank ℝ (LinearMap.ker (constraints a b c)) = 6 at e
  exact Nat.add_left_cancel (show 4 + finrank ℝ (LinearMap.ker (constraints a b c)) = 4 + 2 from e)

end Unified.Polarization
