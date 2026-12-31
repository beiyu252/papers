import Unified.ConstantProducts
import Unified.GermRigidity

/-!
Take logarithmic derivatives only after the loop obstruction has shown
that the indicated products are constant. Pair the resulting equations
with derivatives of the integral basis elements.
-/
noncomputable section
namespace Unified.ProductParameter

open Finset Germs IntermediateField Filter Topology

variable {F I : Type} [Field F] [Fintype I]

theorem power_rate (D : Derivation ℤ F F) {x : F} (hx : x ≠ 0) (k : ℤ) :
    D (x ^ k) / x ^ k = (k : F) * (D x / x) := by
  rw [D.leibniz_zpow,zpow_sub₀ hx,zpow_one,zsmul_eq_mul,smul_eq_mul]
  have hn := zpow_ne_zero k hx
  field_simp

theorem log_product (D : Derivation ℤ F F) {x : I → F} (hx : ∀ i, x i ≠ 0)
    {k : I → ℤ} (hp : D (∏ i, x i ^ k i) = 0) :
    ∑ i, (k i : F) * (D (x i) / x i) = 0 := by
  letI : Differential F := ⟨D⟩
  have e := Differential.logDeriv_prod I univ (fun i => x i ^ k i)
    (fun i _ => zpow_ne_zero _ (hx i))
  change D (∏ i, x i ^ k i) / _ = ∑ i, D (x i ^ k i) / x i ^ k i at e
  rw [hp,zero_div] at e
  exact (sum_congr rfl (fun i _ => (power_rate D (hx i) (k i)).symm)).trans e.symm

theorem fisher [CharZero F] (D : Derivation ℤ F F) {x : I → F} (hx : ∀ i, x i ≠ 0)
    (hp : ∀ k : I → ℤ, Perp x k → D (∏ i, x i ^ k i) = 0) :
    ∑ i, (D (x i)) ^ 2 / x i = 0 := by
  obtain ⟨d,r,k,eq,perp⟩ := decompose x
  have lin (i) : D (x i) = ∑ j, (k j i : F) * D (r j) := by
    rw [eq,map_sum]
    exact sum_congr rfl fun j _ => (map_zsmul D _ _).trans (zsmul_eq_mul _ _)
  calc
    _ = ∑ i, ∑ j, D (r j) * ((k j i : F) * (D (x i) / x i)) := by
      apply sum_congr rfl
      intro i _
      rw [sq,mul_div_assoc,lin i,sum_mul]
      apply sum_congr rfl
      intro j _
      ring
    _ = 0 := by
      rw [sum_comm]
      exact sum_eq_zero fun j _ => by rw [← mul_sum,log_product D hx (hp _ (perp j)),mul_zero]

theorem rigidity {a : ℝ} {f : I → ℝ → ℝ}
    (hf : ∀ i, AnalyticAt ℝ (f i) a) (hp : ∀ i, 0 < f i a)
    {z : G a} (alg : ∀ i, IsAlgebraic ℂ⟮z⟯ (realGerm (hf i)))
    {c : ℝ} (he : ∃ᶠ t in 𝓝[≠] a, ∑ i, f i t * Real.log (f i t) = c) :
    ∀ᶠ t in 𝓝 a, ∀ i, f i t = f i a := by
  letI : CharZero (G a) := by
    constructor
    intro m n e
    apply Nat.cast_injective (R := ℂ)
    apply (algebraMap ℂ (G a)).injective
    simpa only [map_natCast] using e
  exact positive_rigidity hf hp
    (fisher (time a) (fun i => positive_ne (hf i) (hp i))
      (fun _ hk => constant_product hf hp alg he hk))

end Unified.ProductParameter
