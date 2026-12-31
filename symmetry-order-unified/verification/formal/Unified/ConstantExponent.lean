import Unified.ClosedProducts
import Unified.PathMonodromy

/-!
Converse to the zero-order argument. A constant monomial germ has
a constant logarithmic height germ. Analytic continuation preserves
that *height*, so every labelled return has zero pairing with its
exponent. This direction uses no entropy hypothesis.
-/
noncomputable section
namespace Unified.Monodromy

open Filter Topology LogPeriods BranchModel Metric

variable {I : Type} [Fintype I] {P : I → Curve} {a z w : ℂ} {b l m : I → ℂ}
    {k : I → ℤ} {L : I → ℂ → ℂ}

def ConstantProduct (k : I → ℤ) (L : I → ℂ → ℂ) (a : ℂ) : Prop :=
  ∀ᶠ z in 𝓝 a, monomialValue k (vals (logs L z)) = monomialValue k (vals (logs L a))

theorem constant_height (h : Element P a b L) (e : ConstantProduct k L a) :
    ∀ᶠ z in 𝓝 a, height k L z = height k L a := by
  have t := height_hol k h.hol
  obtain ⟨r,hr,u⟩ := Metric.eventually_nhds_iff.mp (e.and t.eventually_analyticAt)
  let d (z : ℂ) := height k L z - height k L a
  have exp (z) (hz : z ∈ ball a r) : Complex.exp (d z) = 1 := by
    have eq := (u hz).1
    rw [exponential,exponential] at eq
    rw [show d z = height k L z - height k L a from rfl,Complex.exp_sub,eq,
      div_self (Complex.exp_ne_zero _)]
  have ct (z) (hz : z ∈ ball a r) : ContinuousAt d z :=
    (u hz).2.continuousAt.sub continuousAt_const
  filter_upwards [ball_mem_nhds a hr] with z hz
  have hd := exp_constant (convex_ball a r).isPreconnected ct exp hz (mem_ball_self hr)
  exact sub_eq_zero.mp (hd.trans (sub_self _))

def FixedHeight (P : I → Curve) (k : I → ℤ) (c z : ℂ) (l : I → ℂ) : Prop :=
  ∃ L, Element P z l L ∧ ∀ᶠ t in 𝓝 z, height k L t = c

theorem Chain.fixed {c : ℂ} (h : Chain P z l w m) (init : FixedHeight P k c z l) :
    FixedHeight P k c w m := by
  induction h with
  | refl => exact init
  | trans _ _ ih ih' => exact ih' (ih init)
  | @chart U z w op conn hz hw reg F hol =>
    obtain ⟨G,hg,eq⟩ := init
    have near := (on_chart op hz hol).same hg (reg z hz)
    have loc : ∀ᶠ t in 𝓝 z, height k F t = c := by
      filter_upwards [near,eq] with t ht et
      simpa only [height,ht] using et
    have an : AnalyticOnNhd ℂ (height k F) U :=
      fun _ hu => height_hol k (fun i => (hol i).hol _ hu)
    have far := an.eqOn_of_preconnected_of_eventuallyEq (analyticOnNhd_const (v := c)) conn hz loc
    exact ⟨F,on_chart op hw hol,Filter.eventually_of_mem (op.mem_nhds hw) fun _ hu => far hu⟩

theorem annihilates_of_constant (h : Element P a b L) (e : ConstantProduct k L a) :
    Annihilates P a b k := by
  intro n hn
  obtain ⟨M,hm,em⟩ := Chain.fixed hn (show FixedHeight P k (height k L a) a b from
    ⟨L,h,constant_height h e⟩)
  have same : ∑ i, (k i : ℂ) * translate n b i = ∑ i, (k i : ℂ) * b i := by
    rw [← hm.source]
    exact em.self_of_nhds.trans (show height k L a = ∑ i, (k i : ℂ) * b i by rw [← h.source]; rfl)
  have dot : ∑ i, (k i : ℂ) * n i = 0 := by
    apply mul_right_cancel₀ period_ne
    rw [zero_mul]
    simp only [translate,mul_add,Finset.sum_add_distrib,← mul_assoc,← Finset.sum_mul] at same
    exact add_eq_left.mp same
  exact_mod_cast dot

theorem constant_iff (o : Origin P a b) (h : Element P a b L) (k : I → ℤ) :
    ConstantProduct k L a ↔ Annihilates P a b k := by
  refine ⟨annihilates_of_constant h,fun hk => ?_⟩
  unfold ConstantProduct
  rw [h.source]
  exact local_product o h hk

end Unified.Monodromy
