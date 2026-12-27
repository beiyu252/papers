import SymmetryOrder.Directional.ScaleFromTime
import SymmetryOrder.Directional.ScalarRecord

noncomputable section

open Real Set Filter Topology

namespace SymmetryOrder.Directional.Berger.Trace

open Hopf

/-!
# The scalar time channel through to the measured total

At a round event only the proper-time derivatives up to order
three of the calibrated record enter the formula on the left.
The right side uses the original directional experiment.
-/

open MeasureTheory

variable {Ω : Type*} [MeasurableSpace Ω] [StandardBorelSpace Ω] {J : Set ℝ}
    (M : Ensemble Ω J) (p q : Measure Ω) [IsProbabilityMeasure p] [IsProbabilityMeasure q]
    (s t : J) (sep : p ≠ q) (op : IsOpen J) (vac : M.Λ = 0) (clock : ∀ r, M.N r = 1)

include sep op vac clock

theorem timed {G : ℝ} (hg : 0 < G) (x : Ω) (r : (M.orbit x).a t = (M.orbit x).b t) :
    let S := record M p q s x
    let i := M.view.base p q s 0 0
    0 < i ∧
    (∀ u : J, ∀ H c, Axes.S (M.view.instrument p q u) H c +
      Axes.O (M.view.instrument p q u) H c = i) ∧
    infer S t = M.snap t x ∧
    total G (radius S t) S t = (M.totalRead p q s 0 0 G x t).toReal := by
  obtain ⟨f,e⟩ := on_window M p q s x sep op vac clock t
  have a := complete f e r G
  exact ⟨M.view.positive p q s 0 0 sep,M.view.equal p q s 0 0,a.1,
    a.2.trans (M.decodes p q s 0 0 G x sep hg t).2.symm⟩

def data (f : ℝ → ℝ) (u : ℝ) :=
  (f u,deriv f u,deriv (deriv f) u,third f u)

omit sep op vac clock in
theorem from_data {f g : ℝ → ℝ} {u : ℝ} (eq : data f u = data g u) :
    infer f u = infer g u := by
  simp only [data,Prod.mk.injEq] at eq
  simp only [infer,radius,recover,eq.1,eq.2.1,eq.2.2.1,eq.2.2.2]

theorem identifies (x y : Ω) (rx : (M.orbit x).a t = (M.orbit x).b t)
    (ry : (M.orbit y).a t = (M.orbit y).b t)
    (eq : data (record M p q s x) t = data (record M p q s y) t) : x = y := by
  have a := timed M p q s t sep op vac clock one_pos x rx
  have b := timed M p q s t sep op vac clock one_pos y ry
  exact M.inject t (a.2.2.1.symm.trans ((from_data eq).trans b.2.2.1))

end SymmetryOrder.Directional.Berger.Trace
