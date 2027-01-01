import Unified.PositiveCube
import Unified.SignalStates

/-! A linear embedding of homogeneous coordinates. The hyperplane
with first coordinate one maps to trace one. -/
noncomputable section
namespace Unified.Relations

open Set Module SymmetryOrderLaw Window Matrix Incidence
open scoped Matrix.Norms.Operator ComplexOrder

variable {I : Type} [Fintype I] [DecidableEq I] {n : ℕ}

abbrev lengthN (I : Type) [Fintype I] [DecidableEq I] := finrank ℝ (Tangent I)

def place (I : Type) [Fintype I] [DecidableEq I] (C : ℝ) :
    Coeff (lengthN I + 1) →ₗ[ℝ] Mat I :=
  Lower.weight I C • ((LinearMap.proj 0).smulRight (C • (1 : Mat I)) +
    (outputMap I).comp (LinearMap.funLeft ℝ ℝ Fin.succ))

variable [Nonempty I] {C : ℝ}

omit [Nonempty I] in
theorem place_val (C : ℝ) (x : Coeff (lengthN I + 1)) :
    place I C x = Lower.weight I C • (x 0 • C • (1 : Mat I) +
      outputMap I (fun i => x i.succ)) := rfl

theorem place_trace (h : 0 < C) (x : Coeff (lengthN I + 1)) :
    (place I C x).trace.re = x 0 := by
  have z : (outputMap I (fun i => x i.succ)).trace.re = 0 :=
    ((zBasis I).symm (fun i => x i.succ)).property
  have nz : (Fintype.card I : ℝ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  rw [place_val]
  simp only [trace_smul,trace_add,trace_one,Complex.smul_re,Complex.add_re,
    z,add_zero,smul_eq_mul,Complex.natCast_re,Lower.weight]
  field_simp

theorem place_injective (p : 0 < C) : Function.Injective (place I C) := by
  intro x y e
  have z : x 0 = y 0 := by rw [← place_trace p x,← place_trace p y,e]
  rw [place_val,place_val,z] at e
  have b := add_left_cancel (smul_right_injective _ (Lower.weight_pos (I := I) p).ne' e)
  have h : (fun i : Fin (lengthN I) => x i.succ) = (fun i => y i.succ) :=
    (zBasis I).symm.injective (Subtype.ext (Subtype.ext b))
  exact funext fun i => Fin.cases z (fun j => congrFun h j) i

theorem cube_image (I : Type) [Fintype I] [DecidableEq I] [Nonempty I] :
    ∃ D : Coeff (lengthN I + 1) →ₗ[ℝ] Mat I, Function.Injective D ∧
      ∀ x, x 0 = 1 → (∀ i, x i ∈ Icc (0:ℝ) 1) → State (D x) ∧ (D x).PosDef := by
  obtain ⟨C,p,h⟩ := cube I
  refine ⟨place I C,place_injective p,fun x x0 xc => ?_⟩
  have v : (place I C x).PosDef := by
    rw [place_val,x0,one_smul]
    exact (h _ (fun i => xc i.succ)).smul (Lower.weight_pos p)
  exact ⟨⟨v.posSemidef,(place_trace p x).trans x0⟩,v⟩

end Unified.Relations
