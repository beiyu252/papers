import SymmetryOrder.Reaction.Contrast
import SymmetryOrder.Reaction.Differentials
import SymmetryOrder.Reaction.Gains

noncomputable section

open Set Topology Filter

namespace SymmetryOrder.Reaction.Pauli

/-!
# Phase sensitive drift of a local quantum observer

The generators may vary arbitrarily with time. Common generators
preserve information for every pair, with no stationarity requirement.
-/

def pureIndex (r s : Tri) := (1-inner3 r s)/4
def flux (k l r s : Tri) := -inner3 (k-l) (wedge r s)/2

theorem torque_pair (k l r s : Tri) :
    inner3 (turn k r) s + inner3 r (turn l s) = 2 * inner3 (k-l) (wedge r s) := by
  simp [turn,wedge,inner3]
  ring

variable {J : Set ℝ} {t u : ℝ} {r s k l : ℝ → Tri}

theorem instant (a : HasDerivAt r (turn (k t) (r t)) t)
    (b : HasDerivAt s (turn (l t) (s t)) t) :
    HasDerivAt (fun x => pureIndex (r x) (s x)) (flux (k t) (l t) (r t) (s t)) t := by
  convert ((dotD a b).const_sub 1).div_const 4 using 1
  rw [torque_pair,flux]
  ring

theorem dot (o : IsOpen J) (j : IsPreconnected J) (ht : t ∈ J) (hu : u ∈ J)
    (a : ∀ x ∈ J, HasDerivAt r (turn (k x) (r x)) x)
    (b : ∀ x ∈ J, HasDerivAt s (turn (k x) (s x)) x) :
    inner3 (r t) (s t) = inner3 (r u) (s u) := by
  refine Flow.steady (x := fun v => inner3 (r v) (s v)) o j ?_ ht hu
  intro x hx
  simpa only [torque_pair,sub_self,show ∀ w, inner3 0 w = 0 by simp [inner3],mul_zero]
    using dotD (a _ hx) (b _ hx)

theorem polarized (r s : Tri) :
    norm2 (center r s) = (norm2 r+norm2 s+2*inner3 r s)/4 ∧
    norm2 (gap r s) = (norm2 r+norm2 s-2*inner3 r s)/4 ∧
    inner3 (center r s) (gap r s) = (norm2 r-norm2 s)/4 := by
  simp [gap,center,sq_components,inner3]
  refine ⟨?_,?_,?_⟩ <;> ring

theorem common (o : IsOpen J) (j : IsPreconnected J) (ht : t ∈ J) (hu : u ∈ J)
    (a : ∀ x ∈ J, HasDerivAt r (turn (k x) (r x)) x)
    (b : ∀ x ∈ J, HasDerivAt s (turn (k x) (s x)) x)
    (p : ball (r t)) (q : ball (s t)) (v : ball (r u)) (w : ball (s u)) :
    info _ _ p q = info _ _ v w := by
  have e : norm2 (r t) = norm2 (r u) := dot o j ht hu a a
  have f : norm2 (s t) = norm2 (s u) := dot o j ht hu b b
  obtain ⟨A,B,C⟩ := polarized (r t) (s t)
  obtain ⟨X,Y,Z⟩ := polarized (r u) (s u)
  rw [contrast,contrast,quotient,quotient,A,B,C,X,Y,Z,e,f,dot o j ht hu a b]

theorem local_drift (o : IsOpen J) (ht : t ∈ J)
    (a : HasDerivAt r (turn (k t) (r t)) t) (b : HasDerivAt s (turn (l t) (s t)) t)
    (p : ∀ x ∈ J, norm2 (r x) = 1) (q : ∀ x ∈ J, norm2 (s x) = 1)
    {I : ℝ → ℝ} (S : ℝ → Sample) (d u v : ℝ → ℝ)
    (e : ∀ x, ∀ h : x ∈ J, I x = total
      (Rate.observe (prepare (r x) (p x h).le) (prepare (s x) (q x h).le))
      (S x) (d x) (u x) (v x)) :
    HasDerivAt I (flux (k t) (l t) (r t) (s t)) t := by
  refine (instant a b).congr_of_eventuallyEq ?_
  filter_upwards [o.mem_nhds ht] with x h
  rw [e x h,sum]
  exact pure (p x h) (q x h)

end SymmetryOrder.Reaction.Pauli
