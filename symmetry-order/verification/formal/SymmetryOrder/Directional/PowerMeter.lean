import SymmetryOrder.Directional.BalanceTest
import SymmetryOrder.Directional.Complete

noncomputable section

open Real Set MeasureTheory
open scoped Interval ENNReal

namespace SymmetryOrder.Directional.Berger.Matter.Laboratory

open Hopf Output
open Axes (Six)

/-!
# An exact constancy test for the complete instrument

The response is the infimum of the variation of the decoded
surface profile. The criterion uses the actual matter reading L.
-/

variable {Ω : Type*} [MeasurableSpace Ω] [StandardBorelSpace Ω] {J : Set ℝ}
    (M : Laboratory Ω J) (p q : Measure Ω) [IsProbabilityMeasure p] [IsProbabilityMeasure q]
    (s : J) (H c : Six ℝ) {G : ℝ} (x : Ω) (sep : p ≠ q) (hg : 0 < G)

include sep hg

theorem read_eq (t : J) :
    let v := M.path x
    let E := M.sample.totalRead p q s H c G x t
    E < ⊤ ∧ E.toReal = reading G v.a v.b v.U v.V t := by
  have e := (M.full p q s t H c x sep hg).2.1.2.2.2.2.1
  dsimp only
  rw [e]
  refine ⟨ENNReal.ofReal_lt_top,ENNReal.toReal_ofReal ?_⟩
  unfold energy peak
  positivity

theorem power_test :
    let v := M.path x
    let E := M.sample.totalRead p q s H c G x
    let i := M.sample.view.base p q s H c
    0 < i ∧
    (∀ t : J, ∀ K b,
      Axes.S (M.sample.view.instrument p q t) K b +
      Axes.O (M.sample.view.instrument p q t) K b = i) ∧
    ((∀ u t : J, E u = E t) ↔
      ∀ t ∈ J, power (v.y t) (v.U t) (v.V t) M.Λ (M.L x t) (v.light t) = 0) := by
  have h := (M.full p q s s H c x sep hg).2.1
  refine ⟨h.2.2.1,h.2.1,?_⟩
  have e := M.read_eq p q s H c x sep hg
  have k := Output.test hg (M.path x) M.interior M.region (M.sample.coupled x)
  constructor
  · intro same
    have z := k.mp fun u hu t ht =>
      (e ⟨u,hu⟩).2.symm.trans ((congrArg ENNReal.toReal
        (same ⟨u,hu⟩ ⟨t,ht⟩)).trans (e ⟨t,ht⟩).2)
    intro t ht
    rw [M.infer_dust x t ht]
    exact z t ht
  intro hzero u t
  have z := k.mpr (fun y hy => by
    have r := hzero y hy
    rw [M.infer_dust x y hy] at r
    exact r)
  exact (ENNReal.toReal_eq_toReal_iff' (e u).1.ne (e t).1.ne).mp
    ((e u).2.trans ((z u u.property t t.property).trans (e t).2.symm))

end SymmetryOrder.Directional.Berger.Matter.Laboratory
