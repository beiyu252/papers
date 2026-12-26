import SymmetryOrder.Gravity.PredictionExamples

noncomputable section

open Real Set

namespace SymmetryOrder.Radial

open Frame Frame.Axis Prediction Prediction.Analyzer

/-!
# Two local standards agreeing on the entire zero-radial-pressure class

A spatial sectional reading and a timelike tidal reading agree at
every station of every original calibrator. They differ by a pressure
term elsewhere. A positive average of their peak magnitudes can vary
on the rigid closed example. This is a failure of identification; it
does not promote an arbitrary aggregate to the status of total energy.
-/

namespace TidalChoice

def spatial (G r : ℝ) (J : Jet) := r^3/(2*G)*J.R pol azi azi pol
def active (G r : ℝ) (J : Jet) := r^3/G*J.R pol time time pol

theorem pressure_term {G : ℝ} (hg : 0 < G) (J : Jet) (r p : ℝ)
    (he : J.ein ray ray = 8*π*G*p) :
    active G r J - spatial G r J = 4*π*r^3*p := by
  simp only [Jet.einstein] at he
  rw [active,spatial,J.sectional.1,J.sectional.2.2.2.2.2]
  field_simp
  linear_combination r^3*he

theorem all_standards {G : ℝ} (A : EinsteinInput G) {x : ℝ} (hx : 0 < x) :
    let J := A.g.jet A.t x (π/2)
    active G (A.g.r x) J = spatial G (A.g.r x) J ∧
    A.g.curvature A.t x (π/2) pol time time pol = J.R pol time time pol ∧
    A.g.curvature A.t x (π/2) pol azi azi pol = J.R pol azi azi pol := by
  have h := A.radial x hx
  rw [MetricChart.einstein_eq (A.regular x hx)] at h
  have e := pressure_term A.grav _ (A.g.r x) 0 (h.trans (mul_zero _).symm)
  rw [mul_zero,sub_eq_zero] at e
  exact ⟨e,MetricChart.curvature_eq (A.regular x hx) _ _ _ _,
    MetricChart.curvature_eq (A.regular x hx) _ _ _ _⟩

end TidalChoice

namespace Closed.World

open TidalChoice

variable (W : World)

def spaceMass (χ : ℝ) := W.a/(2*W.G)*sin χ^3
def tideMass (t χ : ℝ) := -W.a*(W.b t*cos χ)*sin χ^3/(W.G*W.lapse t χ)

theorem stations (t χ c d : ℝ) (hs : sin χ ≠ 0) :
    let J := W.jet t χ c d
    spatial W.G (W.r χ) J = W.spaceMass χ ∧
    active W.G (W.r χ) J = W.tideMass t χ ∧
    W.tideMass t χ - W.spaceMass χ = 4*π*W.r χ^3*W.pressure t χ := by
  have ha := W.size
  have hg := W.grav
  have hn := W.lapse_pos t χ
  let J := W.jet t χ c d
  obtain ⟨hk,_,hm,hc⟩ := W.form t χ c d hs
  have e : spatial W.G (W.r χ) J = W.spaceMass χ := by
    rw [spatial,J.sectional.1,hk,r,spaceMass]
    field_simp
  have f : active W.G (W.r χ) J = W.tideMass t χ := by
    rw [active,J.sectional.2.2.2.2.2,hm,hc,tideMass,r,
      show W.lapse t χ-1 = W.b t*cos χ by unfold lapse; ring]
    field_simp
  have h := pressure_term W.grav J (W.r χ) (W.pressure t χ)
    (W.field_equations t χ c d hs).2.1
  rw [e,f] at h
  exact ⟨e,f,h⟩

def maximum (f : ℝ → ℝ) := sSup ((fun x => |f x|) '' Icc 0 π)
def mix (t : ℝ) := (maximum W.spaceMass + maximum (W.tideMass t))/2

theorem space_peak : maximum W.spaceMass = W.a/(2*W.G) := by
  have h : IsGreatest ((fun x => |W.spaceMass x|) '' Icc 0 π) (W.a/(2*W.G)) := by
    have ha := W.size
    have hg := W.grav
    have hp : 0 ≤ W.a/(2*W.G) := by positivity
    refine ⟨⟨π/2,⟨by positivity,by linarith [pi_pos]⟩,?_⟩,?_⟩
    · simp only [spaceMass,sin_pi_div_two,one_pow,mul_one,abs_of_nonneg hp]
    · rintro _ ⟨x,_,rfl⟩
      change |W.spaceMass x| ≤ _
      rw [spaceMass,abs_mul,abs_of_nonneg hp,abs_pow]
      exact mul_le_of_le_one_right hp (pow_le_one₀ (abs_nonneg _) (abs_sin_le_one _))
  exact h.csSup_eq

theorem bounded_tide (t : ℝ) :
    BddAbove ((fun x => |W.tideMass t x|) '' Icc 0 π) := by
  have h : Continuous (W.tideMass t) := by
    unfold tideMass
    apply Continuous.div
    · fun_prop
    · unfold lapse; fun_prop
    exact fun x => (mul_pos W.grav (W.lapse_pos t x)).ne'
  exact (isCompact_Icc.image h.abs).bddAbove

theorem zero_tide : maximum (W.tideMass 0) = 0 := by
  have hz (x : ℝ) : W.tideMass 0 x = 0 := by simp [tideMass,b]
  have h : IsGreatest ((fun x => |W.tideMass 0 x|) '' Icc 0 π) 0 := by
    refine ⟨⟨0,⟨le_rfl,pi_pos.le⟩,by simp only [hz,abs_zero]⟩,?_⟩
    rintro _ ⟨x,_,rfl⟩
    simp only [hz,abs_zero,le_refl]
  exact h.csSup_eq

theorem later_tide : 0 < maximum (W.tideMass W.a) := by
  have ha := W.size
  have hg := W.grav
  have hb : 0 < W.b W.a := by
    rw [b,div_self ha.ne',Real.tanh_eq_sinh_div_cosh]
    exact mul_pos W.positive (div_pos (sinh_pos_iff.mpr one_pos) (cosh_pos _))
  have hx : π/3 ∈ Ioo (0:ℝ) π := ⟨by positivity,by linarith [pi_pos]⟩
  have hp : W.tideMass W.a (π/3) ≠ 0 := by
    have hs := sin_pos_of_mem_Ioo hx
    have hn := W.lapse_pos W.a (π/3)
    rw [tideMass,cos_pi_div_three]
    exact div_ne_zero (mul_ne_zero (mul_ne_zero (neg_ne_zero.mpr ha.ne')
      (mul_ne_zero hb.ne' (by norm_num))) (pow_ne_zero _ hs.ne')) (mul_pos hg hn).ne'
  exact (abs_pos.mpr hp).trans_le
    (le_csSup (W.bounded_tide W.a) ⟨π/3,Ioo_subset_Icc_self hx,rfl⟩)

def trialAt (t s χ c d : ℝ) :=
  let K := JetPlanes (W.jet t χ c d)
  meter (Spatial.symmetric s K) (Spatial.ordered s K)

theorem fixed_trials (t u s χ c d e f : ℝ) (hs : sin χ ≠ 0) :
    info (W.trialAt t s χ c d) = info (W.trialAt u s χ e f) := by
  obtain ⟨h₁,h₂,_⟩ := W.form t χ c d hs
  obtain ⟨h₃,h₄,_⟩ := W.form u χ e f hs
  simp only [trialAt,planes_eq,h₁,h₂,h₃,h₄]

/-- Same space, same angular information, unequal positive readouts. -/
theorem static_choice :
    W.model ∧
    (∀ t u s χ c d e f, sin χ ≠ 0 →
      info (W.trialAt t s χ c d) = info (W.trialAt u s χ e f)) ∧
    maximum W.spaceMass = W.a/(2*W.G) ∧
    0 < W.mix 0 ∧ W.mix 0 < W.mix W.a := by
  refine ⟨W.countermodel,W.fixed_trials,W.space_peak,?_⟩
  have ha := W.size
  have hg := W.grav
  rw [mix,mix,W.zero_tide,W.space_peak]
  exact ⟨by positivity,by linarith [W.later_tide]⟩

end Closed.World

end SymmetryOrder.Radial
