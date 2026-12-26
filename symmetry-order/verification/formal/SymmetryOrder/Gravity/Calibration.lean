import SymmetryOrder.Gravity.Angular

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Radial

/-!
# Uniqueness and existence of the orbit calibration on its physical domain

The argument takes the instrument rule as an unknown function of area
radius and squared spin ratio. Only comparisons of independently built
standards, orbit independence, and continuity at the flat datum are used.
-/

open Real Standards Frame Frame.Axis

structure Gauge (G : ℝ) where
  F : ℝ → ℝ → ℝ
  orbit : ∀ m r t : ℝ, 0 < m → 6*G*m < r → 6*G*m < t →
    F r (1-3*G*m/r) = F t (1-3*G*m/t)
  weak : ∀ D : Lab, D.G = G →
    Tendsto (fun L => F (3*D.inner L) ((D.body L).spinSq ((3*D.inner L)^3)) /
      D.labEnergy L) atTop (𝓝 1)
  flat : ∀ r : ℝ, 0 < r → ContinuousAt (F r) 1

namespace Gauge
variable {G : ℝ}

def standard (hg : 0 < G) : Gauge G where
  F r w := r/(3*G)*(1-w)
  orbit := by
    intro m r t hm hr ht
    have hr' : 0 < r := lt_trans (by positivity) hr
    have ht' : 0 < t := lt_trans (by positivity) ht
    field_simp
    ring
  weak := by
    intro D hD
    have hM := D.mass
    have h (L : ℝ) : 3*D.inner L/(3*G)*(1-(D.body L).spinSq ((3*D.inner L)^3)) = D.M := by
      rw [D.exterior_spin,hD]
      have := D.inner_pos L
      field_simp
      ring
    simp_rw [h]
    simpa [hM.ne'] using (tendsto_const_nhds (x := D.M)).div D.calibration_limit hM.ne'
  flat := fun _ _ => by fun_prop

variable (A : Gauge G)

theorem positive (hg : 0 < G) {m r : ℝ} (hm : 0 < m) (hr : 6*G*m < r) :
    A.F r (1-3*G*m/r) = m := by
  let D : Lab := ⟨G,m,hg,hm⟩
  have hw := A.weak D rfl
  simp_rw [D.exterior_spin] at hw
  exact D.unique A.F (fun u v => A.orbit m u v hm) hw hr

theorem zero (hg : 0 < G) {r : ℝ} (hr : 0 < r) : A.F r 1 = 0 := by
  have ht : Tendsto (fun m : ℝ => 1-3*G*m/r) (𝓝[>] (0:ℝ)) (𝓝 1) := by
    have hc : Continuous (fun m : ℝ => 1-3*G*m/r) := by fun_prop
    simpa only [mul_zero,zero_div,sub_zero] using
      (hc.continuousAt (x := (0:ℝ))).continuousWithinAt (s := Ioi 0) |>.tendsto
  apply tendsto_nhds_unique ((A.flat r hr).tendsto.comp ht)
  have idlim : Tendsto id (𝓝[>] (0:ℝ)) (𝓝 0) := nhdsWithin_le_nhds
  apply idlim.congr'
  filter_upwards [Ioo_mem_nhdsGT (show 0 < r/(6*G) by positivity)] with m hm
  exact (A.positive hg hm.1 (by rw [mul_comm]; exact (lt_div_iff₀ (by positivity)).mp hm.2)).symm

theorem calibrated (C : Cluster G) {x : ℝ} (hx : 0 < x) :
    A.F (radius x) (C.spinSq x) = C.m x := by
  have hr := radius_pos hx
  have hc : 6*G*C.m x < radius x := by
    have h := C.u_lt hx
    rw [Cluster.u,div_lt_iff₀ hr] at h
    linarith
  rw [C.spin_law hx,Cluster.u]
  rcases (C.mass_nn hx.le).eq_or_lt with h|h
  · rw [← h,mul_zero,zero_div,mul_zero,sub_zero,A.zero C.grav hr]
  · rw [← mul_div_assoc,← mul_assoc]
    exact A.positive C.grav h hc

theorem orbit_readout (C : Cluster G) {x γ v : ℝ} {J : Jet}
    (hx : 0 < x) (hg : 0 < γ) (hv : v ≠ 0) (hh : J.h = C.q x / radius x)
    (hk : J.kt = C.curvature x) (hpr : J.ein ray ray = 0)
    (free : J.acceleration γ v = 0) (norm : γ^2*(1-v^2) = 1) :
    A.F (radius x) ((J.coupling γ v/(γ*v/radius x))^2) = C.m x := by
  have he := C.gyro_mass hx hg hv hh hk hpr free norm
  have h' := C.spin_is_mass hx
  rw [Cluster.spinMass] at h'
  have hn : radius x / (3*G) ≠ 0 := (div_pos (radius_pos hx) (mul_pos (by norm_num) C.grav)).ne'
  have he' := sub_right_inj.mp (mul_left_cancel₀ hn (he.trans h'.symm))
  rw [he',A.calibrated C hx]

end Gauge

end Radial

end SymmetryOrder

end
