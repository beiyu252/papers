import Unified.LocalChart

/-! Uniform padding preserves both separations in every larger dimension.
The entropy rescaling follows by integrating the rescaled prior density. -/
noncomputable section
namespace Unified.Chart
open Finset Matrix SymmetryOrderLaw
open SymmetryOrder.Kraus (diag spectrum_diagonal)
open scoped ContDiff ComplexOrder Matrix.Norms.Operator

variable {ι : Type} [Fintype ι] [Nonempty ι] {n : ℕ}

def factor (ι : Type) [Fintype ι] : ℝ := 3 * weight ι

def pad (e : ι ≃ Fin 3 ⊕ Fin n) (p : Fin 3 → ℝ) (j : ι) : ℝ :=
  Sum.elim (fun i => factor ι * p i) (fun _ => weight ι) (e j)

theorem factor_pos (ι : Type) [Fintype ι] [Nonempty ι] : 0 < factor ι :=
  mul_pos (by norm_num) (weight_pos ι)

theorem positive {p : Fin 3 → ℝ} (e : ι ≃ Fin 3 ⊕ Fin n) (h : ∀ i, 0 < p i) (j : ι) :
    0 < pad e p j := by
  unfold pad
  cases e j with
  | inl i => exact mul_pos (factor_pos ι) (h i)
  | inr i => exact weight_pos ι

theorem pad_prob {p : Fin 3 → ℝ} (e : ι ≃ Fin 3 ⊕ Fin n) (h : Examples.Valid p) :
    SymmetryOrder.Probe.Prob (pad e p) := by
  constructor
  · intro j
    unfold pad
    cases e j with
    | inl i => exact mul_nonneg (factor_pos ι).le (h.1 i)
    | inr i => exact (weight_pos ι).le
  · have size : Fintype.card ι = 3+n := by
      simpa only [Fintype.card_sum,Fintype.card_fin] using Fintype.card_congr e
    unfold pad
    rw [Equiv.sum_comp e, Fintype.sum_sum_type]
    simp only [Sum.elim_inl, Sum.elim_inr, ← mul_sum, h.2, mul_one, sum_const,
      card_univ, Fintype.card_fin, nsmul_eq_mul]
    unfold factor weight
    rw [size, Nat.cast_add, Nat.cast_ofNat, ← add_mul]
    exact mul_inv_cancel₀ (by positivity)

omit [Nonempty ι] in
theorem scale_kernel {b a : ℝ} (hb : 0 < b) (x t : ℝ) :
    kernel (b*a) (b*x) t = b * kernel a x t := by
  unfold kernel
  by_cases e : x = 0
  · simp [e]
  rw [if_neg (mul_ne_zero hb.ne' e),if_neg e,
    show b*x-b*a=b*(x-a) by ring,
    show b*a+t*(b*(x-a))=b*(a+t*(x-a)) by ring,
    show (1-t)*(b*(x-a))^2=b*(b*((1-t)*(x-a)^2)) by ring,
    mul_div_mul_left _ _ hb.ne', mul_div_assoc]

theorem pad_density (e : ι ≃ Fin 3 ⊕ Fin n) (p : Fin 3 → ℝ) (t : ℝ) :
    density (pad e p) t = factor ι * density p t := by
  have w : factor ι * weight (Fin 3) = weight ι := by
    norm_num [factor,weight]
    ring
  have zero : kernel (weight ι) (weight ι) t = 0 := by
    simp [kernel,(weight_pos ι).ne']
  unfold density pad
  rw [Equiv.sum_comp e (fun j => kernel (weight ι)
    (Sum.elim (fun i => factor ι * p i) (fun _ : Fin n => weight ι) j) t),Fintype.sum_sum_type]
  simp only [Sum.elim_inl,Sum.elim_inr,zero,sum_const_zero,add_zero,mul_sum]
  exact sum_congr rfl fun i _ => by
    simpa only [w] using scale_kernel (a:=weight (Fin 3)) (factor_pos ι) (p i) t

theorem pad_read (e : ι ≃ Fin 3 ⊕ Fin n) {p : Fin 3 → ℝ} (h : Examples.Valid p) :
    bits (pad e p) = factor ι * bits p ∧
    ∀ t ∈ Set.Ioo (0:ℝ) 1, gain (pad e p) t = factor ι * gain p t := by
  constructor
  · have hp := pad_prob e h
    rw [← integrate_gain hp.1 hp.2, ← integrate_gain h.1 h.2,
      funext (pad_density e p), intervalIntegral.integral_const_mul, mul_div_assoc]
  · intro t ht
    have a := pad_density e p t
    rw [density_eq _ ht,density_eq _ ht,← mul_div_assoc] at a
    exact (div_left_inj' ht.1.ne').mp a

variable [DecidableEq ι]

def matrix (e : ι ≃ Fin 3 ⊕ Fin n) (v : Plane) : Mat ι :=
  SymmetryOrder.Kraus.diag (pad e (law v))

theorem matrix_state (e : ι ≃ Fin 3 ⊕ Fin n) {v : Plane} (h : interior v) :
    State (matrix e v) := by
  have hs := (spectrum_diagonal (pad_prob e (interior_law h).1)).state
  exact ⟨hs.1,by rw [matrix,hs.2, Complex.one_re]⟩

theorem matrix_positive (e : ι ≃ Fin 3 ⊕ Fin n) {v : Plane} (h : interior v) :
    (matrix e v).PosDef := by
  apply Matrix.PosDef.diagonal
  intro i
  simpa using positive e (interior_law h).2 i

theorem matrix_reads (e : ι ≃ Fin 3 ⊕ Fin n) {v : Plane} (h : interior v) :
    entropyRead _ (matrix_state e h) = factor ι * (read v).1 ∧
    predictionRead _ (matrix_state e h) = factor ι * (read v).2 := by
  have hv := (interior_law h).1
  have hs := spectrum_diagonal (pad_prob e hv)
  have z := pad_read e hv
  exact ⟨(spectrum_deficit (matrix_state e h) hs).trans ((bits_deficit _).symm.trans z.1),
    (gain_stat hs).symm.trans (z.2 _ (by constructor <;> norm_num))⟩

omit [Nonempty ι] in
theorem matrix_affine (e : ι ≃ Fin 3 ⊕ Fin n) (v : Plane) :
    matrix e v = matrix e 0 + v.1 • (matrix e (1,0) - matrix e 0) +
      v.2 • (matrix e (0,1) - matrix e 0) := by
  ext i j
  by_cases eq : i = j
  · subst j
    simp only [matrix,SymmetryOrder.Kraus.diag,diagonal_apply_eq, pad,
      Matrix.add_apply, Matrix.sub_apply, Matrix.smul_apply, Complex.real_smul]
    cases e i with
    | inr i => simp
    | inl j =>
      fin_cases j <;> simp [law,last] <;> ring
  · simp [matrix,SymmetryOrder.Kraus.diag,eq]

omit [Nonempty ι] in
theorem matrix_analytic (e : ι ≃ Fin 3 ⊕ Fin n) : ContDiff ℝ ω (matrix e) := by
  rw [funext (matrix_affine e)]
  fun_prop

end Unified.Chart
