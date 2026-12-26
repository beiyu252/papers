import SymmetryOrder.Gravity.ConservedSignal

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Radial

/-!
# Spatial rigidity in the comoving chart, without a stationary-clock hypothesis

On the increasing branch the angular metric coefficient is r² in proper
distance. We differentiate its positive square root to get q. The lapse
statement is separate: it also uses zero radial pressure and a fixed clock
at the regular centre. It is not an input to energy recovery.
-/

open Real Frame Frame.Axis
variable {G : ℝ} {T : Type*}

namespace Data
variable (D : Data G)

theorem radius_unique {U : Data G} (fixed : ∀ ξ > 0, D.r ξ^2 = U.r ξ^2) :
    ∀ ξ > 0, D.r ξ = U.r ξ := by
  intro ξ hξ
  nlinarith [fixed ξ hξ,D.r_pos hξ,U.r_pos hξ]

theorem fixed_q {U : Data G} (fixed : ∀ ξ > 0, D.r ξ^2 = U.r ξ^2) :
    ∀ z > 0, D.q z = U.q z := by
  intro z hz
  obtain ⟨ξ,hξ,rfl⟩ := (show z ∈ D.x '' Ioi 0 by rw [D.coordinate.1]; exact hz)
  have he : D.r =ᶠ[𝓝 ξ] U.r :=
    (lt_mem_nhds (show 0 < ξ from hξ)).mono (fun s hs => D.radius_unique fixed s hs)
  have h : 0 ≤ ξ := (show 0 < ξ from hξ).le
  have hd := ((D.proper_deriv h).congr_of_eventuallyEq he.symm).unique (U.proper_deriv h)
  rwa [show U.x ξ = D.x ξ by rw [x,x,he.self_of_nhds]] at hd

/-- The radial Einstein equation determines the radial log-lapse
derivative at each station. Only the other derivatives are free. -/
theorem acceleration_eq {z : ℝ} (hz : 0 < z) :
    (D.J z).a = (1-D.q z^2)/(2*radius z*D.q z) := by
  have he := D.radial z hz
  rw [Jet.einstein] at he
  simp only [Jet.kt,localFrame] at he
  have hr := radius_pos hz
  have hq := D.increasing z hz
  field_simp at he ⊢
  linarith

end Data

namespace Operational

variable (D : T → Data G) (t₀ : T)

def fixedSpace := ∀ t ξ, 0 < ξ → (D t).r ξ^2 = (D t₀).r ξ^2

theorem fixed_signal (fixed : fixedSpace D t₀) :
    ∀ t s, 0 < s → (D t).signalNorm s = (D t₀).signalNorm s := by
  intro t s hs
  rw [(D t).norm_eq_sum hs,(D t₀).norm_eq_sum hs]
  exact static D t₀ (fun u => (D u).fixed_q (fixed u)) t s hs

theorem fixed_energy (fixed : fixedSpace D t₀) :
    (∀ t, (D t).energy = (D t₀).energy ∧
      (D t₀).energy + (D t).correction = (D t).inertia) ∧
    (∃! M : ℝ≥0∞, ∀ t, (D t).assigned M) ∧
    ((∃! M : ℝ, 0 < M ∧ ∀ t, (D t).assigned (ENNReal.ofReal M)) ↔
      Cluster.tailBound (D t₀).signalNorm ∧ ∃ s > 0, (D t₀).signalNorm s ≠ 0) := by
  have h := fixed_signal D t₀ fixed
  have he := from_signal D t₀ (fun t => (eventually_gt_atTop (0:ℝ)).mono (fun s hs => h t s hs))
  exact ⟨he.1,he.2,signal_criterion D t₀ h⟩

theorem lapse_fixed (fixed : fixedSpace D t₀) (N : T → ℝ → ℝ)
    (center : ∀ t, N t 0 = 1) (pos : ∀ t ξ, 0 ≤ ξ → 0 < N t ξ)
    (reg : ∀ t, ContinuousOn (N t) (Ici 0))
    (accel : ∀ t ξ, 0 < ξ → HasDerivAt (fun y => log (N t y)) ((D t).J ((D t).x ξ)).a ξ)
    (t : T) {ξ : ℝ} (hξ : 0 ≤ ξ) : N t ξ = N t₀ ξ := by
  let rate := fun y => ((D t₀).J ((D t₀).x y)).a
  have hd (u : T) (y : ℝ) (hy : 0 < y) :
      HasDerivAt (fun z => log (N u z)) (rate y) y := by
    refine (accel u y hy).congr_deriv ?_
    rw [(D u).acceleration_eq ((D u).x_pos hy),
      (D u).fixed_q (fixed u) _ ((D u).x_pos hy)]
    have he : (D u).x y = (D t₀).x y := by
      rw [Data.x,Data.x,(D u).radius_unique (fixed u) y hy]
    rw [he,← (D t₀).acceleration_eq ((D t₀).x_pos hy)]
  have h := center_clock (fun u y => log (N u y)) rate (by simp [center])
    (fun u => (reg u).log fun z hz => (pos u z hz).ne') hd t t₀ hξ
  exact Real.log_injOn_pos (pos t ξ hξ) (pos t₀ ξ hξ) h

end Operational

end Radial

end SymmetryOrder

end
