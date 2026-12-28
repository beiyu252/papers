import SymmetryOrder.Reaction.Menu

noncomputable section

open Set

namespace SymmetryOrder.Reaction.Spectrum

open Pauli Prediction

/-!
# Exact observability threshold for the whole direct-sum algebra

The decoder takes the radius but not the occupied block. The
energy matrix is invertible in the spin factor. This makes the
cut at the reference radius an if-and-only-if criterion.
-/

theorem synthesize {a : ℝ} (h : 1 < a) (X : Lab) : Can a X := by
  let M := H a + uniform (-(H a false))
  let N := (gap a)⁻¹ • inverse
  have m : Can a M := Can.level.add (Can.spin _)
  have e : uniform (X false) + M * uniform (N*(X true-X false)) = X := by
    funext j
    cases j
    · simp [M,uniform]
    · simp only [Pi.add_apply,Pi.mul_apply,M,uniform,← sub_eq_add_neg,← mul_assoc]
      rw [show N = (gap a)⁻¹ • inverse from rfl,inverse_block h,one_mul]
      abel
  exact e ▸ (Can.spin (X false)).add (m.mul (Can.spin _))

theorem available (a : ℝ) (X : Lab) :
    Can a X ↔ 1 < a ∨ X false = X true := by
  constructor
  · intro p
    exact or_iff_not_imp_left.mpr (fun h => blind (le_of_not_gt h) p)
  · rintro (p|p)
    · exact synthesize p _
    · have e : uniform (X false) = X := by
        funext j
        cases j
        · rfl
        · exact p
      exact e ▸ Can.spin _

theorem threshold (a : ℝ) :
    (∀ X, Can a X) ↔ 1 < a := by
  refine ⟨fun p => ?_, fun p X => synthesize p X⟩
  rcases (available a flag).mp (p flag) with v|v
  · exact v
  · have k := congrArg (fun M : Q => M 0 0) v
    norm_num [flag] at k

namespace Radius

variable {J : Set ℝ} {j : Bool} (P : Radius j J) {t : ℝ}

def prepared (t : ℝ) := state j (P.live t) (P.pure t).le

theorem all_scores (ht : t ∈ J) :
    (∀ X, Can (P.a t) X) ↔ 0 < t := by
  rw [threshold,← P.start]
  exact P.ordered.lt_iff_lt P.zero ht

theorem substitute {r s : Tri} (h : ball r) (k : ball s) (e : r = s) (x : Pauli.Q) :
    (prepare r h).ev x = (prepare s k).ev x := by
  subst s
  rfl

theorem equality (Q : Radius true J) (ht : t ∈ J) (h : t ≤ 0)
    {X : Lab} (p : Can (Q.a t) X) :
    (Q.prepared t).ev X = (Q.companion.prepared t).ev X := by
  have v := blind (Q.common ht h).2.1 p
  have e : Q.live t = Q.companion.live t := by
    rw [live,live,Q.angles ht h]
  change (prepare _ (Q.pure t).le).ev (X true) = (prepare _ (Q.companion.pure t).le).ev (X false)
  rw [v]
  exact substitute _ _ e _

theorem flag_read (Q : Radius true J) (t : ℝ) :
    (Rate.observe (Q.companion.prepared t) (Q.prepared t)).I = 1/2 :=
  full _ _

end Radius

end SymmetryOrder.Reaction.Spectrum
