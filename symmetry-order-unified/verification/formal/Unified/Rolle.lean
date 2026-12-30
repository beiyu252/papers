import Mathlib.Analysis.Calculus.Deriv.Polynomial
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.LocalExtr.Rolle
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

noncomputable section
namespace Unified.Sampling
open Finset Polynomial

/-- Rolle's theorem between consecutive points, with a finite cardinal bound. -/
theorem between {f g : ℝ → ℝ} {s : Finset ℝ} (ne : s.Nonempty)
    (pos : ∀ x ∈ s, 0 < x) (hz : ∀ x ∈ s, f x = 0)
    (hd : ∀ x : ℝ, 0 < x → HasDerivAt f (g x) x) :
    ∃ r : Finset ℝ, r.card + 1 = s.card ∧ (∀ x ∈ r, 0 < x) ∧
      ∀ x ∈ r, g x = 0 := by
  let m := s.max' ne
  let l := s.erase m
  have hm : m ∈ s := s.max'_mem ne
  have sub : l ⊆ s := erase_subset _ _
  have step (x : ℝ) (hx : x ∈ l) :
      ∃ z : ℝ, x < z ∧ g z = 0 ∧ ∀ y ∈ s, x < y → z < y := by
    let u := s.filter (fun y => x < y)
    have hxm : x < m := lt_of_le_of_ne (s.le_max' x (sub hx)) (mem_erase.mp hx).1
    have hu : u.Nonempty := ⟨m,mem_filter.mpr ⟨hm,hxm⟩⟩
    let b := u.min' hu
    have hb := mem_filter.mp (show b ∈ u from u.min'_mem hu)
    have hcx : ContinuousOn f (Set.Icc x b) :=
      fun y hy => (hd y ((pos x (sub hx)).trans_le hy.1)).continuousAt.continuousWithinAt
    obtain ⟨z,hz',he⟩ := exists_hasDerivAt_eq_zero (f' := g) hb.2 hcx
      ((hz x (sub hx)).trans (hz b hb.1).symm) (fun y hy => hd y ((pos x (sub hx)).trans hy.1))
    exact ⟨z,hz'.1,he,fun y hy hxy => hz'.2.trans_le (u.min'_le y (mem_filter.mpr ⟨hy,hxy⟩))⟩
  choose! w hw using step
  have inc : StrictMonoOn w (l : Set ℝ) := by
    intro x hx y hy hxy
    exact ((hw x hx).2.2 y (sub hy) hxy).trans (hw y hy).1
  refine ⟨l.image w, ?_, ?_, ?_⟩
  · rw [card_image_of_injOn inc.injOn]
    exact card_erase_add_one hm
  · intro z hz'
    obtain ⟨x,hx,rfl⟩ := mem_image.mp hz'
    exact (pos x (sub hx)).trans (hw x hx).1
  · intro z hz'
    obtain ⟨x,hx,rfl⟩ := mem_image.mp hz'
    exact (hw x hx).2.1

def wr (P Q : ℝ[X]) (x : ℝ) :=
  P.derivative.eval x * Q.eval x - P.eval x * Q.derivative.eval x

theorem positive_eval {Q : ℝ[X]} (hq : ∀ n, 0 ≤ Q.coeff n)
    {k : ℕ} (hk : 0 < Q.coeff k) {x : ℝ} (hx : 0 < x) : 0 < Q.eval x := by
  rw [Polynomial.eval_eq_sum]
  unfold Polynomial.sum
  exact Finset.sum_pos' (fun n _ => mul_nonneg (hq n) (pow_nonneg hx.le n))
    ⟨k, Polynomial.mem_support_iff.mpr hk.ne', mul_pos hk (pow_pos hx _)⟩

theorem step_deriv (P Q : ℝ[X]) (x : ℝ) (h : 0 < Q.derivative.eval x) :
    HasDerivAt (fun y => (P.derivative.eval y / Q.derivative.eval y) * Q.eval y - P.eval y)
      (wr P.derivative Q.derivative x / (Q.derivative.eval x)^2 * Q.eval x) x := by
  have e := (((P.derivative.hasDerivAt x).div (Q.derivative.hasDerivAt x) h.ne').mul
    (Q.hasDerivAt x)).sub (P.hasDerivAt x)
  convert e using 1
  unfold wr
  simp only [Pi.div_apply]
  field_simp
  ring

/-- Version used in the paper. A nonzero polynomial of degree below n
cannot have n distinct positive Wronskian zeros against a polynomial
with nonnegative coefficients and a positive coefficient of order at least n. -/
theorem wr_zero_above {n k : ℕ} (s : Finset ℝ) (hc : s.card = n)
    (pos : ∀ x ∈ s, 0 < x) (P Q : ℝ[X])
    (deg : ∀ j, n ≤ j → P.coeff j = 0)
    (hq : ∀ j, 0 ≤ Q.coeff j) (hk : n ≤ k) (top : 0 < Q.coeff k)
    (hz : ∀ x ∈ s, wr P Q x = 0) : P = 0 := by
  induction n generalizing s P Q k with
  | zero =>
    ext j
    rw [deg j (Nat.zero_le _), coeff_zero]
  | succ n ih =>
    obtain ⟨k, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (show k ≠ 0 by omega)
    have ne := card_pos.mp (show 0 < s.card by omega)
    have dn (j : ℕ) : 0 ≤ Q.derivative.coeff j := by
      rw [coeff_derivative]; exact mul_nonneg (hq _) (by positivity)
    have dt : 0 < Q.derivative.coeff k := by
      rw [coeff_derivative]; exact mul_pos top (by positivity)
    have dp (x : ℝ) (hx : 0 < x) := positive_eval dn dt hx
    let f := fun y => P.derivative.eval y / Q.derivative.eval y * Q.eval y - P.eval y
    have hf (x : ℝ) (hx : x ∈ s) : f x = 0 := by
      unfold f
      rw [div_mul_eq_mul_div, sub_eq_zero, div_eq_iff (dp x (pos x hx)).ne']
      exact sub_eq_zero.mp (hz x hx)
    obtain ⟨r,hr,rp,rz⟩ := between ne pos hf (fun x hx => step_deriv P Q x (dp x hx))
    have hder : P.derivative = 0 := by
      apply ih r (by omega) rp _ Q.derivative _ dn (by omega) dt
      · intro x hx
        exact (div_eq_zero_iff.mp ((mul_eq_zero.mp (rz x hx)).resolve_right
          (positive_eval hq top (rp x hx)).ne')).resolve_right (pow_ne_zero _ (dp x (rp x hx)).ne')
      · intro j hj
        rw [coeff_derivative, deg _ (by omega), zero_mul]
    obtain ⟨x,hx⟩ := ne
    have v := hz x hx
    rw [wr, hder, eval_zero, zero_mul, zero_sub, neg_eq_zero] at v
    have ze := (mul_eq_zero.mp v).resolve_right (dp x (pos x hx)).ne'
    have pe := eq_C_of_derivative_eq_zero hder
    rw [pe, eval_C] at ze
    exact pe.trans (by rw [ze, map_zero])

/-- The specialization used for the monic polynomial with one factor per eigenvalue. -/
theorem wr_zero {n : ℕ} (s : Finset ℝ) (hc : s.card = n)
    (pos : ∀ x ∈ s, 0 < x) (P Q : ℝ[X])
    (deg : ∀ j, n ≤ j → P.coeff j = 0)
    (hq : ∀ j, 0 ≤ Q.coeff j) (top : 0 < Q.coeff (n+1))
    (hz : ∀ x ∈ s, wr P Q x = 0) : P = 0 :=
  wr_zero_above s hc pos P Q deg hq (Nat.le_succ n) top hz

end Unified.Sampling
