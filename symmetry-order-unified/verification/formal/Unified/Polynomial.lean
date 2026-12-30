import Unified.Rolle
import Mathlib.Algebra.Polynomial.Roots

/-! The monic shifted characteristic polynomial. We keep both leading
coefficients explicit so the sample count is d-1, not a generic 2d bound. -/
noncomputable section
namespace Unified.Sampling
open Polynomial Finset

variable {ι : Type}

def poly (p : ι → ℝ) (s : Finset ι) : ℝ[X] := ∏ i ∈ s, (X + C (p i))

theorem poly_insert (p : ι → ℝ) {s : Finset ι} {i : ι} (hi : i ∉ s) [DecidableEq ι] :
    poly p (insert i s) = X * poly p s + C (p i) * poly p s := by
  rw [poly, prod_insert hi, add_mul, poly]

theorem coeffs (p : ι → ℝ) (s : Finset ι) :
    (poly p s).coeff s.card = 1 ∧
    (∀ n, s.card < n → (poly p s).coeff n = 0) ∧
    (s.Nonempty → (poly p s).coeff (s.card - 1) = ∑ i ∈ s, p i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [poly, coeff_one]; exact fun _ h => h.ne'
  | @insert i s hi ih =>
    obtain ⟨h1,h0,h2⟩ := ih
    rw [card_insert_of_notMem hi, poly_insert p hi, sum_insert hi]
    refine ⟨?_, ?_, ?_⟩
    · rw [coeff_add, coeff_X_mul, h1, coeff_C_mul, h0 _ (by omega)]
      ring
    · rintro (_|n) hn
      · omega
      rw [coeff_add, coeff_X_mul, h0 _ (by omega), coeff_C_mul, h0 _ (by omega)]
      ring
    · intro _
      rw [Nat.add_sub_cancel, coeff_add, coeff_C_mul, h1, mul_one, add_comm]
      by_cases h : s.Nonempty
      · rw [← h2 h]
        have hc := Finset.card_pos.mpr h
        have he : s.card = s.card - 1 + 1 := by omega
        apply congrArg (p i + ·)
        exact (congrArg (X * poly p s).coeff he).trans (coeff_X_mul _ _)
      · rw [Finset.not_nonempty_iff_eq_empty.mp h]
        simp

theorem coeff_nonneg {p : ι → ℝ} (hp : ∀ i, 0 ≤ p i) (s : Finset ι) (n : ℕ) :
    0 ≤ (poly p s).coeff n := by
  classical
  induction s using Finset.induction_on generalizing n with
  | empty => simp [poly, coeff_one]; split <;> simp
  | @insert i s hi ih =>
    rw [poly_insert p hi, coeff_add, coeff_C_mul]
    refine add_nonneg ?_ (mul_nonneg (hp _) (ih n))
    cases n with
    | zero => simp
    | succ k => rw [coeff_X_mul]; exact ih k

theorem log_deriv {p : ι → ℝ} (hp : ∀ i, 0 ≤ p i) (s : Finset ι)
    {z : ℝ} (hz : 0 < z) :
    (poly p s).derivative.eval z = (∑ i ∈ s, 1/(p i+z)) * (poly p s).eval z := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [poly]
  | @insert i s hi ih =>
    have e : poly p (insert i s) = (X + C (p i)) * poly p s := by
      rw [poly, prod_insert hi, poly]
    rw [e, derivative_mul, derivative_X_add_C, one_mul,
      eval_add, eval_mul, eval_add, eval_X, eval_C, ih, eval_mul,
      eval_add, eval_X, eval_C, sum_insert hi]
    have h : 0 < p i + z := add_pos_of_nonneg_of_pos (hp _) hz
    rw [add_comm z (p i)]
    field_simp

theorem poly_roots (p : ι → ℝ) (s : Finset ι) :
    (poly p s).roots = s.val.map (fun i => -p i) := by
  have h : poly p s ≠ 0 := by
    intro e
    have h1 := (coeffs p s).1
    rw [e, coeff_zero] at h1
    exact zero_ne_one h1
  rw [poly, roots_prod _ _ h]
  simp_rw [roots_X_add_C]
  rw [Multiset.bind_singleton]

theorem roots_card {p q : ι → ℝ} {s : Finset ι} (h : poly p s = poly q s) (a : ℝ) :
    (s.filter (fun i => p i = a)).card = (s.filter (fun i => q i = a)).card := by
  have e := congrArg Polynomial.roots h
  rw [poly_roots, poly_roots] at e
  have v := congrArg (fun m : Multiset ℝ => (m.filter (fun x => x = -a)).card) e
  simpa only [Multiset.filter_map, Multiset.card_map, Function.comp_def, neg_inj] using v

variable [Fintype ι] [Nonempty ι]

theorem enough_shifts {p q : ι → ℝ} (hp : ∀ i, 0 ≤ p i) (hq : ∀ i, 0 ≤ q i)
    (hn : ∑ i, p i = ∑ i, q i) (s : Finset ℝ) (hc : s.card + 1 = Fintype.card ι)
    (hs : ∀ z ∈ s, 0 < z)
    (he : ∀ z ∈ s, ∑ i, 1/(p i+z) = ∑ i, 1/(q i+z)) :
    poly p univ = poly q univ := by
  have hu : (univ : Finset ι).card = Fintype.card ι := Finset.card_univ
  apply sub_eq_zero.mp
  apply wr_zero s rfl hs _ (poly q univ) _ (coeff_nonneg hq univ)
  · rw [hc, ← hu, (coeffs q univ).1]; exact zero_lt_one
  · intro z hz
    rw [wr, derivative_sub, eval_sub, eval_sub, log_deriv hp _ (hs z hz),
      log_deriv hq _ (hs z hz), he z hz]
    ring
  · intro j hj
    rw [coeff_sub, sub_eq_zero]
    have cp := coeffs p univ
    have cq := coeffs q univ
    rcases lt_trichotomy j (univ : Finset ι).card with lt|eq|gt
    · have je : j = (univ : Finset ι).card - 1 := by omega
      rw [je, cp.2.2 univ_nonempty, cq.2.2 univ_nonempty, hn]
    · rw [eq, cp.1, cq.1]
    · rw [cp.2.1 j gt, cq.2.1 j gt]

end Unified.Sampling
