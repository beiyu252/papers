import SymmetryOrder.Reaction.Occupation

noncomputable section

open Real Set

namespace SymmetryOrder.Reaction.Spectrum.Radius

open Closed

/-!
# The full field, pressure and nontrivial stress tests

All four frame directions are checked. The apparatus has a
strictly positive density, nonzero variance and nonzero torque.
The pressure satisfies a stronger bound than the dominant one.
-/

variable {J : Set ℝ} {j : Bool} (P : Radius j J) {t : ℝ}

def probe (t : ℝ) := density (curve j) (P.a t)
def force (t : ℝ) := stress (curve j) (P.a t)
def acceleration (t : ℝ) := deriv (speed j) (P.a t)*speed j (P.a t)

theorem accel (ht : t ∈ J) :
    HasDerivAt P.path.v (P.acceleration t) t :=
  ((smooth_speed j).differentiable (by simp) (P.a t)).hasDerivAt.comp t (P.move t ht)

theorem field (ht : t ∈ J) :
    let ρ := (P.probe t).mean (P.live t)
    let w := (P.force t).mean (P.live t)
    atJet (P.a t) (speed j (P.a t)) (P.acceleration t) =
      Directional.Berger.diagonal ρ w w :=
  P.path.einstein ht ((smooth_curve j).differentiable (by simp) _)
    (P.accel ht) (running _ _).ne'

theorem active (ht : t ∈ J) :
    let ρ := (P.probe t).mean (P.live t)
    let w := (P.force t).mean (P.live t)
    0 < ρ ∧ -ρ/3 ≤ w ∧ w < 0 ∧
    0 < (P.probe t).dispersion (P.live t) ∧ deriv P.live t ≠ 0 := by
  obtain ⟨h,k⟩ := pressure j (P.size t ht) (P.pure t).le
  have p := (level j (P.size t ht)).1
  have q := P.size t ht
  have v := vol
  refine ⟨?_,h,k,?_,?_⟩
  · change 0 < (density _ _).mean _
    rw [← P.matter ht]
    positivity
  · rw [probe,density,live,spin_noise]
    exact mul_pos (by positivity) (by norm_num)
  · rw [(P.spinD ht).deriv]
    exact spin_changes (u := √7/4) (w := V*curve j (P.a t))
      (by positivity) (by positivity) _ _

theorem calibrated (ht : t ∈ J) {G k : ℝ} (g : 8*π*G = 1) (hk : 0 ≤ k) :
    P.path.totalValue G k t = V*curve j (P.a t)*(15/4) := by
  rw [(P.path.comparison g hk ht).1,(values _ _ _).2.2]
  change V*curve j (P.a t)*(3+3/4) = _
  ring

end SymmetryOrder.Reaction.Spectrum.Radius
