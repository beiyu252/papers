import SymmetryOrder.Directional.ScalarJet
import SymmetryOrder.Directional.VacuumDrift

noncomputable section

open Real Set Filter Topology

namespace SymmetryOrder.Directional.Berger.Trace

open Hopf

/-!
# A single unbiased symmetry channel and one earlier reference

The observation window is open. The extension by zero outside it
is irrelevant to all the derivatives computed inside the window.
-/

open MeasureTheory Rate

variable {Ω : Type*} [MeasurableSpace Ω] [StandardBorelSpace Ω] {J : Set ℝ}
    (M : Ensemble Ω J) (p q : Measure Ω) [IsProbabilityMeasure p] [IsProbabilityMeasure q]
    (s : J) (x : Ω)

open Classical in
def record (r : ℝ) :=
  if hr : r ∈ J then
    let P := M.view.instrument p q ⟨r,hr⟩
    let K := Hopf.principal 1 ((M.orbit x).U r) ((M.orbit x).V r)
    squared (M.view.base p q s 0 0) (Axes.S P K 0)
  else 0

theorem evaluates (sep : p ≠ q) (t : ℝ) (ht : t ∈ J) :
    record M p q s x t = Q (M.orbit x) t := by
  let P := M.view.instrument p q ⟨t,ht⟩
  have hp := M.view.positive p q s 0 0 sep
  have e : P.I = M.view.base p q s 0 0 :=
    (Axes.formula P 0 0).2.2.symm.trans (M.view.equal p q s 0 0 ⟨t,ht⟩ 0 0)
  rw [record,dif_pos ht,← measured]
  dsimp only
  rw [(Axes.formula P _ _).1,e]
  exact (Axes.calibrated hp _).1

theorem on_window (sep : p ≠ q) (op : IsOpen J) (vac : M.Λ = 0)
    (clock : ∀ r, M.N r = 1) (t : J) :
    (∀ᶠ u in 𝓝 (t:ℝ), Solution (M.orbit x) u) ∧
    record M p q s x =ᶠ[𝓝 (t:ℝ)] Q (M.orbit x) := by
  constructor
  · filter_upwards [op.mem_nhds t.property] with u hu
    have e := M.vacuum x u hu
    rw [vac,clock] at e
    exact e
  filter_upwards [op.mem_nhds t.property] with u hu
  exact evaluates M p q s x sep u hu

end SymmetryOrder.Directional.Berger.Trace
