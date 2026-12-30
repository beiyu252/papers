import Unified.Sampling
import Unified.Examples

/-! Equations (17)–(19). Recovering a polynomial as the unique solution
of linear equations does not assume that a second solution is a spectrum. -/
noncomputable section
namespace Unified
open Finset Sampling Polynomial

variable {ι : Type} [Fintype ι] [Nonempty ι] {p : ι → ℝ}

/-- The normalized resolvent formula, with its nonzero denominator. -/
theorem gain_resolvent (hp : ∀ i, 0 ≤ p i) (hn : ∑ i, p i = 1)
    {t : ℝ} (ht : t ∈ Set.Ioo (0:ℝ) 1) :
    let a := weight ι
    let z := shift a t
    let P := poly p univ
    0 < P.eval z ∧ gain p t =
      (1-t)*(-1 - (Fintype.card ι:ℝ)*z + (z+a)^2 * (P.derivative.eval z / P.eval z)) := by
  let z := shift (weight ι) t
  have hz := shift_pos (weight_pos ι) ht
  have top : 0 < (poly p univ).coeff (univ : Finset ι).card := by
    rw [(coeffs p univ).1]; norm_num
  have hnz := positive_eval (coeff_nonneg hp univ) top hz
  refine ⟨hnz, ?_⟩
  rw [gain_shift hp hn ht, log_deriv hp univ hz, mul_div_cancel_right₀ _ hnz.ne']
  have dw : (Fintype.card ι : ℝ) * weight ι = 1 := mul_inv_cancel₀ (by positivity)
  simp only [sum_const, card_univ, nsmul_eq_mul]
  rw [mul_left_comm (Fintype.card ι : ℝ) 2, dw]
  ring

/-- Numerical right hand side P'(z)/P(z) computed from dimension,
prior and gain alone. -/
def observedR (d : ℕ) (t g : ℝ) : ℝ :=
  let a := (d:ℝ)⁻¹
  let z := shift a t
  (g / (1-t) + 1 + d*z) / (z+a)^2

theorem observedR_eq (hp : ∀ i, 0 ≤ p i) (hn : ∑ i, p i = 1)
    {t : ℝ} (ht : t ∈ Set.Ioo (0:ℝ) 1) :
    observedR (Fintype.card ι) t (gain p t) =
    ∑ i, 1/(p i + shift (weight ι) t) := by
  obtain ⟨h,eg⟩ := gain_resolvent hp hn ht
  have hz := shift_pos (weight_pos ι) ht
  have hden := pow_ne_zero 2 (add_pos hz (weight_pos ι)).ne'
  let a := weight ι
  let z := shift a t
  change (gain p t / (1-t) + 1 + Fintype.card ι*z) / (z+a)^2 = _
  rw [eg, log_deriv hp univ hz, mul_div_cancel_right₀ _ h.ne',
    mul_div_cancel_left₀ _ (sub_pos.mpr ht.2).ne', div_eq_iff hden]
  dsimp [z,a]
  ring

def Fits (d : ℕ) (T : Finset ℝ) (g : ℝ → ℝ) (P : ℝ[X]) : Prop :=
  P.coeff d = 1 ∧ P.coeff (d-1) = 1 ∧ (∀ j, d < j → P.coeff j = 0) ∧
    ∀ t ∈ T, let z := shift (d:ℝ)⁻¹ t
             P.derivative.eval z = observedR d t (g t) * P.eval z

theorem polynomial_fits (hp : ∀ i, 0 ≤ p i) (hn : ∑ i, p i = 1)
    {T : Finset ℝ} (inside : ∀ t ∈ T, t ∈ Set.Ioo (0:ℝ) 1) :
    Fits (Fintype.card ι) T (gain p) (poly p univ) := by
  obtain ⟨a,b,c⟩ := coeffs p univ
  rw [card_univ] at a b c
  refine ⟨a, (c univ_nonempty).trans hn, b, ?_⟩
  intro t ht
  dsimp only
  rw [observedR_eq hp hn (inside t ht)]
  exact log_deriv hp _ (shift_pos (weight_pos ι) (inside t ht))

theorem unique_reconstruction (hp : ∀ i, 0 ≤ p i) (hn : ∑ i, p i = 1)
    {T : Finset ℝ} (size : T.card + 1 = Fintype.card ι)
    (inside : ∀ t ∈ T, t ∈ Set.Ioo (0:ℝ) 1) :
    ∃! P : ℝ[X], Fits (Fintype.card ι) T (gain p) P := by
  have fit := polynomial_fits hp hn inside
  refine ⟨poly p univ, fit, ?_⟩
  intro Q hQ
  let Z := T.image (shift (weight ι))
  have hc : Z.card + 1 = Fintype.card ι := by
    rw [show Z.card = T.card from card_image_of_injOn
        ((shift_inj (weight_pos ι)).mono (show (T : Set ℝ) ⊆ Set.Ioo 0 1 from
          fun {t} ht => inside t ht)), size]
  have hz : ∀ z ∈ Z, 0 < z := by
    intro z h
    obtain ⟨t,ht,rfl⟩ := mem_image.mp h
    exact shift_pos (weight_pos ι) (inside t ht)
  apply sub_eq_zero.mp
  apply wr_zero Z rfl hz _ (poly p univ) _ (coeff_nonneg hp univ)
  · rw [hc,fit.1]; norm_num
  · intro z h
    obtain ⟨t,ht,rfl⟩ := mem_image.mp h
    have e := hQ.2.2.2 t ht
    have f := fit.2.2.2 t ht
    dsimp only at e f
    rw [wr, derivative_sub,eval_sub,eval_sub]
    unfold weight
    rw [e,f]
    ring
  · intro j hj
    rw [coeff_sub, sub_eq_zero]
    rcases lt_trichotomy j (Fintype.card ι) with hl|he|hg
    · rw [show j = Fintype.card ι - 1 by omega, hQ.2.1,fit.2.1]
    · rw [he,hQ.1,fit.1]
    · rw [hQ.2.2.1 j hg,fit.2.2.1 j hg]

/-- Equation (19) as a linear equation in the two unknown coefficients. -/
def cubicEquation (z R e₂ e₃ : ℝ) : Prop :=
  (z*R-1)*e₂ + R*e₃ = 3*z^2+2*z-R*(z^3+z^2)

theorem cubic_equation_iff (z R e₂ e₃ : ℝ) :
    cubicEquation z R e₂ e₃ ↔
      3*z^2 + 2*z + e₂ = R*(z^3+z^2+e₂*z+e₃) := by
  unfold cubicEquation
  constructor <;> intro h <;> linear_combination -h

theorem cubic_solution (e₂ e₃ : ℝ) :
    (cubicEquation (2/3) (107/35) e₂ e₃ ∧ cubicEquation (1/6) (13/2) e₂ e₃) ↔
    (e₂ = 11/36 ∧ e₃ = 1/36) := by
  unfold cubicEquation
  constructor
  · rintro ⟨h₁,h₂⟩
    constructor <;> linarith
  · rintro ⟨rfl,rfl⟩
    constructor <;> norm_num

def cubicSpectrum : Fin 3 → ℝ := ![1/2,1/3,1/6]

theorem cubic_data :
    Examples.Valid cubicSpectrum ∧
    gain cubicSpectrum (1/3) = 4/105 ∧ gain cubicSpectrum (2/3) = 1/24 ∧
    shift (weight (Fin 3)) (1/3) = 2/3 ∧ shift (weight (Fin 3)) (2/3) = 1/6 ∧
    observedR 3 (1/3) (4/105) = 107/35 ∧ observedR 3 (2/3) (1/24) = 13/2 ∧
    ∀ z : ℝ, (z+1/2)*(z+1/3)*(z+1/6) = z^3+z^2+11/36*z+1/36 := by
  refine ⟨⟨?_,?_⟩,?_,?_,?_,?_,?_,?_,?_⟩
  · intro i; fin_cases i <;> norm_num [cubicSpectrum]
  all_goals first | (intro z; ring) | norm_num [cubicSpectrum, Fin.sum_univ_succ, gain, atom, weight, observedR, shift]

theorem cubic_recovery {q : Fin 3 → ℝ} (hq : Examples.Valid q)
    (g₁ : gain q (1/3) = 4/105) (g₂ : gain q (2/3) = 1/24) :
    ∀ a : ℝ, (univ.filter (fun i => q i = a)).card =
      (univ.filter (fun i => cubicSpectrum i = a)).card := by
  obtain ⟨⟨hp,hn⟩, e₁,e₂,_⟩ := cubic_data
  let T : Finset ℝ := {1/3,2/3}
  have size : T.card + 1 = Fintype.card (Fin 3) := by
    rw [show T = insert (1/3) ({2/3} : Finset ℝ) from rfl,
      card_insert_of_notMem (by norm_num), card_singleton]; norm_num
  have inside (t : ℝ) (h : t ∈ T) : t ∈ Set.Ioo (0:ℝ) 1 := by
    simp only [T,mem_insert,mem_singleton] at h
    rcases h with rfl|rfl <;> norm_num
  apply (finite_test hq.1 hp hq.2 hn T size inside).mp
  intro t h
  simp only [T,mem_insert,mem_singleton] at h
  rcases h with rfl|rfl
  · exact g₁.trans e₁.symm
  · exact g₂.trans e₂.symm

end Unified
