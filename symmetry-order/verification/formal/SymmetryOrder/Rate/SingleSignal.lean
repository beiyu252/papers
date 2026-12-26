import SymmetryOrder.Rate.VisitTable
import SymmetryOrder.Rate.Solution
import SymmetryOrder.Rate.Euler

noncomputable section

open Real Set MeasureTheory Filter Topology
open scoped ENNReal

namespace SymmetryOrder.Rate.Shape.Sharp

/-!
# One marked rod cannot determine both instantaneous rates

An estimator may use the complete intrinsic profiles and an arbitrary
constant history tag. Its single additional input is the signed rate
of a fixed rod, which contains at least as much information as the
normalized symmetric gain of that rod.
-/

namespace Rod

variable (w : Rod) {Y L : Type*} [MeasurableSpace L] (S : Family Y L)
    {Z : Type*} (tag : ℝ → Z) (F : Z → (ℝ → ℝ) → (ℝ → ℝ) → ℝ → ℝ)

def guess (x r t : ℝ) := F (tag t) (X w t) (R w t) (probe w t x r)
def worst (G : ℝ) (g : ℝ → ℝ) :=
  let e := fun t => |value S w G t-g t|
  max (max (e 0) (e (2*π))) (max (e π) (e (3*π)))

variable (d : S.Axes) (c : ∀ u, S.smooth u) {G x r : ℝ}
    (hg : 0 < G) (hl : coefficient x r = w.L) (hc : ∀ t u, tag t = tag u)

include hl hc in
theorem paired :
    w.guess tag F x r 0 = w.guess tag F x r (2*π) ∧
    w.guess tag F x r π = w.guess tag F x r (3*π) := by
  obtain ⟨a,b,p,q⟩ := w.visits
  obtain ⟨i,j,k,l⟩ := w.repeats hl
  unfold guess
  rw [hc 0 (2*π),hc π (3*π),i,j,k,l,w.room a,w.room b,w.room p,w.room q,
    w.radius a,w.radius b,w.radius p,w.radius q]
  exact ⟨rfl,rfl⟩

include d c hg hl hc in
theorem one_probe :
    w.threshold G ≤ w.worst S G (w.guess tag F x r) := by
  obtain ⟨a,b,p,q⟩ := w.table S d c hg
  obtain ⟨h,k⟩ := w.paired tag F hl hc
  dsimp only [worst]
  rw [a,b,p,q,← h,← k]
  exact w.floor hg _ _

include d c hg hl in
theorem attains (h : w.L = 3/40) :
    ∃ H : ℝ → ℝ, w.worst S G (fun t => H (probe w t x r)) = w.threshold G := by
  have ne : w.minus ≠ w.plus := by
    unfold minus plus
    rw [h]
    linarith [w.positive]
  refine ⟨fun z => if z = w.plus then (w.high+w.right)/(2*G)
    else (w.low+w.left)/(2*G),?_⟩
  obtain ⟨a,b,p,q⟩ := w.table S d c hg
  obtain ⟨i,j,k,l⟩ := w.repeats hl
  dsimp only [worst]
  rw [a,b,p,q,i,j,k,l,if_pos rfl,if_neg ne]
  exact w.sharp hg h

open Radial.Frame.Axis

theorem fields :
    (∀ t x θ, 0 < sin x → sin θ ≠ 0 → ein w t x θ = source w t x) ∧
    (∀ t x θ, 0 < sin x → euler w t x θ = 0) ∧
    (∀ t x, Warp.strict (density w t x) (j w t x) (firstP w t x) (secondP w t x)) := by
  have hw : Shape.small w := trivial
  exact ⟨fun t x θ a b => (solution hw t x θ a b).1,
    fun t x θ a => material_equation hw a t θ,fun t x => (regular_source hw t x).1⟩

include d c hg hl hc in
theorem obstruction :
    (∀ t x θ, 0 < sin x → sin θ ≠ 0 → ein w t x θ = source w t x) ∧
    (∀ t x θ, 0 < sin x → euler w t x θ = 0) ∧
    (∀ t x, Warp.strict (density w t x) (j w t x) (firstP w t x) (secondP w t x)) ∧
    0 < w.threshold G ∧ w.threshold G ≤ w.worst S G (w.guess tag F x r) := by
  obtain ⟨f,g,h⟩ := w.fields
  have e := w.positive
  exact ⟨f,g,h,by unfold threshold; positivity,w.one_probe S tag F d c hg hl hc⟩

end Rod

end SymmetryOrder.Rate.Shape.Sharp
