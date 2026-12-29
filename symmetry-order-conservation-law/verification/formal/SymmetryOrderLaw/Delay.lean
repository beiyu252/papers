import SymmetryOrderLaw.Joint
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan

/-!
One positive delay rules out certain conditional inputs. No product
assumption is placed on the two whole states. The only dynamical input
to the bound is one observable's evolution for this particular delay.
-/

namespace SymmetryOrderLaw.Device

open Matrix Finset Real Ellipse
open scoped ComplexOrder Kronecker Matrix.Norms.Operator

noncomputable section

variable {e : Type} [Fintype e] [DecidableEq e]
variable (W : Wiring (Fin 2) e)

def sampleTime : ℝ := 2 * arctan (1/9) / π

theorem sampleTime_pos : 0 < sampleTime :=
  div_pos (mul_pos (by norm_num) (arctan_pos.mpr (by norm_num))) Real.pi_pos

theorem sample_identity (u : Point) :
    (2 * readPlus u - 1)^2 = 41/45 * (step sampleTime u).1^2 := by
  have h : π * sampleTime / 2 = arctan (1/9) := by
    unfold sampleTime
    field_simp [Real.pi_ne_zero]
  simp only [readPlus, step, h, Real.sin_arctan, Real.cos_arctan]
  rw [show 2 * ((1 + (3*u.1+u.2)/√10) / 2) - 1 =
    (3*u.1+u.2)/√10 by ring]
  rw [show u.1 * (1 / √(1+(1/9)^2)) + 3*u.2 * ((1/9) / √(1+(1/9)^2)) =
    (u.1+u.2/3) / √(1+(1/9)^2) by ring]
  rw [div_pow, div_pow, Real.sq_sqrt (by norm_num), Real.sq_sqrt (by norm_num)]
  ring

/-- X and Z components of the decoded signal, with arbitrary correlations. -/
def coords (R : Mat (Fin 2 × e)) : Point :=
  (2 * reading (wired W (qubit (1,0)) 1) R - 1,
   2 * reading (wired W (qubit (0,1)) 1) R - 1)

theorem rotated_read (A : Bit) (ha : A.trace.re = 1) (u : Point) :
    reading (qubit u) A = (1 +
      u.1 * (2 * reading (qubit (1,0)) A - 1) +
      u.2 * (2 * reading (qubit (0,1)) A - 1)) / 2 := by
  simp only [trace, diag_apply, Fin.sum_univ_two, Complex.add_re] at ha
  simp only [reading, trace, Matrix.diag_apply, Matrix.mul_apply, Fin.sum_univ_two]
  simp [qubit, Complex.mul_re]
  linear_combination (1-u.1-u.2) / 2 * ha

variable {R T : Mat (Fin 2 × e)}

theorem signal_expectation (hr : State R) (u : Point) :
    reading (wired W (qubit u) 1) R =
      (1 + u.1 * (coords W R).1 + u.2 * (coords W R).2) / 2 := by
  have h := test_marginal W 1 R
  rw [wired_one, reading, reading, one_mul, one_mul, hr.2] at h
  simp only [coords, test_marginal]
  exact rotated_read _ h.symm u

theorem upper_reading (hr : State R) :
    reading (upper W) R = readPlus (coords W R) := by
  rw [upper, signal_expectation W hr]
  unfold readPlus normal
  ring

theorem projection_nonnegative (hr : State R) {u : Point} (hu : radiusSq u = 1) :
    0 ≤ reading (wired W (qubit u) 1) R := by
  let P := wired W (qubit u) 1
  have hp : Pᴴ = P := wired_hermitian W (hermitian u) isHermitian_one
  have pp : P * P = P := by
    simp only [P, wired_mul, frozen_projector u hu, one_mul]
  have h := (hr.1.conjTranspose_mul_mul_same P).trace_nonneg
  rw [hp, trace_mul_cycle, pp] at h
  exact (Complex.nonneg_iff.mp h).1

theorem coord_bound (hr : State R) : (coords W R).1^2 ≤ 1 := by
  have hp := projection_nonnegative W hr (u := (1,0)) (by norm_num [radiusSq])
  have hm := projection_nonnegative W hr (u := (-1,0)) (by norm_num [radiusSq])
  rw [signal_expectation W hr] at hp hm
  simp only [one_mul, neg_mul, zero_mul, add_zero] at hp hm
  nlinarith

/-- A single delayed X-coordinate equation, required for all the inputs
to which the operational conclusion is applied. -/
def OneDelay (R T : Mat (Fin 2 × e)) : Prop :=
  (coords W T).1 = (step sampleTime (coords W R)).1

theorem one_delay_bound (hr : State R) (ht : State T) (h : OneDelay W R T) :
    (2 * reading (upper W) R - 1)^2 ≤ 41/45 := by
  rw [upper_reading W hr, sample_identity, ← h]
  exact mul_le_of_le_one_right (by norm_num) (coord_bound W ht)

theorem no_certain_input (hr : State R) (ht : State T) (h : OneDelay W R T) :
    0 < reading (upper W) R ∧ reading (upper W) R < 1 := by
  have hk := one_delay_bound W hr ht h
  constructor <;> nlinarith

theorem coords_product {B : Mat e} (hb : State B) (u : Point) :
    coords W (wired W (qubit u) B) = u := by
  simp only [coords, wired_read W _ _ hb, bloch_reading]
  exact Prod.ext (by dsimp; ring) (by dsimp; ring)

theorem one_delay_product {B : Mat e} (hb : State B) (u : Point) (s : ℝ) :
    OneDelay W (wired W (path u s) B) (wired W (path u (sampleTime+s)) B) := by
  simp only [OneDelay, path, coords_product W hb, step_add]

end

end SymmetryOrderLaw.Device
