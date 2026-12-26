import SymmetryOrder.Gravity.RoundExamples
import SymmetryOrder.Gravity.PhysicalEnergy

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Radial

/-!
# Nonuniqueness even with all local standards and the flat zero point

Each extension below is a function only of the two observed curves.
We ask for agreement on *every* increasing regular cluster, including
empty space. No extrapolation rule for a closed sphere is postulated.
-/

abbrev Curve := ℝ → ℝ≥0∞
abbrev Rule := Curve → Curve → ℝ≥0∞

variable {G : ℝ}

theorem all_curves (C : Cluster G) (α : ℝ) : curveRule G α C.DS C.DO = C.energy := by
  rcases (zero_le C.energy).eq_or_lt with h|h
  · have ht : C.total = fun _ => 0 := by
      funext s
      by_contra hs
      obtain ⟨_,hx,hm⟩ := C.detectable hs
      exact (C.energy_pos hx hm).ne h
    have hV : Tendsto (Detector.scaled (fun s => C.DS s + C.DO s)) atTop (𝓝 0) := by
      change Tendsto (Detector.scaled C.total) atTop (𝓝 0)
      rw [ht]
      apply tendsto_const_nhds.congr
      intro s
      simp [Detector.scaled]
    simp [curveRule,hV.limUnder_eq,C.recover_order.limUnder_eq,radius]
  exact standard_curves C h α

def agrees (G : ℝ) (rule : Rule) : Prop :=
  ∀ D : Data G, ∀ M, D.assigned M →
    rule (D.angularRecord Spatial.symmetric) (D.angularRecord Spatial.ordered) = M

theorem curve_agrees (G α : ℝ) : agrees G (curveRule G α) := by
  intro D M h
  have he := (D.assigned_iff M).mp h
  rw [he,D.energy_eq,D.massEnergy_eq,D.spatial.energy_identity]
  have hs : D.angularRecord Spatial.symmetric = D.spatial.cluster.DS :=
    funext fun s => (D.channels s).1.trans (congrFun (D.spatial.symmetry_cluster D.J) s)
  have ho : D.angularRecord Spatial.ordered = D.spatial.cluster.DO :=
    funext fun s => (D.channels s).2.trans (congrFun (D.spatial.order_cluster D.J) s)
  rw [hs,ho,all_curves]

namespace Closed.World
variable (W : World)

def extendsTo (m : ℝ) :=
  ∃ rule : Rule, agrees W.G rule ∧
    ∀ (t : ℝ) (c d : ℝ → ℝ), rule (fun s => W.record t c d s Spatial.symmetric)
      (fun s => W.record t c d s Spatial.ordered) = ENNReal.ofReal m

theorem separated :
    ∃ m n : ℝ, 0 < m ∧ m < n ∧ W.extendsTo m ∧ W.extendsTo n := by
  have extend (α : ℝ) (hf : curveRule W.G α W.S W.O < ∞) :
      W.extendsTo (curveRule W.G α W.S W.O).toReal := by
    refine ⟨curveRule W.G α,curve_agrees _ _,fun t c d => ?_⟩
    have hs : (fun s => W.record t c d s Spatial.symmetric) = W.S :=
      funext fun s => (W.integrated t c d s).1
    have ho : (fun s => W.record t c d s Spatial.ordered) = W.O :=
      funext fun s => (W.integrated t c d s).2
    rw [hs,ho,ENNReal.ofReal_toReal hf.ne]
  obtain ⟨hp,h,hf⟩ := W.curve_separation (α := 1) (β := 2) one_pos (by norm_num)
  exact ⟨_,_,ENNReal.toReal_pos hp.ne' (h.trans hf).ne,
    (ENNReal.toReal_lt_toReal (h.trans hf).ne hf.ne).mpr h,extend _ (h.trans hf),extend _ hf⟩

theorem not_unique : ¬ ∃! m : ℝ, 0 < m ∧ W.extendsTo m := by
  rintro ⟨v,_,hu⟩
  obtain ⟨m,n,hp,h,hm,hn⟩ := W.separated
  exact h.ne ((hu m ⟨hp,hm⟩).trans (hu n ⟨hp.trans h,hn⟩).symm)

end Closed.World

end Radial

end SymmetryOrder

end
