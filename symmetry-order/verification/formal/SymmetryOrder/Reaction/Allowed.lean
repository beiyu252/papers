import SymmetryOrder.Reaction.Threshold

noncomputable section

namespace SymmetryOrder.Reaction.Spectrum

open Pauli Prediction Rate

/-!
# Restricting quadratic prediction to realizable observables

The subspace is fixed by the apparatus operations, not by the
target value of the optimized prediction.
-/

def allowed (a : ℝ) : Submodule ℝ (selfAdjoint Lab) where
  carrier := {Y | Can a (Y:Lab)}
  zero_mem' := Can.spin 0
  add_mem' := fun v w => Can.add v w
  smul_mem' := fun r _ v => Can.scale r v

section

variable {A : Type*} [AddCommGroup A] [Module ℝ A] (P : Experiment A)
  (M : Submodule ℝ A)

def subexperiment : Experiment M where
  trial := {
    signal := P.trial.signal.comp M.subtype.toAddMonoidHom
    cost := fun x => P.trial.cost x
    cross := fun x y => P.trial.cross x y
    zero := P.trial.zero
    sum _ _ := P.trial.sum _ _
    risk _ := P.trial.risk _
  }
  linear _ _ := P.linear _ _
  quadratic _ _ := P.quadratic _ _
  positive _ := P.positive _

theorem zero_signal (h : ∀ v ∈ M, P.trial.signal v = 0) : (subexperiment P M).I = 0 := by
  refine le_antisymm ?_ (subexperiment P M).bounds.1
  apply div_nonpos_of_nonpos_of_nonneg _ (by norm_num : (0:ℝ) ≤ 2)
  apply Trial.sym_le
  intro v _
  change 2 * P.trial.signal v - P.trial.cost v ≤ 0
  rw [h _ v.property]
  linarith [P.positive v]

theorem unrestricted (h : ∀ v, v ∈ M) : (subexperiment P M).I = P.I := by
  unfold Experiment.I
  congr 1
  apply le_antisymm
  · apply Trial.sym_le
    intro v _
    exact P.trial.universal v
  · apply Trial.sym_le
    intro v _
    exact (subexperiment P M).trial.universal ⟨v,h v⟩

end

namespace Radius

variable {J : Set ℝ} (P : Radius true J) {t : ℝ}

def simultaneous (t : ℝ) := allowed (P.a t) ⊓ allowed (P.companion.a t)

def limitTrial (t : ℝ) :=
  subexperiment (observe (P.companion.prepared t) (P.prepared t)) (P.simultaneous t)

theorem indistinct (ht : t ∈ J) (h : t ≤ 0) : (P.limitTrial t).I = 0 := by
  apply zero_signal
  intro v hv
  change ((P.companion.prepared t).ev v-(P.prepared t).ev v)/2 = 0
  rw [P.equality ht h (show Can (P.a t) (v:Lab) from hv.1),sub_self,zero_div]

theorem distinct (ht : t ∈ J) (h : 0 < t) : (P.limitTrial t).I = 1/2 := by
  rw [limitTrial,unrestricted _ (P.simultaneous t) (fun v =>
    ⟨(P.all_scores ht).mpr h v,(P.companion.all_scores ht).mpr h v⟩)]
  exact P.flag_read _

end Radius

end SymmetryOrder.Reaction.Spectrum
