import Unified.ConstantExponent
import Unified.PeriodPairing

/-!
W is the real span of the integer increments of actual labelled returns.
The integer vectors in W-perp are precisely the exponents of the constant
monomial germs. All return identities and all constant products hold on a
common neighborhood, even when the two sets of integer vectors are infinite.
-/
noncomputable section
namespace Unified.Monodromy

open Filter Topology LogPeriods BranchModel IntegralSpace Metric Finset

variable {I : Type} [Fintype I] {P : I → Curve} {a c : ℂ} {b : I → ℂ}
    {L : I → ℂ → ℂ}

def periodsOf (P : I → Curve) (a : ℂ) (b : I → ℂ) :=
  {n | Returns P a b n}

def exponentsOf (L : I → ℂ → ℂ) (a : ℂ) := {k | ConstantProduct k L a}

theorem exponents_exact (o : Origin P a b) (h : Element P a b L) :
    exponentsOf L a = orthogonal (periodsOf P a b) :=
  Set.ext fun k => constant_iff o h k

theorem spaces_exact (o : Origin P a b) (h : Element P a b L) :
    perp (space (periodsOf P a b)) = space (exponentsOf L a) := by
  rw [exponents_exact o h,integral_span]

theorem simultaneous_relations (o : Origin P a b) (h : Element P a b L)
    (he : ∀ᶠ z in 𝓝 a, entropy L z = c) :
    ∀ᶠ z in 𝓝 a, ∀ n ∈ periodsOf P a b, moment n L z = 0 := by
  have an := Filter.eventually_all.mpr fun i => (h.hol i).eventually_analyticAt
  obtain ⟨r,hr,e⟩ := Metric.eventually_nhds_iff.mp an
  filter_upwards [ball_mem_nhds a hr] with z hz n hn
  have am : AnalyticOnNhd ℂ (moment n L) (ball a r) := fun _ hu => moment_hol n (e hu)
  exact am.eqOn_of_preconnected_of_eventuallyEq (analyticOnNhd_const (v := 0))
    (convex_ball a r).isPreconnected (mem_ball_self hr) (period_relation o.reg h he hn) hz

theorem simultaneous_products (o : Origin P a b) (h : Element P a b L) :
    ∀ᶠ z in 𝓝 a, ∀ k ∈ orthogonal (periodsOf P a b),
      monomialValue k (vals (logs L z)) = monomialValue k (vals b) := by
  obtain ⟨U,ha,d⟩ := o.good.disk o.reg
  obtain ⟨M,e,m,t⟩ := d.step ha o.root
  have g : Element P a b M := e ▸ on_chart d.op ha m
  filter_upwards [h.same g o.reg,d.op.mem_nhds ha] with z eq hz k hk
  rw [show logs L z = logs M z from funext eq]
  exact (on_chain o hk (t z hz) (.refl _ _)).symm

theorem real_perp {S : Set (I → ℤ)} {x : I → ℝ} {z : ℂ}
    (h : ∀ n ∈ S, moment n L z = 0) (r : ∀ i, Complex.exp (L i z) = (x i : ℂ)) :
    x ∈ perp (space S) := by
  rw [orthogonality]
  intro n hn
  apply Complex.ofReal_injective
  simpa only [moment,r,Complex.ofReal_sum,Complex.ofReal_mul,Complex.ofReal_intCast,
    Complex.ofReal_zero,mul_comm] using h n hn

theorem positive_points (o : Origin P a b) (h : Element P a b L)
    (he : ∀ᶠ z in 𝓝 a, entropy L z = c) {y : I → ℝ} (hy : ∀ i, 0 < y i)
    (ry : ∀ i, Complex.exp (L i a) = (y i : ℂ)) :
    ∀ᶠ z in 𝓝 a, ∀ x : I → ℝ, (∀ i, 0 < x i) →
      (∀ i, Complex.exp (L i z) = (x i : ℂ)) → ∀ i, x i = y i := by
  have rel := simultaneous_relations o h he
  have prod := simultaneous_products o h
  filter_upwards [rel,prod] with z hz eq x hx rx
  apply separate hx hy (real_perp hz rx) (real_perp rel.self_of_nhds ry)
  intro k hk
  have pk := (eq k hk).trans (prod.self_of_nhds k hk).symm
  apply Complex.ofReal_injective
  simpa only [monomialValue,vals,logs,rx,ry,Complex.ofReal_prod,Complex.ofReal_zpow] using pk

end Unified.Monodromy
