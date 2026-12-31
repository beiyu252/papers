import Unified.GermValues
import Mathlib.Analysis.Calculus.FDeriv.Analytic
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.RingTheory.Derivation.Basic

/-!
Differentiation on analytic fractions. Representatives are differentiated
only where their denominators do not vanish. Uniqueness follows from equality
on an open interval, not from pointwise equality on a sequence.
-/
noncomputable section
namespace Unified.Germs

open Filter Topology Set

variable {a : ℝ} {x y u v : G a} {f g : ℝ → ℂ}

def Rate (x u : G a) : Prop :=
  ∃ f g : ℝ → ℂ, Rep x f ∧ Rep u g ∧ ∀ᶠ t in 𝓝[>] a, HasDerivAt f (g t) t

theorem local_eq (he : f =ᶠ[𝓝[>] a] g) : ∀ᶠ t in 𝓝[>] a, f =ᶠ[𝓝 t] g := by
  obtain ⟨b,hb,h⟩ := (nhdsGT_basis a).eventually_iff.mp he
  filter_upwards [Ioo_mem_nhdsGT hb] with t ht
  filter_upwards [isOpen_Ioo.mem_nhds ht] with z hz
  exact h hz

theorem rate_unique (hu : Rate x u) (hv : Rate x v) : u = v := by
  obtain ⟨p,q,hp,hq,d⟩ := hu
  obtain ⟨r,s,hr,hs,e⟩ := hv
  apply (rep_iff hq hs).mpr
  filter_upwards [d,e,local_eq ((rep_iff hp hr).mp rfl)] with t h k eq
  exact h.unique (k.congr_of_eventuallyEq eq)

theorem rate_exists (x : G a) : ∃ u, Rate x u := by
  obtain ⟨p,q,hp,hq,nq,e⟩ := (show Fraction a x.val from x.2)
  let r := deriv p * q - p * deriv q
  have hr : AnalyticAt ℝ r a := (hp.deriv.mul hq).sub (hp.mul hq.deriv)
  have hq2 : AnalyticAt ℝ (q^2) a := hq.pow 2
  refine ⟨⟨↑(r / q^2),show Fraction a _ from
    ⟨r,q^2,hr,hq2,nq.mono (fun _ h => pow_ne_zero 2 h),rfl⟩⟩,
      p/q,r/q^2,e,rfl,?_⟩
  filter_upwards [nq, hp.eventually_analyticAt.filter_mono nhdsWithin_le_nhds,
    hq.eventually_analyticAt.filter_mono nhdsWithin_le_nhds] with t hn ht hs
  exact ht.differentiableAt.hasDerivAt.div hs.differentiableAt.hasDerivAt hn

theorem rate_const (a : ℝ) (c : ℂ) : Rate (algebraMap ℂ (G a) c) 0 :=
  ⟨_,_,const_rep a c,zero_rep a,Eventually.of_forall fun t => hasDerivAt_const t c⟩

theorem rate_add (hu : Rate x u) (hv : Rate y v) : Rate (x+y) (u+v) := by
  obtain ⟨p,q,hp,hq,d⟩ := hu
  obtain ⟨r,s,hr,hs,e⟩ := hv
  exact ⟨_,_,add_rep hp hr,add_rep hq hs,(d.and e).mono fun _ h => h.1.add h.2⟩

theorem rate_mul (hu : Rate x u) (hv : Rate y v) : Rate (x*y) (x*v+y*u) := by
  obtain ⟨p,q,hp,hq,d⟩ := hu
  obtain ⟨r,s,hr,hs,e⟩ := hv
  rw [mul_comm x v, mul_comm y u, add_comm, mul_comm v x]
  exact ⟨_,_,mul_rep hp hr,add_rep (mul_rep hq hr) (mul_rep hp hs),
    (d.and e).mono fun _ h => h.1.mul h.2⟩

def time (a : ℝ) : Derivation ℤ (G a) (G a) :=
  let d : G a →+ G a :=
    { toFun := fun x => (rate_exists x).choose
      map_zero' := rate_unique (rate_exists _).choose_spec
        (by simpa only [map_zero] using rate_const a 0)
      map_add' := fun x y => rate_unique (rate_exists _).choose_spec
        (rate_add (rate_exists x).choose_spec (rate_exists y).choose_spec) }
  Derivation.mk' d.toIntLinearMap (fun x y => rate_unique (rate_exists _).choose_spec
    (rate_mul (rate_exists x).choose_spec (rate_exists y).choose_spec))

theorem time_rate (x : G a) : Rate x (time a x) := (rate_exists x).choose_spec

theorem time_eq (hx : Rep x f) (hy : Rep y g)
    (hd : ∀ᶠ t in 𝓝[>] a, HasDerivAt f (g t) t) : time a x = y :=
  rate_unique (time_rate _) ⟨f,g,hx,hy,hd⟩

theorem deriv_rep (h : AnalyticAt ℝ f a) : Rep (time a (analytic h)) (deriv f) := by
  rw [time_eq (analytic_rep h) (analytic_rep h.deriv)
    ((h.eventually_analyticAt.filter_mono nhdsWithin_le_nhds).mono fun _ ha =>
      ha.differentiableAt.hasDerivAt)]
  exact analytic_rep _

end Unified.Germs
