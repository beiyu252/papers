import SymmetryOrder.Gravity.DilationEnd
import Mathlib.Analysis.SpecialFunctions.ExpDeriv

noncomputable section

open Filter Set Real
open scoped Topology

namespace SymmetryOrder.Radial.DilationEnd.Example

open Frame Frame.Axis

/-!
# Independent sign tests on a moving end

We use only the regular part for sufficiently large x. The profile
need not be regular at a centre. No global matter model is assumed.
-/

def f (b x : ℝ) := exp x + (b * exp (-x)^2 - exp (-x)/4)
def slope (b x : ℝ) := exp x + exp (-x)/4 - 2*b*exp (-x)^2
def g (b : ℝ) := metric id (f b)
def amp (b y : ℝ) := 3 + 5*y^2/4 - 6*b*y^3

variable {G t x θ : ℝ}

theorem df (b x : ℝ) : HasDerivAt (f b) (slope b x) x := by
  have h := (hasDerivAt_id' x).neg.exp
  refine ((hasDerivAt_exp x).add (((h.pow 2).const_mul b).sub
    (h.div_const 4))).congr_deriv ?_
  simp only [slope,Pi.neg_apply]
  ring

theorem df₂ (b x : ℝ) : HasDerivAt (deriv (f b)) (f b x + 3*b*exp (-x)^2) x := by
  rw [show deriv (f b) = slope b from funext fun u => (df b u).deriv]
  have h := (hasDerivAt_id' x).neg.exp
  refine (((hasDerivAt_exp x).add (h.div_const 4)).sub
    ((h.pow 2).const_mul (2*b))).congr_deriv ?_
  simp only [f,Pi.neg_apply]
  ring

theorem unbounded (b : ℝ) : Tendsto (f b) atTop atTop := by
  have h := tendsto_exp_neg_atTop_nhds_zero
  exact tendsto_exp_atTop.atTop_add (((h.pow 2).const_mul b).sub (h.div_const 4))

theorem regular (b : ℝ) (ht : 0 < t) (hθ : sin θ ≠ 0) :
    ∀ᶠ x in atTop, (g b).Regular t x θ := by
  filter_upwards [(unbounded b).eventually (eventually_gt_atTop (0:ℝ))] with x h
  constructor <;> simp [g,metric,ht,h,hθ,(df b x).differentiableAt,(df₂ b x).differentiableAt]

theorem mass (b : ℝ) (ht : 0 < t) (x G : ℝ) :
    let y := exp (-x)
    (g b).mass G t x =
      t/(2*G)*(1-y^2/4+b*y^3)*(6*b+b*y^2/2-3*b^2*y^3) := by
  dsimp only [g]
  rw [value (a := id) (t := t) ht,ratio,(df b x).deriv]
  simp only [f,slope,deriv_id,id_eq,exp_neg]
  by_cases hg : G = 0
  · simp [hg]
  field_simp
  ring

theorem limit (b G : ℝ) (ht : 0 < t) :
    Tendsto ((g b).mass G t) atTop (𝓝 (3*b*t/G)) := by
  let P := fun y : ℝ => t/(2*G)*(1-y^2/4+b*y^3)*(6*b+b*y^2/2-3*b^2*y^3)
  have hp : Continuous P := by unfold P; fun_prop
  have hv : P 0 = 3*b*t/G := by unfold P; ring
  rw [← hv]
  exact (hp.continuousAt.tendsto.comp tendsto_exp_neg_atTop_nhds_zero).congr
    (fun x => (mass b ht x G).symm)

theorem contractions (b : ℝ) (h : (g b).Regular t x θ) :
    let y := exp (-x)
    let A := (g b).einstein t x θ
    A time time + A ray ray = -6*b*y^2/(t^2*f b x) ∧
    A time time + A pol pol = b*y*amp b y/(t^2*(f b x)^2) := by
  have ht : 0 < t := h.long
  have hp : 0 < f b x := h.profile
  have hc : deriv (deriv (id : ℝ → ℝ)) t = 0 := by simp
  have hn := (null_formula h hc).2
  have hk := (tangent_formula h hc).2
  dsimp only [g]
  rw [hn,hk,(df₂ b x).deriv,(df b x).deriv]
  simp only [deriv_id,id_eq]
  constructor
  · ring
  congr 1
  simp only [slope,f,amp,exp_neg]
  field_simp
  ring

theorem signs (b : ℝ) (ht : 0 < t) (hθ : sin θ ≠ 0) :
    ∀ᶠ x in atTop, (g b).Regular t x θ ∧
      (0 ≤ (g b).einstein t x θ time time + (g b).einstein t x θ ray ray ↔ b ≤ 0) ∧
      (0 ≤ (g b).einstein t x θ time time + (g b).einstein t x θ pol pol ↔ 0 ≤ b) := by
  have hp : Continuous (amp b) := by unfold amp; fun_prop
  have ha : ∀ᶠ x in atTop, 0 < amp b (exp (-x)) :=
    (hp.continuousAt.tendsto.comp tendsto_exp_neg_atTop_nhds_zero).eventually
      (lt_mem_nhds (show 0 < amp b 0 by norm_num [amp]))
  filter_upwards [regular b ht hθ,ha] with x hx hax
  have hpos : 0 < f b x := hx.profile
  refine ⟨hx,?_⟩
  rw [(contractions b hx).1,(contractions b hx).2,
    le_div_iff₀ (by positivity),le_div_iff₀ (by positivity),zero_mul,zero_mul]
  have hy := exp_pos (-x)
  rw [mul_nonneg_iff_of_pos_right (sq_pos_of_pos hy),
    mul_nonneg_iff_of_pos_right hax,mul_nonneg_iff_of_pos_right hy]
  exact ⟨by constructor <;> intro h <;> linarith,Iff.rfl⟩

/-- The two inequalities are independent. Positive, zero and negative
finite limits occur on regular moving ends with the same scale t.
For b = 0 both contractions vanish and the scale still changes. -/
theorem family (b : ℝ) (hg : 0 < G) (ht : 0 < t) (hθ : sin θ ≠ 0) :
    Tendsto (f b) atTop atTop ∧ Tendsto ((g b).mass G t) atTop (𝓝 (3*b*t/G)) ∧
    ∀ᶠ x in atTop, (g b).Regular t x θ ∧ 0 < deriv (f b) x ∧
      (0 ≤ (g b).einstein t x θ time time + (g b).einstein t x θ ray ray ↔ b ≤ 0) ∧
      (0 ≤ (g b).einstein t x θ time time + (g b).einstein t x θ pol pol ↔ 0 ≤ b) := by
  refine ⟨unbounded b,limit b G ht,?_⟩
  filter_upwards [signs b ht hθ,outward hg (unbounded b) (regular b ht hθ)
    (limit b G ht)] with _ hx hx'
  exact ⟨hx.1,hx',hx.2⟩

/-- The zero member is vacuum on the regular region. Its mass
vanishes at every such sphere, not just in the limit. -/
theorem vacuum (h : (g 0).Regular t x θ) :
    (∀ G : ℝ, (g 0).mass G t x = 0) ∧ ∀ i j, (g 0).einstein t x θ i j = 0 := by
  have ht : 0 < t := h.long
  have hp : 0 < f 0 x := h.profile
  have hm (G) : (g 0).mass G t x = 0 := by simpa using mass 0 ht x G
  have hr : 0 < (g 0).R t x := mul_pos h.angular h.profile
  have hzero := (mul_eq_zero.mp ((Separated.sphere_mass h 1).symm.trans (hm 1))).resolve_left
    (by positivity)
  have he : ((g 0).jet t x θ).slice.kt = -((g 0).jet t x θ).b^2 := by linarith
  have hd : deriv (deriv (f 0)) x = f 0 x := by simpa using (df₂ 0 x).deriv
  refine ⟨hm,fun i j => ?_⟩
  rw [Separated.einstein_eq h,Evolving.einstein]
  cases i <;> cases j <;> simp only [he] <;>
    simp [Jet.kr,Evolving.slice,g,metric,Separated.jet,Separated.expansion,
      Separated.accel,hd] <;> field_simp <;> ring

end SymmetryOrder.Radial.DilationEnd.Example

end
