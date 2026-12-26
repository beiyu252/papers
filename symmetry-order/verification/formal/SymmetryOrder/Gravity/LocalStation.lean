import SymmetryOrder.Gravity.ProperVolume
import SymmetryOrder.Gravity.ParallelSpin

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Radial.Data

/-!
# Local stations without an assumed energy readout

Use the actual equatorial jet. The first branch is spin transport,
the second uses two opposite velocities to cancel the mixed curvature.
In particular the second branch works in a flat region.
-/

open Real Frame Frame.Axis

variable {G : ℝ} (D : Data G)

/-- Suppress the polar cotangent term at θ = π/2. -/
def equator (ξ : ℝ) := {localFrame D.q D.dq D.J (D.x ξ) with c := 0}

def boost (ξ γ v : ℝ) : ℝ :=
  let K := D.equator ξ
  γ^2 * (K.R azi time time azi + v*(K.R azi pol time azi + K.R azi time pol azi) +
    v^2*K.R azi pol pol azi)

def relativeTide (ξ γ v : ℝ) :=
  let K := D.equator ξ
  infer (K.R azi time time azi) (D.boost ξ γ v) (D.boost ξ γ (-v)) γ v

def station (P : Apparatus G) (ξ l : ℝ) : Prop :=
  let K := D.equator ξ
  (∃ γ v, 0 < γ ∧ v ≠ 0 ∧ γ^2*(1-v^2) = 1 ∧
    (∀ k, K.connection γ v (U γ v) k = 0) ∧
    l = P.F (D.r ξ) ((K.coupling γ v/(γ*v/D.r ξ))^2)) ∨
  (∃ γ v, 0 < γ ∧ v ≠ 0 ∧ γ^2*(1-v^2) = 1 ∧
    l = D.r ξ^3 * D.relativeTide ξ γ v / (2*G))

lemma tide_value (ξ : ℝ) {γ v : ℝ} (hγ : γ ≠ 0) (hv : v ≠ 0) :
    D.relativeTide ξ γ v = (D.equator ξ).kt := by
  let K := D.equator ξ
  rw [relativeTide]
  have h : K.R azi pol pol azi = K.kt := by
    simp [Jet.R,Jet.direction,Jet.kt,Jet.gamma,sum4,Jet.bracket,Jet.dlog]
    ring
  exact (two_boosts (K.R azi time time azi)
    (K.R azi pol time azi + K.R azi time pol azi) _ hγ hv).trans h

lemma equatorial {ξ : ℝ} (hξ : 0 < ξ) :
    let K := D.equator ξ
    let C := D.spatial.cluster
    K.h = C.q (D.x ξ)/radius (D.x ξ) ∧
    K.kt = C.curvature (D.x ξ) ∧ K.ein ray ray = 0 := by
  have h := D.radial _ (D.x_pos hξ)
  refine ⟨?_,?_,?_⟩
  · rw [D.spatial.q_eq (D.x_pos hξ)];rfl
  · exact (D.spatial.frame_kt D.J _).trans (D.spatial.tangent_eq (D.x_pos hξ))
  · rw [Jet.einstein] at h ⊢
    exact h

theorem station_iff (P : Apparatus G) {ξ l : ℝ} (hξ : 0 < ξ) :
    D.station P ξ l ↔ l = D.spatial.enclosed (D.x ξ) := by
  let K := D.equator ξ
  have he : radius (D.x ξ) = D.r ξ := radius_of_cube (D.r_pos hξ).le
  have ht {γ v : ℝ} (hγ : γ ≠ 0) (hv : v ≠ 0) :
      D.r ξ^3 * D.relativeTide ξ γ v / (2*G) = D.spatial.enclosed (D.x ξ) := by
    rw [D.tide_value ξ hγ hv]
    exact (D.eq20 hξ).2.2.2.1.symm
  constructor
  · rintro (⟨γ,v,hγ,hv,hn,hc,rfl⟩|⟨γ,v,hγ,hv,_,rfl⟩)
    · have hf : K.acceleration γ v = 0 := by
        rw [Jet.geodesic]
        have h := hc ray
        simp only [Jet.connection,sum4,Jet.gamma,U] at h
        change γ^2*(K.a-v^2*K.h) = 0
        unfold K
        linarith
      obtain ⟨hh,hk,hp⟩ := D.equatorial hξ
      rw [← he]
      exact (P.gauge D.grav).orbit_readout D.spatial.cluster (D.x_pos hξ) hγ hv hh hk hp hf hn
    · exact ht hγ.ne' hv
  · rintro rfl
    exact .inr ⟨2,√3/2,by norm_num,by positivity,by
      rw [div_pow,Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 3)];norm_num,
      (ht (by norm_num) (by positivity)).symm⟩

theorem spinning (P : Apparatus G) {ξ : ℝ} (hξ : 0 < ξ)
    (hm : 0 < D.spatial.enclosed (D.x ξ)) :
    let K := D.equator ξ
    ∃ γ v, 0 < γ ∧ 0 < v ∧ v^2 < 1/4 ∧ γ^2*(1-v^2) = 1 ∧
      (∀ k, K.connection γ v (U γ v) k = 0) ∧
      (∀ τ k, HasDerivAt (fun t => K.spin γ v t k) (-K.connection γ v (K.spin γ v τ) k) τ) ∧
      P.F (D.r ξ) ((K.coupling γ v/(γ*v/D.r ξ))^2) = D.spatial.enclosed (D.x ξ) := by
  let K := D.equator ξ
  obtain ⟨γ,v,hγ,hv,hb,hn,hf,h⟩ := D.physical_orbit (P.gauge D.grav) (D.x_pos hξ) hm
  refine ⟨γ,v,hγ,hv,hb,hn,K.free_vector rfl hf,K.spin_parallel rfl hγ hn hf,?_⟩
  rw [show D.r ξ = radius (D.x ξ) from (radius_of_cube (D.r_pos hξ).le).symm]
  exact h

def tidalReadout (ξ : ℝ) := D.r ξ^3 * D.relativeTide ξ 2 (√3/2) / (2*G)

theorem station_exists (P : Apparatus G) (ξ : ℝ) :
    D.station P ξ (D.tidalReadout ξ) :=
  .inr ⟨2,√3/2,by norm_num,by positivity,by
    rw [div_pow,Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 3)];norm_num,rfl⟩

theorem station_limit (P : Apparatus G) {l : ℝ → ℝ}
    (hl : ∀ᶠ ξ in atTop, D.station P ξ (l ξ)) :
    Tendsto (fun ξ => ENNReal.ofReal (l ξ)) atTop (𝓝 D.energy) := by
  rw [D.energy_eq,D.massEnergy_eq,D.spatial.energy_identity]
  apply (D.spatial.cluster.spin_limit.comp D.x_infty).congr'
  filter_upwards [hl,eventually_gt_atTop (0:ℝ)] with ξ h hx
  rw [(D.station_iff P hx).mp h,Function.comp_apply,D.spatial.cluster.spin_is_mass (D.x_pos hx)]
  rfl

end Radial.Data

end SymmetryOrder

end
