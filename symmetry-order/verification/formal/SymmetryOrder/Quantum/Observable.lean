import SymmetryOrder.Quantum.InverseRoot

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Density.Coordinates

/-!
# The operator measured in §3

Uniqueness of the positive inverse root identifies Y without any choice
of basis. The scalar weights are obtained from the operator trace.
-/

open Resolution Levels Real

variable {H J : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
    (d : Coordinates H) {c : ℝ} (hc : 0 ≤ c)

theorem normalized (b : HilbertBasis J ℂ H) :
    d.T.IsPositive ∧ HasSum (fun j => inner ℂ (b j) (d.T (b j))) 1 := by
  refine ⟨Resolution.positive d.e.orthonormal d.trace.summable d.nn,?_⟩
  simpa only [d.trace.tsum_eq,Complex.ofReal_one,T] using
    Resolution.trace d.e.orthonormal b d.trace.summable d.nn

theorem purity (b : HilbertBasis J ℂ H) : HasSum (fun j => ‖d.T (b j)‖^2) d.ρ.purity := by
  have hs := (d.sums (fun x => x^2) (by simp) _).mpr d.ρ.square_sum.hasSum
  rw [Levels.State.purity,← hs.tsum_eq]
  exact hs_squared d.e.orthonormal b d.trace.summable d.nn hs.summable

include hc

omit [CompleteSpace H] in
lemma response_summable : Summable fun i => response c (d.w i) :=
  ((d.sums (response c) (by simp [response]) _).mpr (d.ρ.response_sum hc).hasSum).summable

theorem response_formula : d.Y c = d.T * d.root c := by
  apply determine d.e
  intro i
  rw [Y,eigen d.e.orthonormal (d.response_summable hc),ContinuousLinearMap.mul_apply,
    d.root_eigen hc,map_smul,T,eigen d.e.orthonormal d.trace.summable,smul_smul,
    ← Complex.ofReal_mul,response,div_eq_inv_mul,factor]

theorem independent (d' : Coordinates H) (h : d.T = d'.T) : d.Y c = d'.Y c := by
  have hr := d.root_identity hc
  rw [h] at hr
  rw [d.response_formula hc,d'.response_formula hc,h,
    d'.root_unique hc (d.root_positive hc) hr]

theorem covariance (U : H ≃ₗᵢ[ℂ] H) (x : H) :
    (d.rotate U).T (U x) = U (d.T x) ∧ (d.rotate U).Y c (U x) = U (d.Y c x) :=
  ⟨transport d.e.orthonormal d.trace.summable U x,
    transport d.e.orthonormal (d.response_summable hc) U x⟩

theorem eq2 (b : HilbertBasis J ℂ H) :
    (d.Y c).IsPositive ∧ HasSum (fun j => ‖d.Y c (b j)‖^2) (d.ρ.F c) ∧
      d.ρ.F c ≤ d.ρ.purity ∧ d.ρ.purity ≤ 1 := by
  have hn (i : d.s) : 0 ≤ response c (d.w i) := div_nonneg (d.nn i) (sqrt_nonneg _)
  have h := d.sums (fun x => response c x ^ 2) (by simp [response]) (d.ρ.F c)
  have hs := h.mpr (by simp_rw [response_sq hc]; exact (d.ρ.summable_f hc).hasSum)
  refine ⟨Resolution.positive d.e.orthonormal (d.response_summable hc) hn,?_,(d.ρ.eq2 hc).2⟩
  rw [← hs.tsum_eq]
  exact hs_squared d.e.orthonormal b (d.response_summable hc) hn hs.summable

open Levels.State in
def columnSignal (b : HilbertBasis J ℂ H) (hc : 0 ≤ c) : Columns J H :=
  ⟨fun j => d.Y c (b j), by
    change Memℓp (fun j => d.Y c (b j)) 2
    rw [memℓp_gen_iff (by norm_num)]
    simpa using (d.eq2 hc b).2.1.summable⟩

open Levels.State in
theorem split (b : HilbertBasis J ℂ H) (P : Columns J H → Columns J H)
    (hp : ∀ v, inner ℂ (P v) (v - P v) = 0) :
    let x := d.columnSignal b hc
    ‖P x‖^2 + ‖x-P x‖^2 = d.ρ.F c := by
  dsimp only
  rw [SymmetryOrder.split _ _ (hp _)]
  have h := lp.norm_rpow_eq_tsum (by norm_num : 0 < (2:ℝ≥0∞).toReal) (d.columnSignal b hc)
  norm_num at h
  exact h.trans (d.eq2 hc b).2.1.tsum_eq

end Density.Coordinates

end SymmetryOrder

end
