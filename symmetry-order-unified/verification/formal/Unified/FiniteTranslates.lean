import Unified.PeakCombination

/-!
Finite translates and high powers separate a missing phase point. A
uniform positive gap contradicts the existence of a bounded primitive.
-/
noncomputable section
namespace Unified.Phases

open Finset ProductParameter

variable {J : Type} [Fintype J] {ω : J → ℝ} {k : J → ℤ}

theorem translate_nonpos (hk : Perp ω k) (T : Finset ℝ) (b : ℝ) (N : ℕ)
    {c : ℝ} (hc : 0 < c)
    (h : ∀ t, c ≤ ∑ a ∈ T, (peak (orbit ω (t-a)) ^ N -
      peak (orbit ω t * direction k b) ^ N)) : False := by
  let f (t s : ℝ) := (peak (orbit ω t * direction k s) : ℂ)
  let g (a t : ℝ) := f (t-a) 0 ^ N - f t b ^ N
  have hp : ∀ a, Primitive (g a) := fun a =>
    translated hk (poly_pow (peak_mem ω k) N) a b
  apply (Primitive.sum_over T g hp).obstruction hc
  intro t
  have dz : direction k 0 = 1 := orbit_zero _
  simpa only [Complex.re_sum,g,f,dz,mul_one,← Complex.ofReal_pow,Complex.sub_re,
    Complex.ofReal_re] using h t

theorem impossible (hk : Perp ω k) {r : ℝ} (hr : 0 < r) (hmax : r < peak (1 : J → ℂ))
    (b : ℝ) (hb : ∀ t, peak (orbit ω t * direction k b) ≤ r) : False := by
  obtain ⟨q,hq,hm⟩ := exists_between hmax
  obtain ⟨T,ht⟩ := cover ω hm
  obtain ⟨N,hn⟩ := pow_unbounded_of_one_lt (T.card : ℝ) ((one_lt_div hr).mpr hq)
  rw [div_pow,lt_div_iff₀ (pow_pos hr N)] at hn
  apply translate_nonpos hk T b N (sub_pos.mpr hn)
  intro t
  obtain ⟨a,ha,pa⟩ := ht t
  have pos (s) : 0 < peak (orbit ω s) := peak_pos fun _ => angle_norm _
  have pos' : 0 < peak (orbit ω t * direction k b) := by
    apply peak_pos
    intro i
    simp only [Pi.mul_apply,norm_mul,direction,orbit,angle_norm,mul_one]
  rw [sum_sub_distrib,sum_const,nsmul_eq_mul]
  apply sub_le_sub
  · apply (pow_le_pow_left₀ (hr.trans hq).le pa.le N).trans
    exact single_le_sum (f := fun j => peak (orbit ω (t-j)) ^ N)
      (fun j _ => (pow_pos (pos (t-j)) N).le) ha
  exact mul_le_mul_of_nonneg_left (pow_le_pow_left₀ pos'.le (hb t) N) (Nat.cast_nonneg _)

end Unified.Phases
