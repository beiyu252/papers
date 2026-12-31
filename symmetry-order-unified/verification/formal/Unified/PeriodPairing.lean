import Unified.IntegralOrthogonal
import Unified.StrictLogPairing

/-!
The real orthogonal-complement step in the circle proof. Knowing
all integral products places the log difference in W. Differences
of positive root tuples lie in its perpendicular space.
-/
noncomputable section
namespace Unified.IntegralSpace

open Finset

variable {I : Type} [Fintype I]

theorem twice (W : Submodule ℝ (I → ℝ)) : perp (perp W) = W := by
  apply le_antisymm
  · intro x hx
    by_contra hn
    obtain ⟨f,ne,k⟩ := Submodule.exists_le_ker_of_notMem hn
    let d (i : I) := f ((Pi.basisFun ℝ I) i)
    have e (v : I → ℝ) : ∑ i, v i * d i = f v := by
      have h := congrArg f ((Pi.basisFun ℝ I).sum_repr v)
      simpa only [map_sum,map_smul,Pi.basisFun_repr,smul_eq_mul,d] using h
    have mem : d ∈ perp W := by
      intro v hv
      rw [show (∑ i, d i * v i) = ∑ i, v i * d i from sum_congr rfl fun _ _ => mul_comm _ _,e]
      exact k hv
    exact ne ((e x).symm.trans (hx d mem))
  · intro x hx y hy
    exact (sum_congr rfl fun _ _ => mul_comm _ _).trans (hy x hx)

variable {x y : I → ℝ} {S : Set (I → ℤ)}

theorem log_difference (hx : ∀ i, 0 < x i) (hy : ∀ i, 0 < y i)
    (h : ∀ k ∈ orthogonal S, ∏ i, x i ^ k i = ∏ i, y i ^ k i) :
    (fun i => Real.log (x i) - Real.log (y i)) ∈ space S := by
  rw [← twice (space S),integral_span,orthogonality]
  intro k hk
  simp only [sub_mul,sum_sub_distrib]
  have he := congrArg Real.log (h k hk)
  rw [Monodromy.log_total hx,Monodromy.log_total hy] at he
  simpa only [mul_comm] using sub_eq_zero.mpr he

theorem separate (hx : ∀ i, 0 < x i) (hy : ∀ i, 0 < y i)
    (xx : x ∈ perp (space S)) (yy : y ∈ perp (space S))
    (h : ∀ k ∈ orthogonal S, ∏ i, x i ^ k i = ∏ i, y i ^ k i) : ∀ i, x i = y i :=
  Monodromy.strict_pairing hx hy ((perp (space S)).sub_mem xx yy _ (log_difference hx hy h))

end Unified.IntegralSpace
