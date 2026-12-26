import SymmetryOrder.Gravity.Orbit

noncomputable section

open Filter Set MeasureTheory Real
open scoped Topology ENNReal NNReal

namespace SymmetryOrder.Radial

/-!
# Radial field equations without a sign restriction on matter

Here r is the area radius and ξ is proper radial distance. The factor
q converts d/dr to d/dξ. The time-independent positive lapse obtained
by integrating the radial equation is one admissible solution. We do
not use its existence in the proof of energy recovery.
-/

namespace Field
open Frame Frame.Axis

structure Source where
  G : ℝ
  grav : 0 < G
  m : ℝ → ℝ
  p : ℝ → ℝ
  derivative : ∀ x > 0, HasDerivAt m (p x) x
  safe : ∀ x > 0, 0 < 1-2*(G*m x/radius x)

def ofCluster {G : ℝ} (D : Cluster G) : Source where
  G := G
  grav := D.grav
  m := D.m
  p := D.p
  derivative := D.deriv
  safe := fun _ h => by
    have hh := D.u_lt h
    unfold Cluster.u at hh
    linarith

namespace Source
variable (D : Source)

def u (r : ℝ) := D.G*D.m (r^3)/r
def q (r : ℝ) := √(1-2*D.u r)
def kt (r : ℝ) := 2*D.u r / r^2
def kr (r : ℝ) := 3*D.G*D.p (r^3)-D.u r/r^2
def accel (r : ℝ) := D.u r / (r*D.q r)
def rate (r : ℝ) := D.u r / (r*D.q r^2)
def clock (r : ℝ) := ∫ t in (0:ℝ)..r, D.rate t
def lapse (r : ℝ) := exp (D.clock r)
def density (r : ℝ) := 3*D.p (r^3)/(4*π)
def pt (r : ℝ) := D.density r * D.G*D.m (r^3)/(2*(r-2*D.G*D.m (r^3)))
def jet (r c : ℝ) : Jet :=
  ⟨D.accel r, D.q r/r, c, 0, D.q r * deriv D.accel r + D.accel r^2,
    D.q r * deriv D.q r / r, 1/r^2⟩

theorem radius_cube' {r : ℝ} (hr : 0 < r) : radius (r^3) = r :=
  (show Odd 3 by decide).pow_injective (radius_cube (pow_nonneg hr.le _))

lemma regular {r : ℝ} (hr : 0 < r) : 0 < 1-2*D.u r := by
  have h := D.safe _ (pow_pos hr 3)
  rw [radius_cube' hr] at h
  exact h
lemma q_pos {r : ℝ} (hr : 0 < r) : 0 < D.q r := Real.sqrt_pos.mpr (D.regular hr)
lemma q_sq {r : ℝ} (hr : 0 < r) : D.q r ^ 2 = 1-2*D.u r := Real.sq_sqrt (D.regular hr).le

theorem mass_d {r : ℝ} (hr : 0 < r) :
    HasDerivAt (fun t => D.m (t^3)) (3*r^2*D.p (r^3)) r := by
  have h := (D.derivative (r^3) (pow_pos hr 3)).comp r (h := fun y => y^3) ((hasDerivAt_id' r).pow 3)
  convert h using 1
  norm_num
  ring

theorem u_d {r : ℝ} (hr : 0 < r) : HasDerivAt D.u (r*D.kr r) r := by
  apply (((D.mass_d hr).const_mul D.G).div (hasDerivAt_id' r) hr.ne').congr_deriv
  unfold kr u
  field_simp

theorem q_d {r : ℝ} (hr : 0 < r) : HasDerivAt D.q (-(r*D.kr r)/D.q r) r := by
  apply ((((D.u_d hr).const_mul 2).const_sub 1).sqrt (D.regular hr).ne').congr_deriv
  unfold q
  ring

lemma accel_d {r : ℝ} (hr : 0 < r) :
    HasDerivAt D.accel
      ((r*D.kr r*(r*D.q r)-D.u r*(D.q r+r*(-(r*D.kr r)/D.q r)))/(r*D.q r)^2) r := by
  refine ((D.u_d hr).div ((hasDerivAt_id' r).mul (D.q_d hr))
    (mul_pos hr (D.q_pos hr)).ne').congr_deriv ?_
  simp

theorem normalized : D.lapse 0 = 1 ∧ ∀ r, 0 < D.lapse r :=
  ⟨by simp [lapse,clock],fun _ => Real.exp_pos _⟩

theorem radial_clock (hc : ContinuousOn D.rate (Ici 0)) {r : ℝ} (hr : 0 < r) :
    HasDerivAt (fun t => log (D.lapse t)) (D.accel r/D.q r) r := by
  simp only [lapse,Real.log_exp,accel]
  have h : HasDerivAt D.clock (D.rate r) r := by
    apply intervalIntegral.integral_hasDerivAt_right _ _ (hc.continuousAt (Ici_mem_nhds hr))
    · exact (hc.mono (by rw [uIcc_of_le hr.le]; exact Icc_subset_Ici_self)).intervalIntegrable
    · exact (hc.mono Ioi_subset_Ici_self).stronglyMeasurableAtFilter isOpen_Ioi r hr
  apply h.congr_deriv
  unfold rate
  ring

theorem controls {r : ℝ} (hr : 0 < r) (c : ℝ) :
    (D.jet r c).kt = D.kt r ∧ (D.jet r c).kr = D.kr r ∧
    (D.jet r c).a * (D.jet r c).h = D.u r/r^2 := by
  have := D.q_pos hr
  simp only [Jet.kt,Jet.kr,jet,(D.q_d hr).deriv,kt,accel,div_pow,D.q_sq hr]
  refine ⟨?_,?_,?_⟩ <;> field_simp
  ring

theorem components {r : ℝ} (hr : 0 < r) (c : ℝ) :
    let J := D.jet r c
    J.ein time time = 8*π*D.G*D.density r ∧ J.ein time ray = 0 ∧
    J.ein ray ray = 0 ∧ J.ein pol pol = 8*π*D.G*D.pt r ∧
    J.ein azi azi = 8*π*D.G*D.pt r := by
  have hg := D.grav
  have hq := D.q_pos hr
  obtain ⟨ht,hk,ha⟩ := D.controls hr c
  have h1 : D.pt r = D.density r * D.u r/(2*D.q r^2) := by
    rw [D.q_sq hr,pt,u]
    field_simp
  have h2 : (D.jet r c).ein azi azi = 8*π*D.G*D.pt r := by
    rw [Jet.einstein]
    simp only [ha,hk,h1,density]
    simp only [jet,(D.accel_d hr).deriv,accel]
    unfold kr
    field_simp
    ring
  refine ⟨?_,?_,?_,?_,h2⟩
  · rw [Jet.einstein]
    simp only [ht,hk,kt,kr,density]
    field_simp
    ring
  · exact (D.jet r c).einstein time ray
  · simp only [Jet.einstein,mul_assoc 2 (D.jet r c).a,ha,ht,kt]
    ring
  · simpa only [Jet.einstein] using h2

theorem signals {r : ℝ} (hr : 0 < r) :
    (D.kt r+2*D.kr r)/3 = 2*D.G*D.p (r^3) ∧
    D.kt r - 2*D.G*D.p (r^3) = √2*(√2*D.G*(D.m (r^3)/r^3-D.p (r^3))) ∧
    r^3 * D.kt r / (2*D.G) = D.m (r^3) := by
  have := D.grav
  unfold kt kr u
  rw [← mul_assoc,← mul_assoc,← sq,Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 2)]
  refine ⟨?_,?_,?_⟩ <;> field_simp
  ring

end Source
end Field

end SymmetryOrder.Radial

end
