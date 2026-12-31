import Mathlib.Tactic.LinearCombination
import Mathlib.FieldTheory.Differential.Basic
import Mathlib.RingTheory.AlgebraicIndependent.AlgebraicClosure

/-!
The point at infinity. A logarithmic differential of a rational function
has at most a simple pole there. We express this by the strict degree
inequality on the coefficient of dh and use it before any division by dh.
-/
noncomputable section
namespace Unified.AtInfinity

open Polynomial IntermediateField Finset

variable {E F : Type} [Field E] [Field F] [Algebra E F]
  {h v a b : F}

def Proper (E : Type) [Field E] [Algebra E F] (h v a : F) : Prop :=
  ∃ p q : E[X], p.degree < q.degree ∧ aeval h p * v = a * aeval h q

theorem zero (E : Type) [Field E] [Algebra E F] (h v : F) :
    Proper E h v 0 := ⟨0, 1, by simp, by simp⟩

theorem add (ha : Proper E h v a) (hb : Proper E h v b) : Proper E h v (a + b) := by
  obtain ⟨p,q,hpq,ea⟩ := ha
  obtain ⟨r,s,hrs,eb⟩ := hb
  refine ⟨p*s + q*r, q*s, (degree_add_le _ _).trans_lt ?_, ?_⟩
  · rw [degree_mul, degree_mul, degree_mul]
    exact max_lt (WithBot.add_lt_add_right (bot_le.trans_lt hrs).ne' hpq)
      (WithBot.add_lt_add_left (bot_le.trans_lt hpq).ne' hrs)
  · simp only [map_add, map_mul]
    linear_combination aeval h s * ea + aeval h q * eb

theorem scale (c : E) (ha : Proper E h v a) :
    Proper E h v (algebraMap E F c * a) := by
  by_cases hc : c = 0
  · rw [hc, map_zero, zero_mul]
    exact zero _ _ _
  obtain ⟨p,q,hpq,ea⟩ := ha
  refine ⟨C c * p, q, by rwa [degree_C_mul hc], ?_⟩
  rw [map_mul, aeval_C, mul_assoc, ea, mul_assoc]

theorem sub (ha : Proper E h v a) (hb : Proper E h v b) : Proper E h v (a - b) := by
  simpa only [map_neg, map_one, neg_one_mul, sub_eq_add_neg] using
    add ha (scale (-1 : E) hb)

theorem sum_terms {ι : Type} (s : Finset ι) (c : ι → E) (f : ι → F)
    (ha : ∀ i, Proper E h v (f i)) : Proper E h v (∑ i ∈ s, algebraMap E F (c i) * f i) := by
  classical
  induction s using Finset.induction_on with
  | empty => rw [sum_empty]; exact zero _ _ _
  | @insert i s hi ih => rw [sum_insert hi]; exact add (scale _ (ha i)) ih

theorem excludes_constant (ht : Transcendental E h) (hv : v ≠ 0) (c : E) (hc : c ≠ 0) :
    ¬ Proper E h v (algebraMap E F c * v) := by
  rintro ⟨p,q,hd,he⟩
  have hp : p = C c * q := by
    apply (transcendental_iff_injective.mp ht)
    rw [map_mul, aeval_C]
    exact mul_right_cancel₀ hv (by rw [he]; ring)
  rw [hp, degree_C_mul hc] at hd
  exact lt_irrefl _ hd

theorem eval_chain (D : Derivation ℤ F F) (hd : ∀ c : E, D (algebraMap E F c) = 0)
    (h : F) (p : E[X]) : D (aeval h p) = aeval h (derivative p) * D h := by
  induction p using Polynomial.induction_on' with
  | add p q hp hq => simp only [map_add,hp,hq,add_mul]
  | monomial n c =>
    rw [← C_mul_X_pow_eq_monomial, map_mul, aeval_C, map_pow, aeval_X,
      D.leibniz, hd, smul_zero, add_zero, D.leibniz_pow, derivative_C_mul, derivative_X_pow]
    simp only [map_mul, aeval_C, map_pow, aeval_X, smul_eq_mul, nsmul_eq_mul, map_natCast]
    ring

theorem poly_log (D : Derivation ℤ F F) (hd : ∀ c : E, D (algebraMap E F c) = 0)
    (ht : Transcendental E h) (p : E[X]) :
    Proper E h (D h) (D (aeval h p) / aeval h p) := by
  by_cases hp : p = 0
  · simp only [hp, map_zero, zero_div]
    exact zero _ _ _
  have hn : aeval h p ≠ 0 := fun he =>
    hp (transcendental_iff_injective.mp ht (he.trans (map_zero _).symm))
  exact ⟨_, p, degree_derivative_lt hp, by rw [eval_chain D hd, div_mul_cancel₀ _ hn]⟩

theorem rat_log (D : Derivation ℤ F F) (hd : ∀ c : E, D (algebraMap E F c) = 0)
    (ht : Transcendental E h) {f : F} (hf : f ∈ E⟮h⟯) :
    Proper E h (D h) (D f / f) := by
  obtain ⟨p,q,rfl⟩ := (mem_adjoin_simple_iff E _).mp hf
  by_cases hp : aeval h p = 0
  · simp only [hp, zero_div, map_zero]; exact zero _ _ _
  by_cases hq : aeval h q = 0
  · simp only [hq, div_zero, map_zero]; exact zero _ _ _
  letI : Differential F := ⟨D⟩
  rw [show D (aeval h p / aeval h q) / (aeval h p / aeval h q) =
      D (aeval h p) / aeval h p - D (aeval h q) / aeval h q from
      Differential.logDeriv_div _ _ hp hq]
  exact sub (poly_log D hd ht p) (poly_log D hd ht q)

end Unified.AtInfinity
