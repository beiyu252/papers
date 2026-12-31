import Unified.SphereExtension
import Unified.EntropyPeriod

/-!
Consequences of the sphere extension. All polynomial coefficients
are fixed. A continuous product along any connected chart takes values
in the roots of one monic polynomial, hence it is constant there.
-/
noncomputable section
namespace Unified.Monodromy

open Filter Topology Set BranchModel LogPeriods

variable {I : Type} [Fintype I] {P : I → Curve} {a z w : ℂ}
    {b l m : I → ℂ} {k : I → ℤ}

theorem branchPoly_constant (o : Origin P a b) (hk : Annihilates P a b k)
    (hz : Reg P z) (hw : Reg P w) : branchPoly P a b k z = branchPoly P a b k w :=
  Polynomial.funext (fun v => value_constant o hk v hz hw)

theorem finite_choices (o : Origin P a b) (hk : Annihilates P a b k) :
    {v : ℂ | ∃ z l, Reg P z ∧ Chain P a b z l ∧ v = monomialValue k (vals l)}.Finite := by
  refine (Polynomial.finite_setOf_isRoot
    (show branchPoly P a b k a ≠ 0 from (monic_branches k).ne_zero)).subset ?_
  rintro _ ⟨z,l,hz,h,rfl⟩
  change (branchPoly P a b k a).IsRoot _
  rw [branchPoly_constant o hk o.reg hz]
  exact vanishes o hz h k

theorem finite_constant {U : Set ℂ} {F : ℂ → ℂ} (hc : IsPreconnected U)
    (cf : ∀ x ∈ U, ContinuousAt F x) {V : Set ℂ} (fi : V.Finite)
    (val : ∀ x ∈ U, F x ∈ V) (hz : z ∈ U) (hw : w ∈ U) : F z = F w := by
  refine hc.induction₂ (fun x y => F x = F y) ?_
    (fun _ _ _ _ _ _ e h => e.trans h) (fun _ _ _ _ e => e.symm) hz hw
  intro x hx
  have sep : ∀ᶠ y in 𝓝 x, ∀ u ∈ V \ {F x}, F y ≠ u :=
    (eventually_all_finite fi.diff).mpr fun _ h =>
      (cf x hx).eventually_ne (Ne.symm h.2)
  filter_upwards [sep.filter_mono nhdsWithin_le_nhds,self_mem_nhdsWithin] with y h hy
  exact by_contra fun ne => h (F y) ⟨val y hy,Ne.symm ne⟩ rfl

theorem on_chain (o : Origin P a b) (hk : Annihilates P a b k)
    (h : Chain P z l w m) (start : Chain P a b z l) :
    monomialValue k (vals l) = monomialValue k (vals m) := by
  induction h with
  | refl => rfl
  | trans h e ih ie => exact (ih start).trans (ie (start.trans h))
  | @chart U z w ho hc hz hw hr L hl =>
    have an (x) (hx : x ∈ U) : AnalyticAt ℂ (Complex.exp ∘ height k L) x :=
      (height_hol k (fun i => (hl i).hol x hx)).cexp
    rw [exponential,exponential]
    exact finite_constant hc (F := Complex.exp ∘ height k L)
      (fun x h => (an x h).continuousAt) (finite_choices o hk)
      (fun x h => ⟨x,_,hr x h,start.trans (.chart ho hc hz h hr L hl),(exponential _ _ _).symm⟩)
      hz hw

theorem local_product {L : I → ℂ → ℂ} (o : Origin P a b)
    (h : Element P a b L) (hk : Annihilates P a b k) :
    ∀ᶠ z in 𝓝 a, monomialValue k (vals (logs L z)) = monomialValue k (vals b) := by
  obtain ⟨U,ha,d⟩ := o.good.disk o.reg
  obtain ⟨M,e,m,t⟩ := d.step ha o.root
  have g : Element P a b M := e ▸ on_chart d.op ha m
  filter_upwards [h.same g o.reg,d.op.mem_nhds ha] with z eq hz
  rw [show logs L z = logs M z from funext eq]
  exact (on_chain o hk (t z hz) (.refl _ _)).symm

end Unified.Monodromy
