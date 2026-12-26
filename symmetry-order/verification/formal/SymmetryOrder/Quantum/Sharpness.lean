import SymmetryOrder.Quantum.LowerTest

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Kraus.Qubit

/-! # The family attaining both error exponents, §9.2 -/

open Probe

def beta (t : ℝ) := t/(2*(1+Real.sqrt (1-t^2)))
def speed (t : ℝ) := Real.sqrt (1+(1-2*beta t)^2) / 4
def offset (t : ℝ) := t * speed t
def perturb (t : ℝ) (X : M) :=
  mix t X (prepare P P (diag (line (1/2-beta t))) X)
def epsilon (c t : ℝ) := |detector c (perturb t u) - detector c u|

lemma beta_range {t : ℝ} (ht : t ∈ Ioo (0:ℝ) 1) :
    0 < beta t ∧ beta t ≤ 1/2 := by
  have h := ht.1
  unfold beta
  exact ⟨by positivity,(div_le_iff₀ (by positivity)).mpr (by
    linarith [ht.2,Real.sqrt_nonneg (1-t^2)])⟩

lemma beta_eq {t : ℝ} (ht : t ∈ Ioo (0:ℝ) 1) : (1-2*t*beta t)^2 + t^2 = 1 := by
  have hh := Real.sq_sqrt (by nlinarith [ht.1,ht.2] : 0 ≤ 1-t^2)
  have he : 1-2*t*beta t = Real.sqrt (1-t^2) := by
    unfold beta
    field_simp
    nlinarith
  rw [he,hh,sub_add_cancel]

lemma speed_lo (t : ℝ) : 1/4 ≤ speed t := by
  unfold speed
  exact div_le_div_of_nonneg_right
    (Real.one_le_sqrt.mpr (by nlinarith [sq_nonneg (1-2*beta t)])) (by norm_num)

lemma offset_lo {t : ℝ} (ht : 0 < t) : t/4 ≤ offset t := by
  unfold offset
  linarith [mul_le_mul_of_nonneg_left (speed_lo t) ht.le]

lemma offset_sq (t : ℝ) :
    (t*(1-2*beta t)/4)^2+(t/4)^2 = offset t^2 := by
  rw [offset,mul_pow,speed,div_pow,div_pow,div_pow,Real.sq_sqrt (by positivity)]
  ring

theorem perturb_cptp {t : ℝ} (ht : t ∈ Ioo (0:ℝ) 1) : CPTP (perturb t) := by
  obtain ⟨h1,h2⟩ := beta_range ht
  have h := line_prob (z := 1/2-beta t) (by linarith) (by linarith)
  exact mix_cptp ⟨ht.1.le,ht.2.le⟩ cptp_id
    (plus_prepare plus_state (spectrum_diagonal h).state)

theorem perturb_plus (t : ℝ) : perturb t P = P := by
  rw [perturb,prepare_plus,mix_same]

lemma perturb_u (t : ℝ) : perturb t u = form (t*(1-2*beta t)/4) (t/4) := by
  rw [perturb,prepare_on_u,diag_line,P_form,u_form,form_mix,form_mix]
  congr 1 <;> ring

lemma perturb_diag (t : ℝ) :
    perturb t (diag (line (1/4))) = form ((1-2*t*beta t)/4) (t/4) := by
  rw [perturb,prepare_on_line (line_prob (by norm_num) (by norm_num)),diag_line,diag_line,
    P_form,form_mix,form_mix]
  congr 1 <;> ring

theorem perturb_same {t : ℝ} (ht : t ∈ Ioo (0:ℝ) 1) :
    Spectrum (perturb t (diag (line (1/4)))) (line (1/4)) := by
  have hp := line_prob (z := 1/4) (by norm_num) (by norm_num)
  have hh := (perturb_cptp ht).state (spectrum_diagonal hp).state
  rw [perturb_diag] at hh ⊢
  exact form_spectrum hh (by linarith only [beta_eq ht])

theorem perturb_signal {t : ℝ} (ht : t ∈ Ioo (0:ℝ) 1) :
    Spectrum (perturb t u) (line (offset t)) := by
  have hh := (perturb_cptp ht).state (mixed_spectrum (ι := Fin 2)).state
  rw [perturb_u] at hh ⊢
  exact form_spectrum hh (offset_sq _)

theorem perturb_diamond {t : ℝ} (ht : t ∈ Ioo (0:ℝ) 1) {U : M} (hu : Uᴴ*U = 1) :
    t/2 ≤ 2*offset t ∧ 2*offset t ≤ diamond (perturb t) (rotate U) := by
  have h := offset_lo ht.1
  exact ⟨by linarith,diamond_displacement (perturb_cptp ht) hu (by linarith [ht.1])
    (offset_sq t) (perturb_u t)⟩

theorem perturb_errors {c t : ℝ} (hc : 0 ≤ c) (ht : t ∈ Ioo (0:ℝ) 1) :
    detector c (perturb t (diag (line (1/4)))) = detector c (diag (line (1/4))) ∧
    detector c (perturb t P) = detector c P ∧
    epsilon c t = |f c (1/2+offset t)+f c (1/2-offset t)-2*f c (1/2)| := by
  rw [detector_line hc (perturb_same ht),detector_line hc
    (spectrum_diagonal (line_prob (by norm_num) (by norm_num))),perturb_plus,epsilon,
    detector_line hc (perturb_signal ht),detector_u hc]
  exact ⟨rfl,rfl,rfl⟩

end Kraus.Qubit

end SymmetryOrder

end
