import Unified.PeriodSpace

/-!
Even two different base points in one connected lifted component
cannot represent different positive real tuples if the entropy germ
is constant. The labels on the two tuples are related by the lift.
-/
noncomputable section
namespace Unified.Monodromy

open Filter Topology LogPeriods BranchModel IntegralSpace Finset

variable {I : Type} [Fintype I] {P : I → Curve} {a z w c : ℂ} {b l m : I → ℂ}
    {L : I → ℂ → ℂ} {n : I → ℤ}

def RelationAt (P : I → Curve) (n : I → ℤ) (z : ℂ) (l : I → ℂ) : Prop :=
  ∃ F, Element P z l F ∧ ∀ᶠ u in 𝓝 z, moment n F u = 0

theorem Chain.relation (h : Chain P z l w m) (init : RelationAt P n z l) :
    RelationAt P n w m := by
  induction h with
  | refl => exact init
  | trans _ _ ih ih' => exact ih' (ih init)
  | @chart U z w op conn hz hw reg F hol =>
    obtain ⟨G,hg,eq⟩ := init
    have near := (on_chart op hz hol).same hg (reg z hz)
    have loc : ∀ᶠ t in 𝓝 z, moment n F t = 0 := by
      filter_upwards [near,eq] with t ht et
      simpa only [moment,ht] using et
    have an : AnalyticOnNhd ℂ (moment n F) U :=
      fun _ hu => moment_hol n (fun i => (hol i).hol _ hu)
    have far := an.eqOn_of_preconnected_of_eventuallyEq (analyticOnNhd_const (v := 0)) conn hz loc
    exact ⟨F,on_chart op hw hol,Filter.eventually_of_mem (op.mem_nhds hw) fun _ hu => far hu⟩

theorem endpoint_perp (o : Origin P a b) (h : Element P a b L)
    (he : ∀ᶠ t in 𝓝 a, entropy L t = c) (path : Chain P a b z l)
    {x : I → ℝ} (rx : ∀ i, vals l i = (x i : ℂ)) : x ∈ perp (space (periodsOf P a b)) := by
  rw [orthogonality]
  intro k hk
  obtain ⟨F,hf,eq⟩ := path.relation (n := k) ⟨L,h,period_relation o.reg h he hk⟩
  have r (i) : Complex.exp (F i z) = (x i : ℂ) := by
    change vals (logs F z) i = _
    rw [hf.source,rx]
  apply Complex.ofReal_injective
  simpa only [moment,r,Complex.ofReal_sum,Complex.ofReal_mul,Complex.ofReal_intCast,
    Complex.ofReal_zero,mul_comm] using eq.self_of_nhds

theorem positive_connected (o : Origin P a b) (h : Element P a b L)
    (he : ∀ᶠ t in 𝓝 a, entropy L t = c)
    (p : JoinedIn (totalSpace P) (a,b) (z,l)) (q : JoinedIn (totalSpace P) (a,b) (w,m))
    {x y : I → ℝ} (hx : ∀ i, 0 < x i) (hy : ∀ i, 0 < y i)
    (rx : ∀ i, vals l i = (x i : ℂ)) (ry : ∀ i, vals m i = (y i : ℂ)) : ∀ i, x i = y i := by
  have left := chain_of_joined o.good p
  have right := chain_of_joined o.good q
  apply separate hx hy (endpoint_perp o h he left rx) (endpoint_perp o h he right ry)
  intro k hk
  have eq := on_chain o (k := k) hk (left.symm.trans right) left
  apply Complex.ofReal_injective
  simpa only [monomialValue,rx,ry,Complex.ofReal_prod,Complex.ofReal_zpow] using eq

end Unified.Monodromy
