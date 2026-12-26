import SymmetryOrder.Rate.Sensitivity

noncomputable section

open Filter
open scoped Topology

namespace SymmetryOrder.Rate.Test

open Prediction

/-!
# Universal conservation on an algebra, exactly characterized

The necessity direction uses only arbitrarily weak perturbations.
Sufficiency uses approximation in the pooled state for the pair.
A unital star algebra map is enough, including commutative algebras.
-/

variable {A B : Type*} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]
    [Ring B] [StarRing B] [Algebra ℝ B] [StarModule ℝ B]
    (p q : State A) (j : B →⋆ₐ[ℝ] A)

def pool (p q : State A) : State A where
  ev := {
    toFun x := (p.ev x+q.ev x)/2
    map_zero' := by simp
    map_add' := by intro x y; rw [map_add,map_add]; ring
  }
  unit := by simp [p.unit,q.unit]
  positive a := div_nonneg (add_nonneg (p.positive a) (q.positive a)) (by norm_num)

theorem pair : complete (pool p q) j ↔ (realization p q j).dense := by
  rw [translate]
  have e (a : selfAdjoint A) : (observe (pool p q) (pool p q)).trial.cost a =
      (observe p q).trial.cost a := by
    simp only [observe,State.trial,pool,AddMonoidHom.coe_mk,ZeroHom.coe_mk]
    ring
  simp only [Slice.dense,e]
  rfl

def law (j : B →⋆ₐ[ℝ] A) : Prop :=
  ∀ p q : State A, ∀ x y : ℝ,
    let P := observe p q
    let Q := observe (restrictState p j) (restrictState q j)
    P.even x + P.odd x = Q.even y + Q.odd y

theorem vanishing (a : law j) {H : selfAdjoint A} (h : meanZero p H) :
    Tendsto (loss p h j) (𝓝[≠] 0) (𝓝 0) := by
  have bound (t : ℝ) (ht : t ≠ 0) : 0 ≤ loss p h j t ∧ loss p h j t ≤ t^2*extra p H H := by
    constructor
    · apply lower p h j ht
      intro b
      exact add_nonneg (cost p _) (mul_nonneg (sq_nonneg _) (positive p H _))
    have eq : (weak p h t).I = (probe p h j t).I := by
      have e := a (state p h t) (state p h (-t)) 0 0
      dsimp only at e
      rw [Experiment.panel,Experiment.panel] at e
      exact e
    rw [loss,← eq,sub_le_comm,le_div_iff₀ (by positivity : 0 < 2*t^2),Experiment.I]
    have hp := pos p H t
    have b := mul_le_mul_of_nonneg_left ((weak p h t).trial.universal ((2*t) • H)) hp.le
    rw [scaled p h,sub_self,show noise p 0 = 0 by simp [noise]] at b
    linarith
  have he : Tendsto (fun t : ℝ => t^2*extra p H H) (𝓝[≠] 0) (𝓝 0) := by
    simpa using ((by fun_prop : Continuous (fun t : ℝ => t^2*extra p H H)).continuousWithinAt
      (x := (0:ℝ)) (s := {0}ᶜ)).tendsto
  apply tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds he
  · filter_upwards [self_mem_nhdsWithin] with t ht using (bound t ht).1
  · filter_upwards [self_mem_nhdsWithin] with t ht using (bound t ht).2

theorem iff_all : law j ↔ ∀ p : State A, complete p j := by
  constructor
  · intro a p
    exact (criterion p j).mpr fun _ h => vanishing p j a h
  intro a p q x y
  have h := (pair p q j).mp (a _)
  dsimp only
  rw [Experiment.panel,Experiment.panel,Experiment.I,Experiment.I,
    (realization p q j).full (quadratic p q) h]

theorem iff_weak : law j ↔ ∀ p : State A, ∀ H : selfAdjoint A, ∀ h : meanZero p H,
    Tendsto (loss p h j) (𝓝[≠] 0) (𝓝 0) := by
  rw [iff_all]
  exact forall_congr' fun p => criterion p j

end SymmetryOrder.Rate.Test
