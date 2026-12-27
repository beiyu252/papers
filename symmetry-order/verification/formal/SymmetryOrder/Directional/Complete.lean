import SymmetryOrder.Directional.Laboratory

noncomputable section

open Real Set
open scoped Interval

namespace SymmetryOrder.Directional.Berger.Matter

namespace Laboratory

open MeasureTheory Hopf
open scoped ENNReal
open Axes (Six)

/-!
# Physical reduction, separation, calibrated total and transport

No conservation assertion, timelike symmetry or time-independent
field appears in Laboratory. Parameters p and q fix the reference
experiment. The scan is performed on the history x.
-/

variable {Ω : Type*} [MeasurableSpace Ω] [StandardBorelSpace Ω] {J : Set ℝ}
    (M : Laboratory Ω J) (p q : Measure Ω) [IsProbabilityMeasure p] [IsProbabilityMeasure q]
    (s t : J) (H c : Six ℝ) {G : ℝ} (x : Ω) (sep : p ≠ q) (hg : 0 < G)

include sep hg

theorem full :
    let v := M.path x
    let E := M.sample.totalRead p q s H c G x
    (∀ z : J, M.L x z = v.dust M.Λ z ∧
       HasDerivAt (M.L x) (M.N z*(-(2*v.U z+v.V z)*M.L x z)) z) ∧
    M.sample.Outcome p q s t H c G x ∧
    (∀ a b, (∀ r ∈ J, v.a r = a ∧ v.b r = b) →
       E t = E s ∧ E t = ENNReal.ofReal (peak a b^3/G*(twist a b)^2) ∧ 0 < E t ∧ E t < ⊤) := by
  have hs (u : J) := M.sample.chain p q s u H c G x sep hg
  refine ⟨fun z => ⟨M.infer_dust x z z.property,M.balance x z⟩,hs t,?_⟩
  intro a b fixed
  have e (z : J) : M.sample.totalRead p q s H c G x z =
      ENNReal.ofReal (peak a b^3/G*(twist a b)^2) := by
    obtain ⟨hu,hv⟩ := M.rest fixed z
    obtain ⟨ha,hb⟩ := fixed z z.property
    refine (hs z).2.2.2.2.1.trans (congrArg ENNReal.ofReal ?_)
    change energy G ((M.path x).a z) ((M.path x).b z)
      ((M.path x).U z) ((M.path x).V z) = _
    rw [ha,hb,hu,hv,energy,psi,zero_mul,add_zero,abs_of_nonneg (sq_nonneg _)]
  obtain ⟨ha,hb⟩ := fixed t t.property
  have ha' := (M.field x t t.property).ah.trans_eq ha
  have hb' := (M.field x t t.property).bh.trans_eq hb
  have hp : 0 < peak a b^3/G*(twist a b)^2 := by unfold peak twist; positivity
  exact ⟨(e t).trans (e s).symm,e t,(ENNReal.ofReal_pos.mpr hp).trans_eq (e t).symm,
    (e t).trans_lt ENNReal.ofReal_lt_top⟩

end Laboratory

end SymmetryOrder.Directional.Berger.Matter
