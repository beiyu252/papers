import SymmetryOrder.Directional.Rows
import SymmetryOrder.Directional.Stability

noncomputable section

open Filter Set Topology
open scoped Interval

namespace SymmetryOrder.Directional.Response

/-!
# Propagation in the quotient by any closed subspace

No ideal property is required. The quotient is used as a real normed
space. We bound increments of its norm without differentiating that norm.
-/

variable {I X Y : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]
    [NormedAddCommGroup Y] [NormedSpace ℝ Y]
    {x port : ℕ → I → ℝ → X} {w : ℕ → ℝ} {s t : ℝ}

def read (T : X →L[ℝ] Y) (x : ℕ → I → ℝ → X) (n : ℕ) (i : I) (t : ℝ) :=
  ‖T (x n i t)‖

theorem observed (h : Equation [[s,t]] w x port) (iso : NoInput [[s,t]] port)
    (T : X →L[ℝ] Y) (contract : ∀ u, ‖T u‖ ≤ ‖u‖) :
    Estimate [[s,t]] w (read T x) where
  unit u hu n i := by
    rw [read,abs_of_nonneg (norm_nonneg _)]
    exact (contract _).trans (h.small u hu n i)
  localize a ha b hb n i M hM bound := by
    rw [mul_right_comm]
    apply difference (f := T ∘ x n i)
    intro u hu
    have hj := uIcc_subset_uIcc ha hb hu
    obtain ⟨v,hv,hr⟩ := h.rule u hj n i
    rw [iso u hj n i,add_zero] at hv
    refine ⟨T v,T.hasFDerivAt.comp_hasDerivAt u hv,test hr T contract hM ?_⟩
    intro j
    simpa only [read,abs_of_nonneg (norm_nonneg _)] using bound u hu j

def projection (L : Submodule ℝ X) : X →L[ℝ] (X ⧸ L) :=
  L.mkQ.mkContinuous 1 fun a => by
    rw [one_mul,Submodule.mkQ_apply]
    exact Submodule.Quotient.norm_mk_le L a

theorem closed (r : Rates w) (time : ¬ Summable (step w))
    (h : Equation [[s,t]] w x port) (iso : NoInput [[s,t]] port)
    (L : Submodule ℝ X) (cl : IsClosed (L : Set X)) (start : ∀ n i, x n i s ∈ L) :
    ∀ n i, x n i t ∈ L := by
  letI : IsClosed (L : Set X) := cl
  have e := observed h iso (projection L) (Submodule.Quotient.norm_mk_le L)
  have z : Silent (read (projection L) x) s := by
    intro n i
    exact norm_eq_zero.mpr ((Submodule.Quotient.mk_eq_zero L).2 (start n i))
  have a := propagate r e (Set.Subset.refl _) z time
  intro n i
  exact (Submodule.Quotient.mk_eq_zero L).1 (norm_eq_zero.mp (a n i))

theorem finite (r : Rates w) {C : ℝ} (hc : 0 < C) (g : ceiling w C)
    (h : Equation [[s,t]] w x port) (iso : NoInput [[s,t]] port)
    (T : X →L[ℝ] Y) (contract : ∀ a, ‖T a‖ ≤ ‖a‖)
    (n m : ℕ) (hn : 0 < n) (z : Bound (read T x) (level (n*2^m)) s)
    (ht : |t-s| ≤ m*(1/(8*C))) :
    ∀ k i, ‖T (x k i t)‖ ≤ level n * 2^k := by
  intro k i
  have e := resolution r hc g (observed h iso T contract) (Set.Subset.refl _) n m hn z ht k i
  rwa [read,abs_of_nonneg (norm_nonneg _)] at e

end SymmetryOrder.Directional.Response
