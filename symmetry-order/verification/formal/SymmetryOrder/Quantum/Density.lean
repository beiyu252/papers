import SymmetryOrder.Quantum.Functional
import SymmetryOrder.Quantum.Countable

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Levels.State

/-!
# Positive trace-normalized states in spectral coordinates

A state is specified by an orthonormal family and its probability weights.
The response is the same operator in all such descriptions. There is no
assumption about the unitary's dependence on time.
-/

open Resolution Real
variable {H J : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
    (ρ : State) {e : ℕ → H} (he : Orthonormal ℂ e)
    {c : ℝ} (hc : 0 ≤ c)

def densityOp (e : ℕ → H) := op e ρ.p
def Y (e : ℕ → H) (c : ℝ) := op e (fun i => response c (ρ.p i))

lemma response_nn (i : ℕ) : 0 ≤ response c (ρ.p i) :=
  div_nonneg (ρ.nn i) (sqrt_nonneg _)

include hc
lemma response_sum : Summable fun i => response c (ρ.p i) :=
  Summable.of_nonneg_of_le (ρ.response_nn) (fun i =>
    div_le_self (ρ.nn i) (Real.one_le_sqrt.mpr
      (le_add_of_nonneg_right (mul_nonneg hc (sq_nonneg _))))) ρ.trace.summable

include he
omit hc in
theorem normalized (b : HilbertBasis J ℂ H) :
    (ρ.densityOp e).IsPositive ∧
    HasSum (fun j => inner ℂ (b j) (ρ.densityOp e (b j))) 1 := by
  refine ⟨Resolution.positive he ρ.trace.summable ρ.nn,?_⟩
  simpa only [ρ.trace.tsum_eq,Complex.ofReal_one] using
    Resolution.trace he b ρ.trace.summable ρ.nn

theorem independent (τ : State) {d : ℕ → H} (hd : Orthonormal ℂ d)
    (h : ρ.densityOp e = τ.densityOp d) : ρ.Y e c = τ.Y d c := by
  let k := fun r => (√(1+c*r^2))⁻¹
  have hk (r : ℝ) : k r*r = response c r := by rw [response,div_eq_inv_mul]
  have hh (σ : State) : Summable (fun i => k (σ.p i)*σ.p i) := by
    simp_rw [hk]
    exact σ.response_sum hc
  have hu := Resolution.unique he hd ρ.trace.summable ρ.nn τ.trace.summable τ.nn k
    (fun _ _ => inv_nonneg.mpr (sqrt_nonneg _)) (hh ρ) (hh τ) h
  simp_rw [hk] at hu
  exact hu

theorem covariance (U : H ≃ₗᵢ[ℂ] H) (x : H) :
    ρ.densityOp (U ∘ e) (U x) = U (ρ.densityOp e x) ∧
    ρ.Y (U ∘ e) c (U x) = U (ρ.Y e c x) :=
  ⟨transport he ρ.trace.summable U x,transport he (ρ.response_sum hc) U x⟩

theorem spectral_response :
    (ρ.Y e c).IsPositive ∧
    (∀ i, ρ.Y e c (e i) = (response c (ρ.p i) : ℂ) • e i) ∧
    (∀ x, (∀ i, inner ℂ (e i) x = 0) → ρ.Y e c x = 0) :=
  ⟨Resolution.positive he (ρ.response_sum hc) ρ.response_nn,
    eigen he (ρ.response_sum hc), fun _ hx => kernel he (ρ.response_sum hc) hx⟩

theorem hs_formula (b : HilbertBasis J ℂ H) :
    HasSum (fun j => ‖ρ.Y e c (b j)‖^2) (ρ.F c) := by
  rw [← (ρ.eq2 hc).1]
  apply hs_squared he b (ρ.response_sum hc) ρ.response_nn
  simp_rw [response_sq hc]
  exact ρ.summable_f hc

omit hc he in
theorem trace_three_halves (b : HilbertBasis J ℂ H) (h : Orthonormal ℂ e) :
    HasSum (fun j => inner ℂ (b j) (op e (fun i => ρ.p i*√(ρ.p i)) (b j)))
      ((∑' i, ρ.p i*√(ρ.p i)) : ℝ) := by
  have hn (i : ℕ) := mul_nonneg (ρ.nn i) (sqrt_nonneg (ρ.p i))
  exact Resolution.trace h b (.of_nonneg_of_le hn ρ.weight_bound ρ.trace.summable) hn

/-- Coordinates in the Hilbert space of square-summable columns. -/
abbrev Columns (J H : Type*) [NormedAddCommGroup H] := lp (fun _ : J => H) 2

def columns (he : Orthonormal ℂ e) (hc : 0 ≤ c) (b : HilbertBasis J ℂ H) :
    Columns J H :=
  ⟨fun j => ρ.Y e c (b j), by
    change Memℓp (fun j => ρ.Y e c (b j)) 2
    rw [memℓp_gen_iff (by norm_num)]
    simpa using (ρ.hs_formula he hc b).summable⟩

theorem split_columns (b : HilbertBasis J ℂ H) (P : Columns J H → Columns J H)
    (hp : ∀ v, inner ℂ (P v) (v - P v) = 0) :
    ‖P (ρ.columns he hc b)‖^2 + ‖ρ.columns he hc b-P (ρ.columns he hc b)‖^2 = ρ.F c := by
  rw [SymmetryOrder.split _ _ (hp _)]
  have h := lp.norm_rpow_eq_tsum (by norm_num : 0 < (2:ℝ≥0∞).toReal) (ρ.columns he hc b)
  norm_num at h
  exact h.trans (ρ.hs_formula he hc b).tsum_eq

theorem unitary_sum (b : HilbertBasis J ℂ H) (U : H ≃ₗᵢ[ℂ] H)
    (P Q : Columns J H → Columns J H) (hp : ∀ v, inner ℂ (P v) (v-P v) = 0)
    (hq : ∀ v, inner ℂ (Q v) (v-Q v) = 0) :
    let x := ρ.columns he hc b
    let y := ρ.columns (he.comp_linearIsometry U.toLinearIsometry) hc b
    ‖Q y‖^2 + ‖y-Q y‖^2 = ‖P x‖^2 + ‖x-P x‖^2 := by
  exact (ρ.split_columns _ hc b Q hq).trans (ρ.split_columns he hc b P hp).symm

end Levels.State

end SymmetryOrder

end
