import SymmetryOrderLaw.Delay

/-!
The full matrix equation, including correlations with the clock, written
as a 2 by 2 array of auxiliary blocks in the logical basis. The rotation
acts on the X,Z blocks. The other two Pauli components remain fixed.
The clock acts by unitary conjugation on every output block.
-/

namespace SymmetryOrderLaw.Device

open Matrix Finset Real Ellipse
open scoped ComplexOrder Kronecker Matrix.Norms.Operator

noncomputable section

variable {e : Type} [Fintype e] [DecidableEq e]
variable (W : Wiring (Fin 2) e)

abbrev Cells (e : Type) := Fin 2 → Fin 2 → Mat e

def cells (R : Mat (Fin 2 × e)) : Cells e :=
  fun i j => Matrix.of fun a b => undo W R (i,a) (j,b)

def restore (K : Cells e) : Mat (Fin 2 × e) :=
  (W : Mat (Fin 2 × e)) * (Matrix.of fun i j => K i.1 j.1 i.2 j.2) *
    star (W : Mat (Fin 2 × e))

theorem cells_restore (K : Cells e) : cells W (restore W K) = K := by
  have h : undo W (restore W K) = Matrix.of fun i j => K i.1 j.1 i.2 j.2 := by
    unfold restore undo
    rw [← mul_assoc, ← mul_assoc, mem_unitaryGroup_iff'.mp W.property,
      one_mul, mul_assoc, mem_unitaryGroup_iff'.mp W.property, mul_one]
  unfold cells
  rw [h]
  rfl

theorem restore_cells (R : Mat (Fin 2 × e)) : restore W (cells W R) = R := by
  change (W : Mat (Fin 2 × e)) * undo W R * star (W : Mat (Fin 2 × e)) = R
  rw [undo, ← mul_assoc, ← mul_assoc, mem_unitaryGroup_iff.mp W.property, one_mul,
    mul_assoc, mem_unitaryGroup_iff.mp W.property, mul_one]

theorem cells_injective : Function.Injective (cells W) :=
  Function.LeftInverse.injective (f := cells W) (g := restore W) (restore_cells W)

def phaseX (t : ℝ) (K : Cells e) : Mat e :=
  cos (π*t/2) • (K 0 1 + K 1 0) + (3*sin (π*t/2)) • (K 0 0 - K 1 1)

def phaseZ (t : ℝ) (K : Cells e) : Mat e :=
  cos (π*t/2) • (K 0 0 - K 1 1) - (sin (π*t/2)/3) • (K 0 1 + K 1 0)

def turn (t : ℝ) (K : Cells e) : Cells e :=
  ![![(1/2:ℝ) • (K 0 0 + K 1 1 + phaseZ t K),
      (1/2:ℝ) • (phaseX t K + (K 0 1 - K 1 0))],
    ![(1/2:ℝ) • (phaseX t K - (K 0 1 - K 1 0)),
      (1/2:ℝ) • (K 0 0 + K 1 1 - phaseZ t K)]]

def spin (V : unitaryGroup e ℂ) (A : Mat e) : Mat e :=
  (V : Mat e) * A * star (V : Mat e)

theorem spin_trace (V : unitaryGroup e ℂ) (A : Mat e) : (spin V A).trace = A.trace := by
  rw [spin, trace_mul_cycle, mem_unitaryGroup_iff'.mp V.property, one_mul]

def advance (V : unitaryGroup e ℂ) (t : ℝ) (R : Mat (Fin 2 × e)) : Mat (Fin 2 × e) :=
  restore W (fun i j => spin V (turn t (cells W R) i j))

theorem cells_advance (V : unitaryGroup e ℂ) (t : ℝ) (R : Mat (Fin 2 × e)) (i j : Fin 2) :
    cells W (advance W V t R) i j = spin V (turn t (cells W R) i j) := by
  rw [advance, cells_restore]

theorem components {R : Mat (Fin 2 × e)} (hr : State R) :
    coords W R = (((cells W R 0 1).trace.re + (cells W R 1 0).trace.re),
      (cells W R 0 0).trace.re - (cells W R 1 1).trace.re) := by
  have h := test_marginal W 1 R
  rw [wired_one, reading, reading, one_mul, one_mul, hr.2] at h
  simp only [trace, diag_apply, Fin.sum_univ_two, Complex.add_re] at h
  have hm (i j : Fin 2) : (cells W R i j).trace = marginal W R i j := rfl
  simp only [coords, test_marginal, hm]
  apply Prod.ext <;>
    simp only [reading, trace, Matrix.diag_apply, Matrix.mul_apply, Fin.sum_univ_two] <;>
    simp [qubit, Complex.mul_re] <;> linarith

theorem advance_coords (V : unitaryGroup e ℂ) (t : ℝ)
    {R : Mat (Fin 2 × e)} (hr : State R) (ht : State (advance W V t R)) :
    coords W (advance W V t R) = step t (coords W R) := by
  rw [components W ht, components W hr]
  simp only [cells_advance, spin_trace, turn, Matrix.cons_val_zero, Matrix.cons_val_one, phaseX,
    phaseZ, trace_add, trace_sub, trace_smul, Complex.add_re, Complex.sub_re, Complex.smul_re,
    smul_eq_mul, step]
  exact Prod.ext (by dsimp; ring) (by dsimp; ring)

/-- Correlations and arbitrary internal clock unitaries are allowed. No
assumption on product structure or on intermediate states is needed. -/
theorem correlated_bound (V : unitaryGroup e ℂ) {R : Mat (Fin 2 × e)}
    (hr : State R) (ht : State (advance W V sampleTime R)) :
    (2 * reading (upper W) R - 1)^2 ≤ 41/45 ∧
      0 < reading (upper W) R ∧ reading (upper W) R < 1 := by
  have h : OneDelay W R (advance W V sampleTime R) :=
    congrArg Prod.fst (advance_coords W V _ hr ht)
  exact ⟨one_delay_bound W hr ht h, no_certain_input W hr ht h⟩

theorem cells_product (u : Point) (B : Mat e) (i j : Fin 2) :
    cells W (wired W (qubit u) B) i j = qubit u i j • B := by
  ext a b
  simp only [cells, of_apply, undo_wired, kronecker_apply, Matrix.smul_apply, smul_eq_mul]

theorem turn_product (u : Point) (B : Mat e) (t : ℝ) (i j : Fin 2) :
    turn t (cells W (wired W (qubit u) B)) i j = qubit (step t u) i j • B := by
  ext a b
  fin_cases i <;> fin_cases j <;>
    simp only [turn, phaseX, phaseZ, cells_product] <;>
    simp [step, qubit, Complex.real_smul] <;> ring

theorem advance_product (V : unitaryGroup e ℂ) (u : Point) (B : Mat e) (t : ℝ) :
    advance W V t (wired W (qubit u) B) = wired W (qubit (step t u)) (spin V B) := by
  apply cells_injective W
  funext i j
  rw [cells_advance, turn_product, cells_product]
  simp only [spin, mul_smul_comm, smul_mul_assoc]

theorem spin_blank (V : unitaryGroup e ℂ) : spin V (blank e) = blank e := by
  rw [spin, blank, mul_smul_comm, mul_one, smul_mul_assoc, mem_unitaryGroup_iff.mp V.property]

theorem advance_joint (V : unitaryGroup e ℂ) (t s : ℝ) :
    advance W V t (joint W (blank e) s) = joint W (blank e) (t+s) := by
  rw [joint, joint, advance_product, spin_blank, orbit, orbit, step_add]

theorem through_signal (V : unitaryGroup e ℂ) (u : Point) (t s : ℝ) :
    advance W V t (wired W (path u s) (blank e)) =
      wired W (path u (t+s)) (blank e) := by
  rw [path, path, advance_product, spin_blank, step_add]

end

end SymmetryOrderLaw.Device
