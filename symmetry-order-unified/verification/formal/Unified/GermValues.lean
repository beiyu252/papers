import Unified.AnalyticFractions
import Mathlib.Algebra.BigOperators.Ring.Finset

/-! Representatives and the pointwise calculus of germs. -/
noncomputable section
namespace Unified.Germs

open Filter Topology Finset

variable {a : ℝ} {x y : G a} {f g : ℝ → ℂ}

def Rep (x : G a) (f : ℝ → ℂ) : Prop := x.val = (↑f : Raw a)

theorem analytic_rep (h : AnalyticAt ℝ f a) : Rep (analytic h) f := rfl

theorem const_rep (a : ℝ) (c : ℂ) : Rep (algebraMap ℂ (G a) c) (fun _ => c) := rfl

theorem zero_rep (a : ℝ) : Rep (0 : G a) (fun _ => 0) := rfl

theorem one_rep (a : ℝ) : Rep (1 : G a) (fun _ => 1) := rfl

theorem rep_iff (hx : Rep x f) (hy : Rep y g) : x = y ↔ f =ᶠ[𝓝[>] a] g := by
  rw [← Subtype.val_inj, show x.val = _ from hx, show y.val = _ from hy,Germ.coe_eq]

theorem rep_congr (hx : Rep x f) (h : f =ᶠ[𝓝[>] a] g) : Rep x g :=
  Eq.trans hx (Germ.coe_eq.mpr h)

theorem add_rep (hx : Rep x f) (hy : Rep y g) : Rep (x+y) (fun t => f t + g t) := by
  change x.val + y.val = ↑(f+g)
  rw [show x.val = _ from hx,show y.val = _ from hy,Germ.coe_add]

theorem sub_rep (hx : Rep x f) (hy : Rep y g) : Rep (x-y) (fun t => f t - g t) := by
  change x.val - y.val = ↑(f-g)
  rw [show x.val = _ from hx,show y.val = _ from hy,Germ.coe_sub]

theorem mul_rep (hx : Rep x f) (hy : Rep y g) : Rep (x*y) (fun t => f t * g t) := by
  change x.val * y.val = ↑(f*g)
  rw [show x.val = _ from hx,show y.val = _ from hy,Germ.coe_mul]

theorem inv_rep (hx : Rep x f) : Rep x⁻¹ (fun t => (f t)⁻¹) := by
  change x.val⁻¹ = ↑f⁻¹
  rw [show x.val = _ from hx,Germ.coe_inv]

theorem div_rep (hx : Rep x f) (hy : Rep y g) : Rep (x/y) (fun t => f t / g t) := by
  simp_rw [div_eq_mul_inv]
  exact mul_rep hx (inv_rep hy)

theorem pow_rep (hx : Rep x f) (n : ℕ) : Rep (x^n) (fun t => f t ^ n) := by
  change x.val ^ n = ↑(f^n)
  rw [show x.val = _ from hx,Germ.coe_pow]

theorem sum_rep {ι : Type} (s : Finset ι) (u : ι → G a) (v : ι → ℝ → ℂ)
    (hu : ∀ i, Rep (u i) (v i)) : Rep (∑ i ∈ s, u i) (fun t => ∑ i ∈ s, v i t) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp only [sum_empty]; exact zero_rep _
  | @insert i s hi ih =>
    simp only [sum_insert hi]
    exact add_rep (hu _) ih

theorem prod_rep {ι : Type} (s : Finset ι) (u : ι → G a) (v : ι → ℝ → ℂ)
    (hu : ∀ i, Rep (u i) (v i)) : Rep (∏ i ∈ s, u i) (fun t => ∏ i ∈ s, v i t) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp only [prod_empty]; exact one_rep _
  | @insert i s hi ih =>
    simp only [prod_insert hi]
    exact mul_rep (hu _) ih

theorem local_identity (hf : AnalyticAt ℝ f a) (hg : AnalyticAt ℝ g a)
    (he : analytic hf = analytic hg) : f =ᶠ[𝓝 a] g :=
  (hf.frequently_eq_iff_eventually_eq hg).mp
    (((rep_iff (analytic_rep hf) (analytic_rep hg)).mp he).frequently.filter_mono
      (nhdsGT_le_nhdsNE a))

end Unified.Germs
