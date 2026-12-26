import SymmetryOrder.Gravity.Calibration

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Radial.Slice

/-!
# Theorem 4 stated with angular signals and independently calibrated instruments

A slice supplies a radial metric on the regular increasing-radius branch.
The function J supplies the remaining frame coefficients. The value of a
large-scale detector is computed by normalized angular averaging, without
reading off a mass parameter. All limits allow the value +∞.
-/

open Real Frame Frame.Axis
variable {G : ℝ} (S : Slice G)

def weightedSymmetry (J : ℝ → Jet) (s : ℝ) :=
  integralPlus fun x => 4*π/(3*s^3)*(S.q x*(S.q x)⁻¹)*
    Spatial.symmetric s (JetPlanes (S.frameAt J x))

def calibrated (A : Gauge G) (x : ℝ) := A.F (radius x) (S.cluster.spinSq x)

theorem normal_equation (J : ℝ → Jet) (x : ℝ) :
    (S.frameAt J x).ein time time = 8*π*G*S.density x := by
  have hg := S.grav
  rw [Jet.einstein]
  simp only [S.frame_kt,S.frame_kr,density]
  field_simp

lemma symmetry_cluster (J : ℝ → Jet) : S.symmetry J = S.cluster.DS := by
  funext s
  rw [symmetry_eq]
  unfold spectrum Cluster.DS
  apply integralPlus_congr
  intro x hx
  dsimp only
  rw [S.isotropic_eq,Cluster.weight,S.q_eq hx]

lemma order_cluster (J : ℝ → Jet) : S.order J = S.cluster.DO := by
  funext s
  rw [order_eq]
  unfold spectrum Cluster.DO
  apply integralPlus_congr
  intro x hx
  dsimp only
  rw [S.anisotropic_eq hx,Cluster.weight,S.q_eq hx]

lemma weighted_cluster (J : ℝ → Jet) : S.weightedSymmetry J = S.cluster.weighted := by
  funext s
  unfold weightedSymmetry Cluster.weighted spectrum
  apply integralPlus_congr
  intro x hx
  dsimp only
  rw [(S.angular J s x).1,S.isotropic_eq,Cluster.weight,S.q_eq hx]

lemma calibrated_limit (A : Gauge G) :
    Tendsto (fun x => ENNReal.ofReal (S.calibrated A x)) atTop (𝓝 S.gravitating) := by
  rw [S.energy_identity]
  apply S.cluster.spin_limit.congr'
  filter_upwards [eventually_gt_atTop (0:ℝ)] with x hx
  rw [calibrated,A.calibrated S.cluster hx,S.cluster.spin_is_mass hx]

/-- A positive-mass sphere admits a nonzero-speed circular orbit in
every frame satisfying the radial field equation. -/
theorem free_orbit (A : Gauge G) {x : ℝ} (hx : 0 < x) (hm : 0 < S.enclosed x)
    (J : ℝ → Jet) (hpr : (S.frameAt J x).ein ray ray = 0) :
    ∃ γ v : ℝ, 0 < γ ∧ 0 < v ∧ v^2 < 1/4 ∧ γ^2*(1-v^2) = 1 ∧
      (S.frameAt J x).acceleration γ v = 0 ∧
      A.F (radius x) (((S.frameAt J x).coupling γ v/(γ*v/radius x))^2) = S.enclosed x := by
  let D := S.cluster
  let K := S.frameAt J x
  have hr := radius_pos hx
  have hh : K.h = D.q x / radius x := by rw [show D = S.cluster from rfl,S.q_eq hx]; rfl
  have hk : K.kt = D.curvature x := (S.frame_kt J x).trans (S.tangent_eq hx)
  have hp : 0 < K.h := hh ▸ div_pos (D.q_pos hx) hr
  have hs := (D.pressureless hx hh hk hpr).2
  have hz : 0 < D.u x := div_pos (mul_pos S.grav hm) hr
  have hb := D.u_lt hx
  have hv : 0 < D.speedSq x := div_pos hz (by linarith)
  have hv' := (D.speed_bounds hx).2
  have hl : 0 < 1-D.speedSq x := by linarith
  let v := √(D.speedSq x)
  let γ := (√(1-D.speedSq x))⁻¹
  have hg : 0 < γ := by unfold γ; positivity
  have h0 : 0 < v := Real.sqrt_pos.mpr hv
  have he : v^2 = D.speedSq x := Real.sq_sqrt hv.le
  have hn : γ^2*(1-v^2) = 1 := by
    rw [he,show γ = _ from rfl,inv_pow,Real.sq_sqrt hl.le,inv_mul_cancel₀ hl.ne']
  have hf : K.acceleration γ v = 0 := by
    rw [Jet.geodesic,he,← hs,div_mul_cancel₀ _ hp.ne',sub_self,mul_zero]
  exact ⟨γ,v,hg,h0,he.trans_lt hv',hn,hf,A.orbit_readout D hx hg h0.ne' hh hk hpr hf hn⟩

theorem eq24 (A : Gauge G) (J : ℝ → Jet) :
    Tendsto (fun x => ENNReal.ofReal (S.calibrated A x)) atTop (𝓝 S.gravitating) ∧
    ENNReal.ofReal (3/(2*π^2*G))*linearIntegral (S.weightedSymmetry J) = S.gravitating ∧
    Tendsto (estimate G (S.order J)) atTop (𝓝 S.gravitating) ∧
    Tendsto (estimate G (S.information J)) atTop (𝓝 S.gravitating) ∧
    S.gravitating + S.binding = S.properMatter := by
  refine ⟨S.calibrated_limit A,?_,?_,?_,S.proper_split⟩
  · rw [weighted_cluster,energy_identity]
    exact S.cluster.weighted_recovery
  · rw [order_cluster,energy_identity]
    exact S.cluster.recover_order
  · rw [information_eq]
    exact S.measured_limit

theorem eq25 (J : ℝ → Jet) :
    (S.gravitating ≠ ∞ ↔ linearIntegral (S.symmetry J) ≠ ∞) ∧
    (S.gravitating ≠ ∞ ↔ Cluster.tailBound (S.order J)) ∧
    (S.gravitating ≠ ∞ ↔ Cluster.tailBound (S.information J)) := by
  rw [symmetry_cluster,order_cluster,information_eq,funext S.measured_eq,energy_identity]
  exact S.cluster.finiteness_tests

theorem positive_iff (J : ℝ → Jet) :
    0 < S.gravitating ↔ ∃ s > 0, S.information J s ≠ 0 := by
  rw [information_eq,funext S.measured_eq,energy_identity]
  constructor
  · intro h
    by_contra! hz
    have hl : Tendsto (estimate G S.cluster.total) atTop (𝓝 0) := by
      apply tendsto_const_nhds.congr'
      filter_upwards [eventually_gt_atTop (0:ℝ)] with s hs
      rw [estimate,hz s hs,mul_zero,mul_zero]
    exact h.ne (tendsto_nhds_unique hl S.cluster.recover)
  · rintro ⟨s,_,hs⟩
    obtain ⟨x,hx,hm⟩ := S.cluster.detectable hs
    exact S.cluster.energy_pos hx hm

end Radial.Slice

end SymmetryOrder

end
