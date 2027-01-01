import Unified.LogEquation

/-! A scalar equation for the physical entropy level. The auxiliary
lists are not ordered. Every valid list is supported on actual eigenvalues. -/
noncomputable section
namespace Unified.Incidence

open Set Filter Topology Metric MeasureTheory Module
open scoped ENNReal ContDiff

variable {P E : Type} [NormedAddCommGroup P] [NormedSpace ℝ P]
  [NormedAddCommGroup E] [NormedSpace ℝ E]

open Matrix SymmetryOrderLaw Contact
open scoped Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I]

def complexEq (z : ℂ) := both z.re z.im

theorem complex_zero {z : ℂ} : complexEq z = 0 ↔ z = 0 := by
  rw [complexEq,both_zero]
  exact ⟨fun h => Complex.ext h.1 h.2,by rintro rfl; simp⟩

def selfAdjoint (A : Mat I) :=
  combine fun k : I × I => complexEq (Aᴴ k.1 k.2 - A k.1 k.2)

omit [DecidableEq I] in
theorem adjoint_zero {A : Mat I} : selfAdjoint A = 0 ↔ A.IsHermitian := by
  rw [selfAdjoint,combine_zero]
  simp only [complex_zero,sub_eq_zero]
  exact ⟨fun h => Matrix.ext fun i j => h (i,j),fun h k => congrFun (congrFun h k.1) k.2⟩

abbrev Cut (I : Type) [Fintype I] := Fin (2 * Fintype.card I + 1)

def momentsEq (A : Mat I) (x : I → ℝ) :=
  combine fun n : Cut I => (∑ i, (x i) ^ (n : ℕ)) - (A ^ (n : ℕ)).trace.re

def residual (A : Mat I) (c : ℝ) (x w : I → ℝ) :=
  both (selfAdjoint A) (both (A.trace.re - 1)
    (both (momentsEq A x) (both (combine fun i => logEq (x i) (w i))
      ((∑ i, x i * w i) - natural I c))))

variable {A : Mat I} {x w : I → ℝ} {c : ℝ}

theorem moment_zero (h : A.IsHermitian) (z : momentsEq A x = 0) (n : ℕ) :
    ∑ i, x i ^ n = ∑ i, h.eigenvalues i ^ n := by
  rw [momentsEq,combine_zero] at z
  refine finite_powers ?_ n
  intro m hm
  rw [← trace_moment h]
  exact sub_eq_zero.mp (z ⟨m,Nat.lt_succ_of_le hm⟩)

theorem residual_zero : residual A c x w = 0 ↔
    A.IsHermitian ∧ A.trace.re = 1 ∧ momentsEq A x = 0 ∧
      (∀ i, 0 ≤ x i ∧ w i = Real.log (x i)) ∧ ∑ i, x i * w i = natural I c := by
  simp only [residual,both_zero,adjoint_zero,combine_zero,log_zero,sub_eq_zero]

theorem sound (z : residual A c x w = 0) :
    Reading A c ∧ (∀ i, w i = Real.log (x i)) ∧
      ∀ h : A.IsHermitian, ∀ i, ∃ j, x i = h.eigenvalues j := by
  obtain ⟨h,tr,e,q,u⟩ := residual_zero.mp z
  have p := moment_zero h e
  refine ⟨?_,fun i => (q i).2,fun _ i => Splitting.locate p i⟩
  have v : State A := by
    refine ⟨h.posSemidef_iff_eigenvalues_nonneg.mpr ?_,tr⟩
    intro i
    obtain ⟨j,hj⟩ := Splitting.locate (fun n => (p n).symm) i
    change 0 ≤ h.eigenvalues i
    rw [hj]
    exact (q j).1
  apply (read_iff v c).mpr
  exact (all_statistics p (fun t => t * Real.log t)).symm.trans
    ((Finset.sum_congr rfl fun i _ => congrArg (x i * ·) (q i).2.symm).trans u)

theorem complete (r : Reading A c) :
    residual A c r.choose.1.1.eigenvalues (fun i => Real.log (r.choose.1.1.eigenvalues i)) = 0 := by
  have v := r.choose
  refine residual_zero.mpr ⟨v.1.1,v.2,?_,fun i => ⟨v.1.eigenvalues_nonneg i,rfl⟩,
    (read_iff v c).mp r⟩
  rw [momentsEq,combine_zero]
  exact fun n => sub_eq_zero.mpr (trace_moment v.1.1 _).symm

end Unified.Incidence
