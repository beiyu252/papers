import SymmetryOrder.Quantum.Gaps
import SymmetryOrder.Quantum.Exponents

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Kraus

/-! # Theorem 2 including optimality, Theorem 3 with the actual errors, Appendix A.3 -/

open Probe

def universal (c : ℝ) :=
  ∀ (d : ℕ) [Nontrivial (Fin d)] (E : Mat (Fin d) → Mat (Fin d)) (p : Fin d → ℝ),
    CPTP E → Prob p → StrictAnti p →
      (three p c E ↔ conjugation E) ∧ (conjugation E ↔ allScales E)

theorem exact_range {c : ℝ} (hc : 0 ≤ c) : universal c ↔ c ≤ 4/3 := by
  constructor
  · intro h
    by_contra! ht
    obtain ⟨E,p,he,hp,hs,h3,hn⟩ := Qubit.sharp_boundary ht
    exact hn ((h 2 E p he hp hs).1.mp h3)
  · intro ht _ _ E p he hp hs
    exact theorem2 he hp hs.injective hc ht

variable {d : ℕ} [Nontrivial (Fin d)]

def discrepancy (E : Mat (Fin d) → Mat (Fin d)) (c : ℝ) (X : Mat (Fin d)) :=
  |detector c (E X) - detector c X|

theorem measured_bound {E : Mat (Fin d) → Mat (Fin d)} (he : CPTP E)
    {p : Fin d → ℝ} (hp : Prob p) (hs : StrictAnti p)
    {c : ℝ} (hc : 0 ≤ c) (ht : c ≤ 4/3) :
    ∃ U : Mat (Fin d), Uᴴ*U = 1 ∧ U*Uᴴ = 1 ∧ diamond E (rotate U) ≤
      min 2 (6*totalBudget c d (gMin p)
        (discrepancy E c (mixed (Fin d))) (discrepancy E c (diag p))
        (discrepancy E c (plus (Fin d)))) := by
  obtain ⟨hg,hsep⟩ := strict_gap hs
  have h := theorem3 he hp hg hsep hc ht le_rfl le_rfl le_rfl
  simpa only [dim,Fintype.card_fin] using h

namespace Qubit
theorem appendix :
    Tendsto (fun t => offset t^2/t^2) (𝓝[>] (0:ℝ)) (𝓝 (1/8)) ∧
    Tendsto (fun t => epsilon 1 t/t^2) (𝓝[>] (0:ℝ)) (𝓝 (4/125)) ∧
    Tendsto (fun t => epsilon (4/3) t/t^4) (𝓝[>] (0:ℝ)) (𝓝 (9/512)) := by
  refine ⟨?_,?_,quartic⟩
  · have h := (speed_cont.pow 2).continuousWithinAt (x := 0) (s := Ioi (0:ℝ))
    rw [← speed_zero]
    apply h.tendsto.congr'
    filter_upwards [self_mem_nhdsWithin] with x hx
    have hp : 0 < x := hx
    change speed x^2 = _
    rw [offset,mul_pow,mul_div_cancel_left₀ _ (pow_ne_zero _ hp.ne')]
  · simpa only [show (4-3*(1:ℝ))/(16*(1+1/4)^3) = 4/125 by norm_num] using
      quadratic (c := 1) zero_le_one (by norm_num)

end Qubit

end Kraus

end SymmetryOrder

end
