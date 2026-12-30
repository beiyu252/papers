import SymmetryOrder.Gravity.Finite

noncomputable section

open Filter Set MeasureTheory Real
open scoped Topology ENNReal NNReal

namespace SymmetryOrder.Radial

/-!
# Unbounded branch of the scale identity

A completed square replaces the integral Cauchy–Schwarz step of §15.1.
We work on finite intervals first and NEVER identify a divergent Bochner
integral with its default value. This also covers infinite readings.
-/

lemma phi_minorant {y a : ℝ} (hy : y ≤ 1) (ha : 0 ≤ a) :
    a*y - a^2/2 ≤ phi y := by
  rcases le_total y 0 with h|h
  · exact le_trans (by nlinarith [mul_nonpos_of_nonneg_of_nonpos ha h] :
      a*y - a^2/2 ≤ 0) (phi_nonneg _)
  · calc
      _ ≤ y^2/2 := by nlinarith [sq_nonneg (a-y)]
      _ ≤ _ := by
        unfold phi
        rw [le_div_iff₀ (by positivity : 0 < 1+y^2)]
        have hh : y^2 ≤ 1 := by nlinarith
        nlinarith [mul_nonneg (sq_nonneg y) (sub_nonneg.mpr hh)]

/-- An antiderivative minorant on a finite interval is enough to bound a
nonnegative extended integral on the whole half-line. -/
lemma lower_of_interval {F f g : ℝ → ℝ} {R b : ℝ} (hR : 0 < R) (hb : R ≤ b)
    (hc : ContinuousOn g (Ioi 0)) (hn : ∀ x ∈ Ioi (0:ℝ), 0 ≤ g x)
    (hf : ContinuousOn f (Ioi 0)) (hd : ∀ x ∈ Ioi (0:ℝ), HasDerivAt F (f x) x)
    (he : ∀ x > R, f x ≤ g x) :
    ENNReal.ofReal (F b - F R) ≤ integralPlus g := by
  have hi : uIcc R b ⊆ Ioi (0:ℝ) := by
    rw [uIcc_of_le hb]
    exact fun _ hx => hR.trans_le hx.1
  have hi' : Ioc R b ⊆ Ioi (0:ℝ) := fun _ hx => hR.trans hx.1
  have hf' := (hf.mono hi).intervalIntegrable (μ := volume)
  have hg' := (hc.mono hi).intervalIntegrable (μ := volume)
  have he' := intervalIntegral.integral_mono_on_of_le_Ioo hb hf' hg'
    (fun x hx => he x hx.1)
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (fun x hx => hd x (hi hx)) hf',
    intervalIntegral.integral_of_le hb] at he'
  apply (ENNReal.ofReal_le_ofReal he').trans
  rw [ofReal_integral_eq_lintegral_ofReal hg'.1
    ((ae_restrict_mem measurableSet_Ioc).mono (fun x hx => hn x (hi' hx)))]
  exact lintegral_mono_set hi'

namespace Cluster

variable {G : ℝ} (C : Cluster G)

/-- The weak compactness condition already implies m(x)/x tends to zero
in the *volume* coordinate x. This does not say m(x) is bounded. -/
theorem ratio_infty : Tendsto (fun x => C.m x/x) atTop (𝓝 0) := by
  have hh : Tendsto (fun x => (1/(6*G))/(radius x)^2) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop ((tendsto_pow_atTop (by decide : (2:ℕ) ≠ 0)).comp radius_infty)
  apply tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hh
  · filter_upwards [eventually_gt_atTop (0:ℝ)] with x hx
    exact div_nonneg (C.mass_nn hx.le) hx.le
  · filter_upwards [eventually_gt_atTop (0:ℝ)] with x hx
    have hr := radius_pos hx
    have hg := C.grav
    change C.m x / x ≤ 1/(6*G)/radius x^2
    calc
      _ = (G*C.m x/radius x)/(G*radius x^2) := by
        field_simp
        linear_combination C.m x * (radius_cube hx.le)
      _ ≤ (1/6)/(G*radius x^2) :=
        div_le_div_of_nonneg_right (C.weak x hx).le (by positivity)
      _ = _ := by ring

/-- A last superlevel point exists, without a monotonicity hypothesis on m/x. -/
theorem last_point {k T : ℝ} (hT : 0 < T) (hm : T ≤ k*C.m T) :
    ∃ R : ℝ, T ≤ R ∧ R ≤ k*C.m R ∧ ∀ x > R, k*C.m x < x := by
  let S := {x | x ∈ Ici T ∧ x ≤ k*C.m x}
  have h0 : T ∈ S := ⟨le_refl T,hm⟩
  have closed : IsClosed S := isClosed_Ici.isClosed_le continuousOn_id
      (continuousOn_const.mul (C.cm.mono (Ici_subset_Ici.mpr hT.le)))
  have hsmall : Tendsto (fun x => k*(C.m x/x)) atTop (𝓝 0) := by
    simpa only [mul_zero] using C.ratio_infty.const_mul k
  obtain ⟨b,hb⟩ := eventually_atTop.1 (hsmall.eventually
    (gt_mem_nhds (by norm_num : (0:ℝ) < 1)))
  have bdd : BddAbove S := by
    refine ⟨b,fun x hx => ?_⟩
    by_contra! h
    have hx0 := hT.trans_le hx.1
    have hh : k*(C.m x/x) < 1 := hb x h.le
    rw [← mul_div_assoc, div_lt_iff₀ hx0,one_mul] at hh
    exact hh.not_ge hx.2
  have hr := closed.csSup_mem ⟨T,h0⟩ bdd
  refine ⟨sSup S,hr.1,hr.2,fun x hx => ?_⟩
  by_contra! hk
  exact hx.not_ge (le_csSup bdd (show x ∈ S from ⟨le_trans hr.1 hx.le,hk⟩))

def barrier (k R x : ℝ) := (-R*(k*(C.m x/x)) + R^2/(2*x))/k
def slope (k R x : ℝ) := ((R/x)*(k*(C.m x/x-C.p x)) - (R/x)^2/2)/k

theorem barrier_deriv {k R x : ℝ} (hx : 0 < x) :
    HasDerivAt (C.barrier k R) (C.slope k R x) x := by
  have hh := ((((C.deriv x hx).div (hasDerivAt_id' x) hx.ne').const_mul k).const_mul (-R)).add
    ((hasDerivAt_const x (R^2)).div ((hasDerivAt_id' x).const_mul 2)
      (show 2*x ≠ 0 by positivity))
  convert hh.div_const k using 1
  unfold slope
  congr 1
  field_simp
  ring

theorem slope_cont (k R : ℝ) : ContinuousOn (C.slope k R) (Ioi 0) := by
  have hne : ∀ x ∈ Ioi (0:ℝ), id x ≠ 0 := fun x hx => (show 0 < x from hx).ne'
  have hi : ContinuousOn (fun x => R/x) (Ioi (0:ℝ)) := continuousOn_const.div continuousOn_id hne
  have hm := (C.cm.mono Ioi_subset_Ici_self).div continuousOn_id hne
  exact ((hi.mul (continuousOn_const.mul (hm.sub C.cp))).sub
    ((hi.pow 2).div_const 2)).div_const k

theorem barrier_limit (k R : ℝ) : Tendsto (C.barrier k R) atTop (𝓝 0) := by
  have he : Tendsto (fun x : ℝ => R^2/(2*x)) atTop (𝓝 0) :=
    tendsto_const_nhds.div_atTop (tendsto_id.const_mul_atTop (by norm_num : (0:ℝ) < 2))
  unfold barrier
  simpa only [mul_zero,add_zero,zero_div] using (((C.ratio_infty.const_mul k).const_mul (-R)).add he).div_const k

theorem lower_ord {k R : ℝ} (hk : 0 < k) (hR : 0 < R) (hm : R ≤ k*C.m R)
    (hl : ∀ x > R, k*C.m x < x) :
    ENNReal.ofReal (R/(2*k)) ≤ integralPlus (C.ord k) := by
  have he : ∀ x > R, C.slope k R x ≤ C.ord k x := by
    intro x hx
    have hp := hR.trans hx
    have h1 : k*(C.m x/x-C.p x) ≤ 1 := by
      rw [mul_sub,← mul_div_assoc]
      have hh : k*C.m x / x < 1 := (div_lt_one hp).mpr (hl x hx)
      linarith [mul_nonneg hk.le (C.density x hp)]
    exact div_le_div_of_nonneg_right
      ((phi_minorant h1 (div_nonneg hR.le hp.le)).trans
        (le_mul_of_one_le_left (phi_nonneg _) (C.w_lo hp))) hk.le
  have he' : R/(2*k) ≤ 0 - C.barrier k R R := by
    unfold barrier
    field_simp
    linarith
  apply (ENNReal.ofReal_le_ofReal he').trans
  apply le_of_tendsto (ENNReal.tendsto_ofReal
    ((C.barrier_limit k R).sub_const (C.barrier k R R)))
  filter_upwards [eventually_ge_atTop R] with b hb
  exact lower_of_interval hR hb (C.ord_cont k) (fun _ hx => C.ord_nn hk hx)
    (C.slope_cont k R) (fun _ hx => C.barrier_deriv hx) he

/-- No finiteness premise on the signal, spatial falloff, or the mass. -/
theorem unbounded_coefficient (h : Tendsto C.m atTop atTop) :
    Tendsto (fun k => integralPlus (C.ord k)) atTop (𝓝 ∞) := by
  apply ENNReal.tendsto_nhds_top
  intro n
  let a := 2*((n:ℝ)+1)
  have ha : 0 < a := by unfold a; positivity
  have ht : Tendsto (fun k : ℝ => k*a) atTop atTop := tendsto_id.atTop_mul_const ha
  filter_upwards [eventually_gt_atTop (0:ℝ),(h.comp ht).eventually (eventually_ge_atTop a)]
    with k hk hm
  obtain ⟨R,hr,hM,hl⟩ := C.last_point (mul_pos hk ha) (mul_le_mul_of_nonneg_left hm hk.le)
  apply lt_of_lt_of_le _ (C.lower_ord hk ((mul_pos hk ha).trans_le hr) hM hl)
  have he : (n:ℝ) < R/(2*k) := by
    rw [lt_div_iff₀ (by positivity : 0 < 2*k)]
    unfold a at hr
    linarith
  rw [← ENNReal.ofReal_natCast]
  exact (ENNReal.ofReal_lt_ofReal_iff (lt_of_le_of_lt (Nat.cast_nonneg n) he)).mpr he

end Cluster

end SymmetryOrder.Radial

end
