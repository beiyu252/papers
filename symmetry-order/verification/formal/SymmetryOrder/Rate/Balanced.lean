import SymmetryOrder.Prediction.Risk
import Mathlib.Tactic.FieldSimp

noncomputable section

namespace SymmetryOrder.Rate

open Prediction

/-!
# A random control arm

The active arm uses the original contrast. In the other arm the preparation
is resampled from the pooled state independently of the label. Thus both
arms have identical costs but only the first carries a signed mean.
-/

variable {A : Type*} [AddCommGroup A] [Module ℝ A]

structure Experiment (A : Type*) [AddCommGroup A] [Module ℝ A] where
  trial : Trial A
  linear : ∀ r : ℝ, ∀ a, trial.signal (r • a) = r * trial.signal a
  quadratic : ∀ r : ℝ, ∀ a, trial.cost (r • a) = r^2 * trial.cost a
  positive : ∀ a, 0 ≤ trial.cost a

namespace Experiment

variable (P : Experiment A)

def pair : Trial (A × A) where
  signal := {
    toFun := fun x => P.trial.signal x.1/2
    map_zero' := by simp
    map_add' := by intro a b; simp [add_div]
  }
  cost x := (P.trial.cost x.1 + P.trial.cost x.2)/2
  cross x y := (P.trial.cross x.1 y.1 + P.trial.cross x.2 y.2)/2
  zero := by simp [P.trial.zero]
  sum x y := by simp only [Prod.fst_add,Prod.snd_add,P.trial.sum]; ring
  risk x := by
    change 2*(P.trial.signal x.1/2) - _ ≤ _
    linarith [P.trial.risk x.1,P.positive x.2]

theorem pooled (x y : A) :
    P.pair.gain (x,y) = (P.trial.gain x - P.trial.cost y)/2 := by
  change 2*(P.trial.signal x/2) - (P.trial.cost x + P.trial.cost y)/2 = _
  rw [Trial.gain]
  ring

theorem all_scores : P.pair.total = P.trial.total/2 := by
  apply le_antisymm
  · apply Trial.sym_le
    rintro ⟨x,y⟩ _
    rw [P.pooled]
    linarith [P.positive y,P.trial.universal x]
  · rw [div_le_iff₀ (by norm_num : (0:ℝ) < 2)]
    apply Trial.sym_le
    intro x _
    have h := P.pair.universal (x,0)
    rw [P.pooled,P.trial.zero] at h
    linarith

/-- Fixed pairs are the image of one score sent to arms with weights u,w. -/
def line (A : Type*) [AddCommGroup A] [Module ℝ A] (u w : ℝ) : AddSubgroup (A × A) where
  carrier := {x | ∃ a, x = (u • a,w • a)}
  zero_mem' := ⟨0,by simp; rfl⟩
  add_mem' := by
    rintro _ _ ⟨x,rfl⟩ ⟨y,rfl⟩
    exact ⟨x+y,by simp [smul_add]⟩
  neg_mem' := by
    rintro _ ⟨x,rfl⟩
    exact ⟨-x,by simp⟩

def S (u w : ℝ) := P.pair.sym (line A u w)
def O (u w : ℝ) := P.pair.ord (line A u w)
def I := P.trial.total/2

theorem sum (u w : ℝ) : P.S u w + P.O u w = P.I :=
  (P.pair.decompose _).trans P.all_scores

theorem bounds : 0 ≤ P.I ∧ P.I ≤ 1/2 := by
  unfold I Trial.total
  constructor <;> linarith [(P.trial.range ⊤).1,(P.trial.range ⊤).2]

theorem line_gain (u w : ℝ) (a : A) :
    P.pair.gain (u • a,w • a) =
    (2*u*P.trial.signal a - (u^2+w^2)*P.trial.cost a)/2 := by
  rw [P.pooled,Trial.gain,P.linear,P.quadratic,P.quadratic]
  ring

theorem rescale {u w : ℝ} (hu : u ≠ 0) (a : A) :
    P.pair.gain (u • a,w • a) =
      u^2/(2*(u^2+w^2))*P.trial.gain (((u^2+w^2)/u) • a) := by
  have hd : 0 < u^2+w^2 := by positivity
  rw [P.line_gain,Trial.gain,P.linear,P.quadratic]
  field_simp

theorem symmetric {u w : ℝ} (h : 0 < u^2+w^2) :
    P.S u w = u^2/(u^2+w^2)*P.I := by
  by_cases hu : u = 0
  · subst u
    simp only [zero_pow (by decide : 2 ≠ 0),zero_div,zero_mul]
    refine le_antisymm ?_ (P.pair.range (line A 0 w)).1
    apply Trial.sym_le
    rintro _ ⟨a,rfl⟩
    rw [P.line_gain]
    nlinarith [mul_nonneg (sq_nonneg w) (P.positive a)]
  have hp : 0 < u^2/(2*(u^2+w^2)) := by positivity
  rw [show u^2/(u^2+w^2)*P.I = u^2/(2*(u^2+w^2))*P.trial.total by unfold I; field_simp]
  apply le_antisymm
  · apply Trial.sym_le
    rintro _ ⟨a,rfl⟩
    rw [P.rescale hu]
    exact mul_le_mul_of_nonneg_left (P.trial.universal _) hp.le
  · rw [← le_div_iff₀' hp]
    apply Trial.sym_le
    intro a _
    rw [le_div_iff₀' hp]
    let b := (u/(u^2+w^2)) • a
    have he := P.pair.test (line A u w)
        (show (u • b,w • b) ∈ line A u w from ⟨b,rfl⟩)
    rw [P.rescale hu,show ((u^2+w^2)/u) • b = a by
      dsimp only [b]
      rw [smul_smul,show (u^2+w^2)/u*(u/(u^2+w^2)) = 1 by field_simp,one_smul]] at he
    exact he

theorem residual {u w : ℝ} (h : 0 < u^2+w^2) :
    P.O u w = w^2/(u^2+w^2)*P.I ∧ P.O u w = P.S (-w) u := by
  have hp := P.sum u w
  rw [P.symmetric h] at hp
  have he : u^2/(u^2+w^2)*P.I + w^2/(u^2+w^2)*P.I = P.I := by field_simp
  have ho : P.O u w = w^2/(u^2+w^2)*P.I := by linarith
  rw [P.symmetric (show 0 < (-w)^2+u^2 by rw [neg_sq,add_comm]; exact h),neg_sq,
    add_comm (w^2)]
  exact ⟨ho,ho⟩

end Experiment

end SymmetryOrder.Rate
