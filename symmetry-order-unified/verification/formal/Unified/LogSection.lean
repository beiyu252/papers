import Unified.RootNeighborhood
import Mathlib.Analysis.Normed.Module.Convex
import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.Topology.Connected.Clopen

/-!
Holomorphic log-root sections over a parameter map. At a regular
point every logarithm of every root extends over one common neighborhood.
Two continuations with the same value agree on a connected overlap.
-/
noncomputable section
namespace Unified.Monodromy

open Filter Topology Set Metric BranchModel

structure LogSection (p : Curve) (Z : ℂ → ℂ) (U : Set ℂ) (L : ℂ → ℂ) : Prop where
  hol : AnalyticOnNhd ℂ L U
  root : ∀ s ∈ U, atPoint p (Z s) (Complex.exp (L s)) = 0

def LocalLift (p : Curve) (Z : ℂ → ℂ) (U : Set ℂ) : Prop :=
  ∀ s ∈ U, ∀ b : ℂ, atPoint p (Z s) (Complex.exp b) = 0 →
    ∃ L, LogSection p Z U L ∧ L s = b

variable {p : Curve} {Z L M : ℂ → ℂ} {U V W : Set ℂ} {a : ℂ}

theorem uniform (ho : IsOpen U) (ha : a ∈ U) (an : AnalyticOnNhd ℂ Z U)
    (hr : ∀ s ∈ U, Regular p (Z s)) :
    ∃ W, IsOpen W ∧ Convex ℝ W ∧ a ∈ W ∧ W ⊆ U ∧ LocalLift p Z W := by
  obtain ⟨Y,hy,ext⟩ := neighborhood (hr a ha)
  obtain ⟨r,hp,hs⟩ := Metric.mem_nhds_iff.mp
    (inter_mem (ho.mem_nhds ha) ((an a ha).continuousAt.preimage_mem_nhds hy))
  have sub : ball a r ⊆ U := fun _ h => (hs h).1
  refine ⟨_,isOpen_ball,convex_ball a r,mem_ball_self hp,sub,?_⟩
  intro s h b hb
  obtain ⟨g,hg,e,rt⟩ := ext (Z s) (hs h).2 (hr s (sub h)) b hb
  exact ⟨g ∘ Z,⟨fun t ht => (hg _ (hs ht).2).comp (an t (sub ht)),
    fun t ht => rt _ (hs ht).2⟩,e⟩

theorem LogSection.common (l : LogSection p Z U L) (m : LogSection p Z U M)
    (ho : IsOpen U) (hc : IsPreconnected U) (ha : a ∈ U)
    (hr : Regular p (Z a)) (cz : ContinuousAt Z a) (eq : L a = M a) : EqOn L M U := by
  apply l.hol.eqOn_of_preconnected_of_eventuallyEq m.hol hc ha
  exact unique_log hr cz (l.hol a ha).continuousAt (m.hol a ha).continuousAt eq
    (Filter.eventually_of_mem (ho.mem_nhds ha) l.root)
    (Filter.eventually_of_mem (ho.mem_nhds ha) m.root)

theorem LogSection.shrink (l : LogSection p Z U L) (sub : V ⊆ U) :
    LogSection p Z V L := ⟨l.hol.mono sub,fun _ h => l.root _ (sub h)⟩

theorem LogSection.paste (l : LogSection p Z V L) (m : LogSection p Z W M)
    (vo : IsOpen V) (wo : IsOpen W) (eq : EqOn L M (V ∩ W)) :
    ∃ N, LogSection p Z (V ∪ W) N ∧ EqOn N L V := by
  classical
  let N := V.piecewise L M
  have vl : EqOn N L V := piecewise_eqOn _ _ _
  have wm : EqOn N M W := by
    intro t ht
    by_cases hv : t ∈ V
    · exact (vl hv).trans (eq ⟨hv,ht⟩)
    exact piecewise_eq_of_notMem _ _ _ hv
  refine ⟨N,⟨?_,?_⟩,vl⟩
  · rintro t (h|h)
    · exact (l.hol t h).congr (vl.eventuallyEq_of_mem (vo.mem_nhds h)).symm
    · exact (m.hol t h).congr (wm.eventuallyEq_of_mem (wo.mem_nhds h)).symm
  · rintro t (h|h)
    · rw [vl h]; exact l.root t h
    · rw [wm h]; exact m.root t h

end Unified.Monodromy
