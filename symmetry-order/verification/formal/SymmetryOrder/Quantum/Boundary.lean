import SymmetryOrder.Quantum.Qubit

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Kraus.Qubit

/-! # Explicit nonunitary channels above the exact boundary, §6.1 -/

open Probe

def first (z : ℝ) := prepare P P (mix (2*z) Q P)
def second (x : ℝ) (X : M) := mix (2*(1-x)) X (dephase X)

lemma first_cptp {z : ℝ} (h : 0 ≤ z) (ht : z ≤ 1/2) : CPTP (first z) :=
  plus_prepare plus_state
    (mix_state ⟨by linarith,by linarith⟩ Q_state plus_state)

lemma prepare_on_line {p : Fin 2 → ℝ} (hp : Prob p) (S T : M) :
    prepare P S T (diag p) = mix (1/2) S T := by
  rw [prepare_diag hp,mix]
  norm_num [dim]

lemma prepare_on_u (S T : M) : prepare P S T u = mix (1/2) S T := by
  rw [u,mixed_diag,prepare_on_line (uniform_prob _)]

lemma first_line {p : Fin 2 → ℝ} (hp : Prob p) (z : ℝ) :
    first z (diag p) = form 0 z := by
  rw [first,prepare_on_line hp,Q_form,P_form,form_mix,form_mix]
  congr 1 <;> ring

lemma first_u (z : ℝ) : first z u = form 0 z := by
  rw [u,mixed_diag,first_line (uniform_prob _)]

lemma second_cptp {x : ℝ} (h : 1/2 ≤ x) (ht : x ≤ 1) : CPTP (second x) :=
  mix_cptp ⟨by linarith,by linarith⟩ cptp_id dephase_cptp

lemma mix_same (X : M) (t : ℝ) : mix t X X = X := by
  rw [mix,← add_smul,← Complex.ofReal_add,sub_add_cancel,Complex.ofReal_one,one_smul]

lemma second_plus (x : ℝ) : second x P = form 0 (x-1/2) := by
  have h : dephase P = u := by
    ext i j
    fin_cases i <;> fin_cases j <;> simp [dephase,P,plus,u,mixed,flat]
  rw [second,h,P_form,u_form,form_mix]
  congr 1 <;> ring

lemma second_fixed (x : ℝ) (p : Fin 2 → ℝ) : second x (diag p) = diag p := by
  rw [second,dephase,diag,Matrix.diag_diagonal,mix_same]

lemma second_nonunitary {x : ℝ} (h : 1/2 ≤ x) (ht : x < 1) : ¬ conjugation (second x) := by
  rintro ⟨U,hu,_,he⟩
  have h' : size (second x P) = size P := by
    rw [he]
    exact size_rotate hu _
  rw [second_plus,P_form,form_size,form_size] at h'
  nlinarith

def fails (c : ℝ) :=
  ∃ (E : M → M) (p : Fin 2 → ℝ), CPTP E ∧ Prob p ∧ StrictAnti p ∧
    three p c E ∧ ¬ conjugation E

theorem lower_counter {c : ℝ} (h : 4/3 < c) (ht : c < 2) : fails c := by
  have hc : 0 ≤ c := by linarith
  obtain ⟨z,hz,hzt,he⟩ := uniform_collision h ht
  have h1 := first_cptp hz.le hzt.le
  have h2 := line_prob hz.le hzt.le
  have hs := h1.state (mixed_spectrum (ι := Fin 2)).state
  rw [first_u] at hs
  have hd := detector_line hc (form_spectrum (z := z) hs (by ring))
  refine ⟨first z,line z,h1,h2,line_order hz,⟨?_,?_,?_⟩,?_⟩
  · rw [first_u,hd,he,detector_u hc]
  · rw [first_line h2,hd,detector_line hc (spectrum_diagonal h2)]
  · rw [first,prepare_plus]
  · intro hu
    have hh : first z u = u := conjugation_mixed hu
    rw [first_u,u_form] at hh
    have he' := congrArg size hh
    rw [form_size,form_size] at he'
    nlinarith

theorem upper_counter {c : ℝ} (h : 2 ≤ c) : fails c := by
  have hc : 0 ≤ c := by linarith
  obtain ⟨x,hx,hxt,he⟩ := pure_collision h
  have h1 := second_cptp hx hxt.le
  have hs := h1.state (plus_state (ι := Fin 2))
  rw [second_plus] at hs
  have hd := detector_line hc (form_spectrum (z := x-1/2) hs (by ring))
  refine ⟨second x,line (1/4),h1,line_prob (by norm_num) (by norm_num),
    line_order (by norm_num),⟨?_,?_,?_⟩,second_nonunitary hx hxt⟩
  · rw [mixed_diag,second_fixed]
  · rw [second_fixed]
  · rw [second_plus,hd,detector_project plus_state (plus_proj _) hc,
      show 1/2+(x-1/2) = x by ring,show 1/2-(x-1/2) = 1-x by ring]
    exact he

theorem sharp_boundary {c : ℝ} (h : 4/3 < c) : fails c := by
  rcases lt_or_ge c 2 with h'|h'
  · exact lower_counter h h'
  · exact upper_counter h'

end Kraus.Qubit

end SymmetryOrder

end
