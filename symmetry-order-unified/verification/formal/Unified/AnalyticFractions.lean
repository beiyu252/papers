import Mathlib.Order.Filter.Germ.Basic
import Mathlib.Analysis.Analytic.IsolatedZeros
import Mathlib.Analysis.Complex.Basic
import Mathlib.Tactic.FieldSimp

/-!
The field of fractions of complex-valued real-analytic germs at a.
Equality is tested on a small open right interval. The identity theorem
ensures that no information about analytic representatives is lost.
-/
noncomputable section
namespace Unified.Germs

open Filter Topology

abbrev Raw (a : ℝ) := Germ (𝓝[>] a) ℂ

def Fraction (a : ℝ) (g : Raw a) : Prop :=
  ∃ p q : ℝ → ℂ, AnalyticAt ℝ p a ∧ AnalyticAt ℝ q a ∧
    (∀ᶠ t in 𝓝[>] a, q t ≠ 0) ∧ g = (↑(p/q) : Raw a)

variable {a : ℝ} {x y : Raw a} {f : ℝ → ℂ}

theorem regular (h : AnalyticAt ℝ f a) : Fraction a (↑f : Raw a) :=
  ⟨f,fun _ => 1,h,analyticAt_const,Eventually.of_forall fun _ => one_ne_zero,
    Germ.coe_eq.mpr (Eventually.of_forall fun _ => (div_one _).symm)⟩

theorem plus (hx : Fraction a x) (hy : Fraction a y) : Fraction a (x+y) := by
  obtain ⟨p,q,hp,hq,nq,rfl⟩ := hx
  obtain ⟨r,s,hr,hs,ns,rfl⟩ := hy
  refine ⟨p*s+r*q,q*s,(hp.mul hs).add (hr.mul hq),hq.mul hs,
    (nq.and ns).mono (fun _ h => mul_ne_zero h.1 h.2),?_⟩
  rw [← Germ.coe_add,Germ.coe_eq]
  filter_upwards [nq,ns] with t ht hu
  simp only [Pi.add_apply,Pi.div_apply,Pi.mul_apply]
  field_simp

theorem times (hx : Fraction a x) (hy : Fraction a y) : Fraction a (x*y) := by
  obtain ⟨p,q,hp,hq,nq,rfl⟩ := hx
  obtain ⟨r,s,hr,hs,ns,rfl⟩ := hy
  refine ⟨p*r,q*s,hp.mul hr,hq.mul hs,(nq.and ns).mono (fun _ h => mul_ne_zero h.1 h.2),?_⟩
  rw [← Germ.coe_mul,Germ.coe_eq]
  exact Eventually.of_forall fun _ => div_mul_div_comm _ _ _ _

theorem minus (hx : Fraction a x) : Fraction a (-x) := by
  obtain ⟨p,q,hp,hq,nq,rfl⟩ := hx
  refine ⟨-p,q,hp.neg,hq,nq,?_⟩
  rw [← Germ.coe_neg,Germ.coe_eq]
  exact Eventually.of_forall fun _ => (neg_div _ _).symm

theorem nonzero (hx : Fraction a x) (hn : x ≠ 0) :
    Fraction a x⁻¹ ∧ x * x⁻¹ = 1 := by
  obtain ⟨p,q,hp,hq,nq,rfl⟩ := hx
  have np : ∀ᶠ t in 𝓝[>] a, p t ≠ 0 := by
    rcases hp.eventually_eq_zero_or_eventually_ne_zero with hz|h
    · exfalso
      apply hn
      rw [← Germ.coe_zero,Germ.coe_eq]
      filter_upwards [hz.filter_mono (nhdsWithin_le_nhds (s := Set.Ioi a))] with t ht
      exact (congrArg (· / q t) ht).trans (zero_div _)
    · exact h.filter_mono (nhdsGT_le_nhdsNE a)
  constructor
  · refine ⟨q,p,hq,hp,np,?_⟩
    rw [← Germ.coe_inv,Germ.coe_eq]
    exact Eventually.of_forall fun _ => inv_div _ _
  · rw [← Germ.coe_inv,← Germ.coe_mul,← Germ.coe_one,Germ.coe_eq]
    filter_upwards [np,nq] with t ht hu
    exact mul_inv_cancel₀ (div_ne_zero ht hu)

def fractions (a : ℝ) : Subring (Raw a) where
  carrier := {g | Fraction a g}
  add_mem' := plus
  mul_mem' := times
  neg_mem' := minus
  zero_mem' := regular (f := fun _ => 0) analyticAt_const
  one_mem' := regular (f := fun _ => 1) analyticAt_const

abbrev G (a : ℝ) := ↥(fractions a)

theorem inverse_mem (g : G a) : Fraction a g.val⁻¹ := by
  by_cases h : g.val = 0
  · rw [h, show (0 : Raw a)⁻¹ = 0 from Germ.coe_eq.mpr
      (Eventually.of_forall (fun _ => inv_zero (G₀ := ℂ)))]
    exact (fractions a).zero_mem
  exact (nonzero g.2 h).1

instance germField : Field (G a) where
  __ := inferInstanceAs (CommRing (G a))
  inv g := ⟨g.val⁻¹,inverse_mem g⟩
  inv_zero := Subtype.ext (Germ.coe_eq.mpr (Eventually.of_forall fun _ => inv_zero (G₀ := ℂ)))
  mul_inv_cancel g hg := Subtype.ext (nonzero g.2 (fun h => hg (Subtype.ext h))).2
  exists_pair_ne := ⟨0,1,fun h => zero_ne_one (α := ℂ)
    ((Germ.coe_eq (f := fun _ => (0:ℂ)) (g := fun _ => 1)
      (l := 𝓝[>] a)).mp (congrArg Subtype.val h)).exists.choose_spec⟩
  nnqsmul := _
  nnqsmul_def := fun _ _ => rfl
  qsmul := _
  qsmul_def := fun _ _ => rfl

def analytic (h : AnalyticAt ℝ f a) : G a := ⟨_,regular h⟩

def constant (a : ℝ) : ℂ →+* G a where
  toFun c := analytic (f := fun _ => c) analyticAt_const
  map_zero' := rfl
  map_one' := rfl
  map_add' _ _ := rfl
  map_mul' _ _ := rfl

instance germAlgebra : Algebra ℂ (G a) := (constant a).toAlgebra

end Unified.Germs
