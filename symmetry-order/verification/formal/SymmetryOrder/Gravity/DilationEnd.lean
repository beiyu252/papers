import SymmetryOrder.Gravity.SphericalWork
import Mathlib.Analysis.Calculus.MeanValue

noncomputable section

open Filter Real Set
open scoped Topology

namespace SymmetryOrder.Radial.DilationEnd

open Frame Frame.Axis

/-!
# Physical dilation of a single spherical end

Proper time t and spatial metric a(t)² (dx² + f(x)² dΩ²).
These results concern the specified radial limit of Misner–Sharp mass.
They do not identify an absolute energy in an arbitrary spacetime.
-/

def metric (a f : ℝ → ℝ) : Separated := ⟨fun _ => 1,a,a,f⟩
def ratio (a f : ℝ → ℝ) (G t x : ℝ) :=
  (1+(deriv a t)^2*(f x)^2-(deriv f x)^2)/(2*G)
def profile (f : ℝ → ℝ) (x : ℝ) := ((deriv f x)^2-1)/(f x)^2

variable {a f : ℝ → ℝ} {G r t M E θ x : ℝ}

theorem value (ha : 0 < a t) (f : ℝ → ℝ) (G x : ℝ) :
    (metric a f).mass G t x = a t * f x * ratio a f G t x := by
  simp only [Separated.mass,Separated.U,Separated.Q,Separated.R,metric,ratio,div_one,
    mul_div_cancel_left₀ _ ha.ne',mul_pow]
  ring

theorem curvature_limit (hg : 0 < G) (hf : Tendsto f atTop atTop) (ha : 0 < a t)
    (hm : Tendsto ((metric a f).mass G t) atTop (𝓝 M)) :
    Tendsto (profile f) atTop (𝓝 ((deriv a t)^2)) := by
  have hd : Tendsto (fun x => a t * (f x)^3) atTop atTop :=
    ((tendsto_pow_atTop (by decide : 3 ≠ 0)).comp hf).const_mul_atTop ha
  have he := tendsto_const_nhds (x := (deriv a t)^2) |>.sub ((hm.const_mul (2*G)).div_atTop hd)
  rw [sub_zero] at he
  apply he.congr'
  filter_upwards [hf.eventually (eventually_gt_atTop (0:ℝ))] with x hx
  rw [value ha,ratio,profile]
  field_simp
  ring

theorem compare (ha : 0 < a t) (hr : 0 < a r) (f : ℝ → ℝ) (G x : ℝ) :
    (metric a f).mass G t x - a t/a r * (metric a f).mass G r x =
      a t*(f x)^3/(2*G) * ((deriv a t)^2-(deriv a r)^2) := by
  rw [value ha,value hr,ratio,ratio]
  by_cases hg : G = 0
  · simp [hg]
  field_simp
  ring

/-- No finiteness at the second time is assumed. Given the first
limit, matching squared proper speeds is necessary and sufficient. -/
theorem scale_iff (hg : 0 < G) (hf : Tendsto f atTop atTop) (hr : 0 < a r) (ht : 0 < a t)
    (hm : Tendsto ((metric a f).mass G r) atTop (𝓝 M)) (E : ℝ) :
    Tendsto ((metric a f).mass G t) atTop (𝓝 E) ↔
    (deriv a t)^2 = (deriv a r)^2 ∧ E = a t/a r*M := by
  have scale (eq : (deriv a t)^2 = (deriv a r)^2) :
      Tendsto ((metric a f).mass G t) atTop (𝓝 (a t/a r*M)) := by
    apply (hm.const_mul (a t/a r)).congr'
    filter_upwards with x
    have h := compare ht hr f G x
    rw [eq,sub_self,mul_zero] at h
    exact (sub_eq_zero.mp h).symm
  constructor
  · intro h
    have eq := tendsto_nhds_unique (curvature_limit hg hf ht h) (curvature_limit hg hf hr hm)
    exact ⟨eq,tendsto_nhds_unique h (scale eq)⟩
  · rintro ⟨eq,rfl⟩
    exact scale eq

/-- The radial null contraction is G₀₀ + G₁₁ because G₀₁ = 0.
Here the spatial scale has zero second proper-time derivative. -/
theorem null_formula (h : (metric a f).Regular t x θ) (hc : deriv (deriv a) t = 0) :
    let g := (metric a f).einstein t x θ
    g time ray = 0 ∧ g time time + g ray ray =
      2*((deriv a t)^2*f x-deriv (deriv f) x)/((a t)^2*f x) := by
  have ha : 0 < a t := h.long
  have hf : 0 < f x := h.profile
  dsimp only
  rw [Separated.einstein_eq h,Separated.einstein_eq h,Separated.einstein_eq h,
    Evolving.einstein,Evolving.einstein,Evolving.einstein]
  simp [Jet.kr,Evolving.slice,Separated.jet,Separated.expansion,Separated.accel,metric,hc]
  field_simp
  ring

def outer (a f : ℝ → ℝ) (t θ x : ℝ) :=
  (metric a f).Regular t x θ ∧ 0 ≤ deriv f x ∧
    0 ≤ (metric a f).einstein t x θ time time + (metric a f).einstein t x θ ray ray

theorem ratio_deriv (hg : 0 < G) (h : outer a f t θ x) (hc : deriv (deriv a) t = 0) :
    HasDerivAt (ratio a f G t)
      (deriv f x * ((deriv a t)^2*f x-deriv (deriv f) x) / G) x ∧
    0 ≤ deriv f x * ((deriv a t)^2*f x-deriv (deriv f) x) / G := by
  obtain ⟨hr,hp,hn⟩ := h
  have ha : 0 < a t := hr.long
  have hf : 0 < f x := hr.profile
  have hd : DifferentiableAt ℝ f x := hr.df
  have hd₂ : DifferentiableAt ℝ (deriv f) x := hr.df₂
  rw [(null_formula hr hc).2] at hn
  have hi := (le_div_iff₀ (by positivity : 0 < a t ^ 2 * f x)).mp hn
  have hs : 0 ≤ (deriv a t)^2*f x-deriv (deriv f) x := by linarith
  refine ⟨?_,div_nonneg (mul_nonneg hp hs) hg.le⟩
  refine (((((hd.hasDerivAt.pow 2).const_mul ((deriv a t)^2)).const_add (1:ℝ)).sub
    (hd₂.hasDerivAt.pow 2)).div_const (2*G)).congr_deriv ?_
  norm_num
  ring

theorem no_positive_coasting (hg : 0 < G) (hf : Tendsto f atTop atTop)
    (ho : ∀ᶠ x in atTop, outer a f t θ x) (hc : deriv (deriv a) t = 0)
    (hm : Tendsto ((metric a f).mass G t) atTop (𝓝 M)) : M ≤ 0 := by
  obtain ⟨x₀,hx⟩ := eventually_atTop.1 ho
  have ha : 0 < a t := (hx x₀ le_rfl).1.long
  have hmono : MonotoneOn (ratio a f G t) (Ici x₀) := by
    refine monotoneOn_of_hasDerivWithinAt_nonneg (convex_Ici _) (f' := fun x =>
      deriv f x * ((deriv a t)^2*f x-deriv (deriv f) x)/G)
      (fun x h => (ratio_deriv hg (hx x h) hc).1.continuousAt.continuousWithinAt)
      (fun x h => (ratio_deriv hg (hx x (interior_subset h)) hc).1.hasDerivWithinAt) ?_
    exact fun x h => (ratio_deriv hg (hx x (interior_subset h)) hc).2
  have hh : Tendsto (ratio a f G t) atTop (𝓝 0) := by
    apply (hm.div_atTop (hf.const_mul_atTop ha)).congr'
    filter_upwards [ho] with x h
    have hp : 0 < f x := h.1.profile
    rw [value ha]
    field_simp
  apply le_of_tendsto hm
  filter_upwards [eventually_ge_atTop x₀] with x h
  have hp : 0 < f x := (hx x h).1.profile
  have hn : ratio a f G t x ≤ 0 := by
    apply ge_of_tendsto hh
    filter_upwards [eventually_ge_atTop x] with y hy using hmono h (h.trans hy) hy
  rw [value ha]
  exact mul_nonpos_of_nonneg_of_nonpos (mul_pos ha hp).le hn

/-- The outward sign follows from a finite limit and a regular end.
If the derivative ever became negative far out, unbounded growth
would supply a later positive derivative and thus a forbidden zero. -/
theorem outward (hg : 0 < G) (hf : Tendsto f atTop atTop)
    (hr : ∀ᶠ x in atTop, (metric a f).Regular t x θ)
    (hm : Tendsto ((metric a f).mass G t) atTop (𝓝 M)) :
    ∀ᶠ x in atTop, 0 < deriv f x := by
  obtain ⟨_,hr'⟩ := hr.exists
  have ha : 0 < a t := hr'.long
  have small := ((hm.const_mul (2*G)).div_atTop (hf.const_mul_atTop ha)).eventually
    (gt_mem_nhds (show (0:ℝ) < 1 by norm_num))
  have hne : ∀ᶠ x in atTop, deriv f x ≠ 0 := by
    filter_upwards [hr,small] with x hx he
    have hp : 0 < f x := hx.profile
    have eq : 2*G*(metric a f).mass G t x/(a t*f x) =
        1 + (deriv a t)^2*(f x)^2 - (deriv f x)^2 := by
      rw [value ha,ratio]
      field_simp
    change 2*G*(metric a f).mass G t x/(a t*f x) < 1 at he
    intro h
    rw [eq,h] at he
    nlinarith [mul_nonneg (sq_nonneg (deriv a t)) (sq_nonneg (f x))]
  obtain ⟨x₀,hx⟩ := eventually_atTop.1 (hr.and hne)
  filter_upwards [eventually_ge_atTop x₀] with x h
  obtain ⟨y,hxy,hy⟩ := ((eventually_gt_atTop x).and
    (hf.eventually (eventually_gt_atTop (f x)))).exists
  have df (z : ℝ) (hz : x ≤ z) : DifferentiableAt ℝ f z := (hx z (h.trans hz)).1.df
  obtain ⟨c,hc,hsl⟩ := exists_deriv_eq_slope f hxy
    (fun z hz => (df z hz.1).continuousAt.continuousWithinAt)
    (fun z hz => (df z hz.1.le).differentiableWithinAt)
  have hp : 0 < deriv f c := hsl.symm ▸ div_pos (sub_pos.mpr hy) (sub_pos.mpr hxy)
  have hco : ContinuousOn (deriv f) (Icc x c) := fun z hz =>
    (hx z (h.trans hz.1)).1.df₂.continuousAt.continuousWithinAt
  by_contra! hn
  obtain ⟨z,hz,he⟩ := intermediate_value_Icc hc.1.le hco (show 0 ∈ Icc (deriv f x)
    (deriv f c) from ⟨hn,hp.le⟩)
  exact (hx z (h.trans hz.1)).2 he

/-- A constant squared speed gives zero acceleration also at a
turning point. In that case the speed itself vanishes locally. -/
theorem zero_accel (hg : 0 < G) (hf : Tendsto f atTop atTop)
    (ha : 0 < a t) (hd : DifferentiableAt ℝ (deriv a) t)
    (hfin : ∀ᶠ u in 𝓝 t, 0 < a u ∧ ∃ m : ℝ, Tendsto ((metric a f).mass G u) atTop (𝓝 m))
    (hm : Tendsto ((metric a f).mass G t) atTop (𝓝 M)) :
    deriv (deriv a) t = 0 := by
  have same : (fun _ : ℝ => (deriv a t)^2) =ᶠ[𝓝 t] fun u => (deriv a u)^2 := by
    filter_upwards [hfin] with u hu
    obtain ⟨hpos,m,he⟩ := hu
    exact ((scale_iff hg hf ha hpos hm m).mp he).1.symm
  by_cases hv : deriv a t = 0
  · have he : (fun _ : ℝ => (0:ℝ)) =ᶠ[𝓝 t] deriv a := by
      filter_upwards [same] with u hu
      rw [hv,zero_pow (by decide : 2 ≠ 0)] at hu
      exact (sq_eq_zero_iff.mp hu.symm).symm
    exact (hd.hasDerivAt.congr_of_eventuallyEq he).unique (hasDerivAt_const t _)
  have hz := ((hd.hasDerivAt.pow 2).congr_of_eventuallyEq same).unique (hasDerivAt_const t _)
  simpa [hv] using hz

/-- A positive finite end mass is impossible at this time, even for
constant scale. The lapse is one and the spherical profile is fixed.
There is no sign hypothesis on the radial derivative of the profile. -/
theorem nonpositive (hg : 0 < G) (hf : Tendsto f atTop atTop)
    (hfin : ∀ᶠ u in 𝓝 t, 0 < a u ∧ ∃ m : ℝ, Tendsto ((metric a f).mass G u) atTop (𝓝 m))
    (hm : Tendsto ((metric a f).mass G t) atTop (𝓝 M))
    (hr : ∀ᶠ x in atTop, (metric a f).Regular t x θ)
    (hn : ∀ᶠ x in atTop, 0 ≤ (metric a f).einstein t x θ time time +
      (metric a f).einstein t x θ ray ray) :
    M ≤ 0 := by
  obtain ⟨_,h⟩ := hr.exists
  apply no_positive_coasting hg hf (θ := θ) _ (zero_accel hg hf h.long h.dX₂ hfin hm) hm
  filter_upwards [hr,outward hg hf hr hm,hn] with x hx hp hnull
  exact ⟨hx,hp.le,hnull⟩

/-- A second, independent null direction controls the product of
mass and radius, in contrast to the radial mass-to-radius ratio. -/
theorem tangent_formula (h : (metric a f).Regular t x θ) (hc : deriv (deriv a) t = 0) :
    let g := (metric a f).einstein t x θ
    g time pol = 0 ∧ g time time + g pol pol =
      (f x*((deriv a t)^2*f x-deriv (deriv f) x) +
        (1+(deriv a t)^2*(f x)^2-(deriv f x)^2))/((a t)^2*(f x)^2) := by
  have ha : 0 < a t := h.long
  have hp : 0 < f x := h.profile
  dsimp only
  rw [Separated.einstein_eq h,Separated.einstein_eq h,Separated.einstein_eq h,
    Evolving.einstein,Evolving.einstein,Evolving.einstein]
  simp [Jet.kt,Jet.kr,Evolving.slice,Separated.jet,Separated.R,Separated.expansion,
    Separated.accel,metric,hc]
  field_simp
  ring

def product (a f : ℝ → ℝ) (G t x : ℝ) := ratio a f G t x * (a t*f x)^2

theorem product_deriv (hg : 0 < G) (h : (metric a f).Regular t x θ)
    (hc : deriv (deriv a) t = 0) :
    let g := (metric a f).einstein t x θ
    HasDerivAt (product a f G t)
      ((a t)^4*(f x)^3*deriv f x/G*(g time time+g pol pol)) x := by
  have ha : 0 < a t := h.long
  have hp : 0 < f x := h.profile
  have df : DifferentiableAt ℝ f x := h.df
  have dd : DifferentiableAt ℝ (deriv f) x := h.df₂
  dsimp only
  rw [(tangent_formula h hc).2]
  refine ((((((df.hasDerivAt.pow 2).const_mul _).const_add 1).sub
    (dd.hasDerivAt.pow 2)).div_const (2*G)).mul
      ((df.hasDerivAt.const_mul (a t)).pow 2)).congr_deriv ?_
  simp only [Pi.pow_apply,Pi.sub_apply]
  field_simp
  ring

/-- The tangential null inequality bounds a finite mass from below.
No radial null inequality is used here. -/
theorem nonnegative (hg : 0 < G) (hf : Tendsto f atTop atTop)
    (hfin : ∀ᶠ u in 𝓝 t, 0 < a u ∧ ∃ m : ℝ, Tendsto ((metric a f).mass G u) atTop (𝓝 m))
    (hm : Tendsto ((metric a f).mass G t) atTop (𝓝 M))
    (hr : ∀ᶠ x in atTop, (metric a f).Regular t x θ)
    (hn : ∀ᶠ x in atTop, 0 ≤ (metric a f).einstein t x θ time time +
      (metric a f).einstein t x θ pol pol) :
    0 ≤ M := by
  obtain ⟨x₀,hx⟩ := eventually_atTop.1 (hr.and ((outward hg hf hr hm).and hn))
  have h := (hx x₀ le_rfl).1
  have ha : 0 < a t := h.long
  have hc := zero_accel hg hf ha h.dX₂ hfin hm
  let delta := fun x => (a t)^4*(f x)^3*deriv f x/G*
    ((metric a f).einstein t x θ time time + (metric a f).einstein t x θ pol pol)
  have hd (x) (h : x₀ ≤ x) : HasDerivAt (product a f G t) (delta x) x :=
    product_deriv hg (hx x h).1 hc
  have hmono : MonotoneOn (product a f G t) (Ici x₀) := by
    refine monotoneOn_of_hasDerivWithinAt_nonneg (convex_Ici _) (f' := delta)
      (fun x h => (hd x h).continuousAt.continuousWithinAt)
      (fun x h => (hd x (interior_subset h)).hasDerivWithinAt) ?_
    intro x h
    obtain ⟨hx',hx₁,hx₂⟩ := hx x (interior_subset h)
    have hp : 0 < f x := hx'.profile
    exact mul_nonneg (by positivity) hx₂
  have hl := (tendsto_const_nhds (x := product a f G t x₀)).div_atTop
    (hf.const_mul_atTop ha)
  refine le_of_tendsto_of_tendsto hl hm ?_
  filter_upwards [eventually_ge_atTop x₀] with x h
  have hp : 0 < f x := (hx x h).1.profile
  refine (div_le_iff₀ (mul_pos ha hp)).2 ?_
  calc
    _ ≤ product a f G t x := hmono (show x₀ ∈ Ici x₀ from le_refl x₀) h h
    _ = _ := by rw [value ha,product]; ring

/-- Both null directions at one regular time force zero limiting
mass. Every other positive-scale slice with a finite limit has
the same zero value. No constancy of the scale is inferred. -/
theorem vanishing (hg : 0 < G) (hf : Tendsto f atTop atTop)
    (hfin : ∀ᶠ u in 𝓝 t, 0 < a u ∧ ∃ m : ℝ, Tendsto ((metric a f).mass G u) atTop (𝓝 m))
    (hm : Tendsto ((metric a f).mass G t) atTop (𝓝 M))
    (hr : ∀ᶠ x in atTop, (metric a f).Regular t x θ)
    (hn : ∀ᶠ x in atTop, 0 ≤ (metric a f).einstein t x θ time time +
      (metric a f).einstein t x θ ray ray)
    (hk : ∀ᶠ x in atTop, 0 ≤ (metric a f).einstein t x θ time time +
      (metric a f).einstein t x θ pol pol) :
    M = 0 ∧ ∀ u E : ℝ, 0 < a u → Tendsto ((metric a f).mass G u) atTop (𝓝 E) → E = 0 := by
  have hzero := le_antisymm (nonpositive hg hf hfin hm hr hn)
    (nonnegative hg hf hfin hm hr hk)
  refine ⟨hzero,fun u E hu he => ?_⟩
  obtain ⟨_,h⟩ := hr.exists
  rw [((scale_iff hg hf h.long hu hm E).mp he).2,hzero,mul_zero]

end SymmetryOrder.Radial.DilationEnd

end
