import Unified.BranchModel
import Mathlib.Analysis.Complex.Polynomial.Basic

/-! Finitely many exceptional base values and the exact fibre cardinality. -/
noncomputable section
namespace Unified.BranchModel

open Polynomial Filter ClearBranches

def Regular (p : Curve) (z : ℂ) : Prop :=
  (fiber p z).natDegree = p.natDegree ∧ (fiber p z).eval 0 ≠ 0 ∧ (fiber p z).Separable

theorem outside_zeros {q : ℂ[X]} (hq : q ≠ 0) :
    ∀ᶠ z in cofinite, eval z q ≠ 0 := by
  rw [eventually_cofinite]
  simp only [ne_eq,not_not]
  exact finite_setOf_isRoot hq

theorem regular_cofinite {p : Curve} (hp : Certificate p) :
    ∀ᶠ z in cofinite, Regular p z := by
  obtain ⟨hc,r,s,d,nd,he⟩ := hp
  have hl : p.leadingCoeff ≠ 0 := leadingCoeff_ne_zero.mpr
    (fun e => hc (by rw [e,coeff_zero]))
  filter_upwards [outside_zeros hl,outside_zeros hc,outside_zeros nd] with z hz h0 hd
  refine ⟨natDegree_eq_of_le_of_coeff_ne_zero natDegree_map_le ?_,?_,?_⟩
  · rw [fiber,coeff_map]
    exact hz
  · rw [← coeff_zero_eq_eval_zero, fiber, coeff_map]
    exact h0
  have hb := congrArg (Polynomial.map (evalRingHom z)) he
  rw [Polynomial.map_add, Polynomial.map_mul, Polynomial.map_mul, ← derivative_map,
    Polynomial.map_C] at hb
  let e := (evalRingHom z) d
  have en : e ≠ 0 := hd
  have iden : C e⁻¹ * C e = (1 : ℂ[X]) := by rw [← map_mul,inv_mul_cancel₀ en,map_one]
  refine ⟨C e⁻¹ * fiber r z, C e⁻¹ * fiber s z, ?_⟩
  rw [mul_assoc,mul_assoc,← mul_add]
  exact (congrArg (C e⁻¹ * ·) hb).trans iden

variable {p : Curve} {z w : ℂ}

theorem fiber_ne (hr : Regular p z) : fiber p z ≠ 0 :=
  fun e => hr.2.1 (by rw [e,eval_zero])

theorem root_ne (hr : Regular p z) (hw : atPoint p z w = 0) : w ≠ 0 := by
  rintro rfl
  exact hr.2.1 hw

theorem simple (hr : Regular p z) (hw : atPoint p z w = 0) :
    (derivative (fiber p z)).eval w ≠ 0 := by
  obtain ⟨u,v,h⟩ := (separable_def _).mp hr.2.2
  intro he
  have hx : (fiber p z).eval w = 0 := hw
  have e := congrArg (eval w) h
  rw [eval_add,eval_mul,eval_mul,hx,he,mul_zero,mul_zero,zero_add,eval_one] at e
  exact zero_ne_one e

def rootsAt (p : Curve) (z : ℂ) : Finset ℂ := by
  classical
  exact (fiber p z).roots.toFinset

theorem mem_rootsAt (hr : Regular p z) : w ∈ rootsAt p z ↔ atPoint p z w = 0 := by
  rw [rootsAt,Multiset.mem_toFinset,mem_roots (fiber_ne hr)]
  rfl

theorem count (hr : Regular p z) : (rootsAt p z).card = p.natDegree := by
  rw [rootsAt,Multiset.toFinset_card_of_nodup (nodup_roots hr.2.2),
    splits_iff_card_roots.mp (IsAlgClosed.splits _),hr.1]

end Unified.BranchModel
