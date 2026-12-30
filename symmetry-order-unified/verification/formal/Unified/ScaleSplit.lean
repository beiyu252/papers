import Unified.Qubit
import Unified.Support
import Unified.Endpoints

/-! Section 8.1. The nonlinear scale split in [1] is a distinct
construction. A pure two-level input separates its symmetry term
from the scale score evaluated after averaging. -/
noncomputable section
namespace Unified.Qubit
open Matrix SymmetryOrderLaw Finset
open scoped ComplexOrder InnerProductSpace

def phaseMean (A : Q) : Q :=
  ∑ i, ((1/2 : ℝ) : ℂ) • (action i * A * star (action i))

def scaleImage {A : Q} (h : A.IsHermitian) (c : ℝ) :=
  spectralOperator h (fun t => t / Real.sqrt (1+c*t^2))

theorem pure_projection {x y : ℝ} (h : x^2+y^2=1) : pure x y ^ 2 = pure x y := by
  obtain ⟨_,V,hv,_,e⟩ := pure_spectrum h
  rw [e,pow_two, ← show rot V (SymmetryOrder.Kraus.diag pureSpectrum) =
    V * SymmetryOrder.Kraus.diag pureSpectrum * Vᴴ from rfl,rot_prod hv]
  have he : SymmetryOrder.Kraus.diag pureSpectrum * SymmetryOrder.Kraus.diag pureSpectrum =
      SymmetryOrder.Kraus.diag pureSpectrum := by
    rw [SymmetryOrder.Kraus.diag, diagonal_mul_diagonal]
    congr 1
    funext i
    fin_cases i <;> simp [pureSpectrum]
  rw [he]

theorem projection_scale {A : Q} (h : A.IsHermitian) (e : A^2 = A) (c : ℝ) :
    scaleImage h c = (Real.sqrt (1+c))⁻¹ • A := by
  let V : Q := h.eigenvectorUnitary
  have hv : Vᴴ * V = 1 := mem_unitaryGroup_iff'.mp h.eigenvectorUnitary.property
  have ep (n : ℕ) : rot Vᴴ (A^n) = diagonal (fun i => (h.eigenvalues i : ℂ)^n) := by
    rw [spectral_pow h]
    exact rot_back hv _
  have f (i : Two) : h.eigenvalues i ^ 2 = h.eigenvalues i := by
    have hd := ep 2
    have hd1 := ep 1
    rw [pow_one] at hd1
    rw [e, hd1] at hd
    have hi := congrArg (fun M : Q => M i i) hd
    simp only [diagonal_apply_eq, pow_one] at hi
    exact_mod_cast hi.symm
  have ef (i : Two) :
      h.eigenvalues i / Real.sqrt (1+c*h.eigenvalues i ^ 2) =
      (Real.sqrt (1+c))⁻¹ * h.eigenvalues i := by
    have z : h.eigenvalues i * (h.eigenvalues i - 1) = 0 := by nlinarith [f i]
    rcases mul_eq_zero.mp z with z|z
    · simp [z]
    · simp [sub_eq_zero.mp z]
  rw [scaleImage,spectral_diagonal]
  conv_rhs => rhs; rw [h.spectral_theorem]
  simp only [ef,Complex.ofReal_mul]
  rw [← smul_mul_assoc, ← mul_smul_comm]
  congr 2
  apply Matrix.ext
  intro i j
  by_cases hij : i = j
  · subst j
    simp [Complex.real_smul]
  · simp [hij]

theorem scale_mean {x : ℝ} (hx : x^2=1/2) (c : ℝ) :
    let h : x^2+x^2=1 := by linarith
    phaseMean (scaleImage (pure_state h).1.isHermitian c) =
      (Real.sqrt (1+c))⁻¹ • dephased x x := by
  dsimp only
  rw [projection_scale _ (pure_projection (by linarith))]
  conv_rhs => rhs; rw [← (average x x).formula]
  simp only [phaseMean, mul_smul_comm, smul_mul_assoc, Finset.smul_sum]
  exact sum_congr rfl fun _ _ => smul_comm _ _ _

theorem scale_symmetry {x : ℝ} (hx : x^2=1/2) {c : ℝ} (hc : 0 ≤ c) :
    let h : x^2+x^2=1 := by linarith
    ‖toHS Two (phaseMean (scaleImage (pure_state h).1.isHermitian c))‖^2 =
      1/(2*(1+c)) := by
  have h : x^2+x^2=1 := by linarith
  have hd := (dephased_state h).1.isHermitian
  have hr : reading (dephased x x) (dephased x x) = 1/2 := by
    rw [dephased,diagonal_read]
    norm_num [Fin.sum_univ_two,populations,SymmetryOrder.Kraus.diag,hx]
  dsimp only
  rw [scale_mean hx, map_smul, norm_smul, mul_pow, ← real_inner_self_eq_norm_sq (toHS Two (dephased x x)),
    toHS_reading hd,hr,Real.norm_eq_abs,sq_abs,inv_pow,Real.sq_sqrt (by positivity)]
  field_simp

theorem scale_counterexample :
    ∃ x : ℝ, ∃ h : x^2+x^2=1,
      (‖toHS Two (phaseMean (scaleImage (pure_state h).1.isHermitian 1))‖^2 = 1/4) ∧
      SymmetryOrder.Probe.score 1 (populations x x) = 2/5 ∧ (1:ℝ)/4 < 2/5 := by
  let x := Real.sqrt (1/2)
  have hx : x^2=1/2 := Real.sq_sqrt (by norm_num)
  refine ⟨x, by linarith, ?_, ?_, by norm_num⟩
  · rw [scale_symmetry hx (by norm_num)]
    norm_num
  · norm_num [SymmetryOrder.Probe.score, SymmetryOrder.Probe.f,
      Fin.sum_univ_two,populations,hx]

end Unified.Qubit
