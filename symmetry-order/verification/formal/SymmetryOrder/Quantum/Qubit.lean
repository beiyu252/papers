import SymmetryOrder.Quantum.ThreeInputs
import Mathlib.Tactic.FinCases

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Kraus.Qubit

/-! # The two-level witnesses, in a real plane of the Bloch ball -/

open Probe

abbrev M := Mat (Fin 2)
abbrev P := plus (Fin 2)
abbrev Q : M := 1 - P
abbrev u := mixed (Fin 2)

def form (a b : ℝ) : M := !![↑(1/2+a : ℝ), (b : ℂ); (b : ℂ), ↑(1/2-a : ℝ)]
def line (z : ℝ) : Fin 2 → ℝ := ![1/2+z,1/2-z]

lemma line_prob {z : ℝ} (h : 0 ≤ z) (ht : z ≤ 1/2) : Prob (line z) := by
  constructor
  · rw [Fin.forall_fin_two]
    simp only [line,Matrix.cons_val_zero,Matrix.cons_val_one]
    constructor <;> linarith
  · simp [line,Fin.sum_univ_two]
    ring

lemma line_order {z : ℝ} (h : 0 < z) : StrictAnti (line z) := by
  rw [Fin.strictAnti_iff_succ_lt]
  intro i
  fin_cases i
  simp [line]
  linarith

lemma diag_line (z : ℝ) : diag (line z) = form z 0 := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [diag,line,form]

lemma u_form : u = form 0 0 := by
  ext i j
  fin_cases i <;> fin_cases j <;> norm_num [u,mixed,form]

lemma P_form : P = form 0 (1/2) := by
  ext i j
  fin_cases i <;> fin_cases j <;> norm_num [P,plus,flat,form]

lemma Q_form : Q = form 0 (-1/2) := by
  rw [Q,P_form]
  ext i j
  fin_cases i <;> fin_cases j <;> norm_num [form]

lemma Q_state : State Q := by
  refine ⟨project_pos plus_complement.1 plus_complement.2,?_⟩
  rw [Q,trace_sub,trace_one,plus_state.2]
  norm_num

lemma form_mix (a b d e t : ℝ) :
    mix t (form a b) (form d e) = form ((1-t)*a+t*d) ((1-t)*b+t*e) := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [mix,form] <;> ring

lemma form_size (a b : ℝ) : size (form a b) = 1/2 + 2*(a^2+b^2) := by
  rw [entries]
  simp only [Fin.sum_univ_two,form,Matrix.of_apply,Matrix.cons_val_zero,Matrix.cons_val_one,
    Complex.normSq_ofReal]
  ring

lemma form_spectrum {a b z : ℝ} (h : State (form a b)) (he : a^2+b^2 = z^2) :
    Spectrum (form a b) (line z) := by
  obtain ⟨x,hx⟩ := spectral h
  have h1 := hx.1.2
  rw [Fin.sum_univ_two] at h1
  have h2 := size_spectrum hx
  rw [form_size,he,sqNorm,Fin.sum_univ_two] at h2
  have hh : (x 0-1/2)^2 = z^2 := by
    rw [show x 1 = 1-x 0 by linarith] at h2
    nlinarith
  rcases sq_eq_sq_iff_eq_or_eq_neg.mp hh with h3|h3
  · have hh' : line z = x := by
      funext i
      fin_cases i <;> simp [line] <;> linarith
    rwa [hh']
  · have hh' : line z = x ∘ Equiv.swap 0 1 := by
      funext i
      fin_cases i <;> simp [line] <;> linarith
    rw [hh']
    exact hx.permute _

lemma detector_line {c : ℝ} (hc : 0 ≤ c) {X : M} {z : ℝ} (hx : Spectrum X (line z)) :
    detector c X = f c (1/2+z)+f c (1/2-z) := by
  rw [detector_spectrum hc hx,score,Fin.sum_univ_two]
  rfl

lemma detector_u {c : ℝ} (hc : 0 ≤ c) : detector c u = 2*f c (1/2) := by
  rw [detector_spectrum hc mixed_spectrum,score,Fin.sum_univ_two]
  norm_num [two_mul]

end Kraus.Qubit

end SymmetryOrder

end
