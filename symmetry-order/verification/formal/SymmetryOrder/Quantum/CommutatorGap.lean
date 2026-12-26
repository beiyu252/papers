import SymmetryOrder.Quantum.Commutators

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Kraus

/-! # Spectral gaps and the off-diagonal part of a commutator (§8.2) -/

open Probe
variable {ι : Type*} [Fintype ι] [DecidableEq ι]

def off (C : Mat ι) := C - Matrix.diagonal C.diag

theorem plus_proj (ι : Type*) [Fintype ι] [Nonempty ι] :
    plus ι * plus ι = plus ι := by
  have hn : (Fintype.card ι : ℂ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  ext i j
  simp [plus,flat,Matrix.mul_apply]


lemma rotate_inj {V : Mat ι} (hv : Vᴴ*V = 1) : Function.Injective (rotate V) := by
  have he (X : Mat ι) : Vᴴ*rotate V X*V = X := by
    rw [rotate,← Matrix.mul_assoc,← Matrix.mul_assoc,hv,Matrix.one_mul,Matrix.mul_assoc,hv,
      Matrix.mul_one]
  exact Function.LeftInverse.injective (g := fun X => Vᴴ*X*V) he

lemma proj_spectrum {P : Mat ι} (hP : P * P = P)
    {x : ι → ℝ} (hx : Spectrum P x) (i : ι) : x i = 0 ∨ x i = 1 := by
  obtain ⟨_,V,hV,_,he⟩ := hx
  change P = rotate V (diag x) at he
  rw [he,rotate_mul hV,diag_mul] at hP
  have hh : x i * x i = x i := by
    have h := congrArg (fun A : Mat ι => A i i) (rotate_inj hV hP)
    apply Complex.ofReal_injective
    simpa [diag] using h
  exact or_iff_not_imp_left.mpr (fun h => mul_left_cancel₀ h (hh.trans (mul_one _).symm))

lemma plus_gap [Nonempty ι] {x : ι → ℝ} (hx : Spectrum (plus ι) x) : gap x 1 := by
  refine ⟨zero_le_one,?_⟩
  intro i j hij
  rcases proj_spectrum (plus_proj _) hx i with hi|hi <;>
    rcases proj_spectrum (plus_proj _) hx j with hj|hj <;> linarith

lemma diag_bracket (p : ι → ℝ) (C : Mat ι) :
    size (bracket (diag p) C) =
      ∑ i, ∑ j, (p i-p j)^2 * Complex.normSq (C i j) := by
  rw [entries]
  refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
  have e : bracket (diag p) C i j = (↑(p i-p j) : ℂ) * C i j := by
    rw [bracket,diag,Matrix.sub_apply,Matrix.diagonal_mul,Matrix.mul_diagonal,Complex.ofReal_sub]
    ring
  rw [e,Complex.normSq_mul,Complex.normSq_ofReal,sq]

theorem state_commutes_contractively {P : Mat ι} (hP : State P) (C : Mat ι) :
    size (bracket P C) ≤ size C := by
  obtain ⟨p,hp,V,hV,hV',he⟩ := spectral hP
  let Y := Vᴴ*C*V
  have hr : rotate V Y = C := by
    unfold Y
    rw [rotate,← Matrix.mul_assoc,← Matrix.mul_assoc,hV',Matrix.one_mul,Matrix.mul_assoc,hV',
      Matrix.mul_one]
  have hb : bracket P C = rotate V (bracket (diag p) Y) := by
    conv_lhs => rw [← hr,he]
    change bracket (rotate V (diag p)) (rotate V Y) = _
    rw [bracket,rotate_mul hV,rotate_mul hV,bracket,rotate,rotate,rotate,
      Matrix.mul_sub,Matrix.sub_mul]
  rw [hb,size_rotate hV,diag_bracket,← hr,size_rotate hV,entries]
  refine Finset.sum_le_sum fun i _ => Finset.sum_le_sum fun j _ =>
    mul_le_of_le_one_left (Complex.normSq_nonneg _) ?_
  have h : |p i-p j| ≤ 1 := by
    exact abs_le.mpr ⟨by linarith [hp.1 i,hp.le_one j],by linarith [hp.1 j,hp.le_one i]⟩
  simpa only [sq_abs,one_pow] using pow_le_pow_left₀ (abs_nonneg _) h 2

/-- A separated diagonal probe bounds all off-diagonal entries. -/
theorem off_le {p : ι → ℝ} {g : ℝ} (hg : 0 < g)
    (sep : ∀ i j, i ≠ j → g ≤ |p i-p j|) (C : Mat ι) :
    size (off C) ≤ size (bracket (diag p) C) / g^2 := by
  rw [le_div_iff₀ (by positivity),diag_bracket,entries]
  simp only [Finset.sum_mul]
  refine Finset.sum_le_sum fun i _ => Finset.sum_le_sum fun j _ => ?_
  by_cases he : i = j
  · subst j
    simp [off]
  have h := pow_le_pow_left₀ hg.le (sep i j he) 2
  rw [sq_abs] at h
  simp only [off,Matrix.sub_apply,Matrix.diagonal_apply_ne _ he,sub_zero]
  rw [mul_comm]
  exact mul_le_mul_of_nonneg_right h (Complex.normSq_nonneg _)

end Kraus

end SymmetryOrder

end
