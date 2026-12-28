import SymmetryOrder.Intrinsic.Rays
import Mathlib.Tactic.LinearCombination

noncomputable section

open scoped InnerProductSpace ComplexConjugate

namespace SymmetryOrder.Intrinsic.Exchange

/-!
# Orthogonality forces a common environment state

Superpositions test both quadratures of a matrix element. The two
inputs being compared need not be mutually orthogonal.
-/

variable {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]

def Cross (K L : Op E) :=
  ∀ u v : Ray E, ⟪(u:E),(v:E)⟫_ℂ = 0 → ⟪K u,L v⟫_ℂ = 0

variable {K L : Op E} (h : Cross K L)
include h

theorem orthogonal {x y : E} (e : ⟪x,y⟫_ℂ = 0) : ⟪K x,L y⟫_ℂ = 0 := by
  by_cases a : x = 0
  · simp [a]
  by_cases b : y = 0
  · simp [b]
  obtain ⟨u,c,rfl⟩ := rescale x a
  obtain ⟨v,d,rfl⟩ := rescale y b
  have p : c ≠ 0 := by intro j; rw [j,zero_smul] at a; contradiction
  have q : d ≠ 0 := by intro j; rw [j,zero_smul] at b; contradiction
  rw [inner_smul_left,inner_smul_right] at e
  have g := (mul_eq_zero.mp ((mul_eq_zero.mp e).resolve_left
    (by simpa using p : (starRingEnd ℂ) c ≠ 0))).resolve_left q
  rw [map_smul,map_smul,inner_smul_left,inner_smul_right,h u v g,mul_zero,mul_zero]

theorem twin (u : Ray E) {w : E} (e : ⟪(u:E),w⟫_ℂ = 0) :
    ⟪K w,L w⟫_ℂ = ⟪w,w⟫_ℂ * ⟪K u,L u⟫_ℂ := by
  have f : ⟪w,(u:E)⟫_ℂ = 0 := by rw [← inner_conj_symm,e,map_zero]
  have a : ⟪(u:E)+w,w-⟪w,w⟫_ℂ • (u:E)⟫_ℂ = 0 := by
    simp [inner_add_left,inner_sub_right,inner_smul_right,e,f,value]
  have b := orthogonal h a
  simp only [map_add,map_sub,map_smul,inner_add_left,inner_sub_right,
    inner_smul_right,orthogonal h e,orthogonal h f,zero_add,add_zero] at b
  exact sub_eq_zero.mp b

theorem independent (u v : Ray E) : ⟪K v,L v⟫_ℂ = ⟪K u,L u⟫_ℂ := by
  let c := ⟪(u:E),(v:E)⟫_ℂ
  let w := (v:E)-c • (u:E)
  have e : ⟪(u:E),w⟫_ℂ = 0 := by rw [inner_sub_right,inner_smul_right,value,mul_one,sub_self]
  have f : ⟪w,(u:E)⟫_ℂ = 0 := by rw [← inner_conj_symm,e,map_zero]
  have j : (v:E) = c • (u:E)+w := by unfold w; abel
  have g : c * conj c + ⟪w,w⟫_ℂ = 1 := by
    have p := value v
    rw [j] at p
    simpa [inner_add_left,inner_add_right,inner_smul_left,inner_smul_right,e,f,value] using p
  rw [j]
  simp only [map_add,map_smul,inner_add_left,inner_add_right,inner_smul_left,inner_smul_right,
    orthogonal h e,orthogonal h f,mul_zero,add_zero,zero_add,twin h u e]
  linear_combination (⟪K u,L u⟫_ℂ)*g

theorem no_record : ∃ z : ℂ, ∀ u : Ray E, ⟪K u,L u⟫_ℂ = z := by
  by_cases a : Nonempty (Ray E)
  · obtain ⟨u⟩ := a
    exact ⟨_,fun v => independent h u v⟩
  exact ⟨0,fun u => (a ⟨u⟩).elim⟩

end SymmetryOrder.Intrinsic.Exchange
