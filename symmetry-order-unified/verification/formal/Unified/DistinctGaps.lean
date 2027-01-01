import Unified.HermitianSpace
import Unified.FixedDimension

/-! A diagonal clock in d dimensions with d(d-1) distinct
nonzero ordered frequency differences. -/
noncomputable section
namespace Unified.Lower

open Set Filter Topology Matrix SymmetryOrderLaw Contact Module Incidence
open scoped Matrix.Norms.Operator ComplexOrder

def tone (m : ℕ) : ℝ := m * Real.sqrt 2 + (m : ℝ)^2

theorem separate {i j k l : ℕ} (eq : tone i - tone j = tone k - tone l) :
    i+l = k+j ∧ (i : ℝ)^2 - (j:ℝ)^2 = (k : ℝ)^2 - (l:ℝ)^2 := by
  unfold tone at eq
  have z : (i : ℤ) + l - k - j = 0 := by
    by_contra nz
    apply (irrational_sqrt_two.intCast_mul nz).ne_int
      ((k:ℤ)^2 - (l:ℤ)^2 - (i:ℤ)^2 + (j:ℤ)^2)
    push_cast
    linarith
  have e : (i : ℝ) + l - k - j = 0 := by exact_mod_cast z
  have r := congrArg (fun x : ℝ => x * Real.sqrt 2) e
  exact ⟨by omega,by dsimp at r; linarith⟩

theorem unique_tone {i j k l : ℕ} (ne : i ≠ j) (eq : tone i - tone j = tone k - tone l) :
    i = k ∧ j = l := by
  obtain ⟨h,u⟩ := separate eq
  have d : (i : ℝ) - j = k - l := by
    have v : (i : ℝ) + l = k + j := by exact_mod_cast h
    linarith
  have nz : (i : ℝ) - j ≠ 0 := sub_ne_zero.mpr (by exact_mod_cast ne)
  rw [sq_sub_sq,sq_sub_sq,← d] at u
  have a := mul_right_cancel₀ nz u
  have p : (i : ℝ) = k := by linarith
  have q : (j : ℝ) = l := by linarith
  exact ⟨by exact_mod_cast p, by exact_mod_cast q⟩

variable {I : Type} [Fintype I]

def pitch (i : I) := tone (Fintype.equivFin I i).val
def gap (i j : I) := pitch i - pitch j

theorem unique_gap {i j k l : I} (n : i ≠ j) (e : gap i j = gap k l) :
    i = k ∧ j = l := by
  have inj : Function.Injective (fun x : I => (Fintype.equivFin I x).val) :=
    Fin.val_injective.comp (Fintype.equivFin I).injective
  have s := unique_tone (inj.ne n) e
  exact ⟨inj s.1,inj s.2⟩

theorem nonzero_gap {i j : I} (n : i ≠ j) : gap i j ≠ 0 := by
  intro e
  exact n (unique_gap (i := i) (j := j) (k := j) (l := j) n
    (by rw [e,gap,sub_self])).1

end Unified.Lower
