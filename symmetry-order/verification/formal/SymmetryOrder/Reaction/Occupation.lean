import SymmetryOrder.Reaction.Divergence

noncomputable section

open Real Set Topology Filter
open scoped ContDiff

namespace SymmetryOrder.Reaction.Spectrum.Radius

open Closed

/-!
# A precessing pure probe occupies both spin levels

Use a fixed transverse amplitude and longitudinal component.
The scale drives the phase while the longitudinal component
sources the radius equation. No time-dependent input is added.
-/

variable {J : Set ℝ} {j : Bool} (P : Radius j J) {t : ℝ}

def freq (t : ℝ) := 2*(V*curve j (P.a t))
def angle (t : ℝ) := ∫ x in (0:ℝ)..t, P.freq x
def live (t : ℝ) := circle (√7/4) (3/4) (P.angle t)

theorem smooth_frequency : ContDiffOn ℝ ∞ P.freq J :=
  contDiffOn_const.mul (contDiffOn_const.mul ((smooth_curve j).comp_contDiffOn P.smooth))

theorem angleD (ht : t ∈ J) :
    HasDerivAt P.angle (2*(V*curve j (P.a t))) t := by
  have d := P.smooth_frequency.continuousOn
  have w := d.mono (P.interval.ordConnected.uIcc_subset P.zero ht)
  exact intervalIntegral.integral_hasDerivAt_right w.intervalIntegrable
    (d.stronglyMeasurableAtFilter P.op _ ht) (d.continuousAt (P.op.mem_nhds ht))

theorem smooth_angle : ContDiffOn ℝ ∞ P.angle J := by
  rw [contDiffOn_infty_iff_deriv_of_isOpen P.op]
  exact ⟨fun _ h => (P.angleD h).differentiableAt.differentiableWithinAt,
    P.smooth_frequency.congr (fun t ht => (P.angleD ht).deriv)⟩

theorem pure (t : ℝ) : norm2 (P.live t) = 1 := by
  rw [live,spin_size,div_pow,sq_sqrt (by norm_num : (0:ℝ) ≤ 7)]
  norm_num

theorem spinD (ht : t ∈ J) :
    HasDerivAt P.live (turn (generator (curve j) (P.a t)).v (P.live t)) t :=
  precess _ _ (P.angleD ht)

theorem matter (ht : t ∈ J) :
    3*(1+(speed j (P.a t))^2)/(P.a t)^2 =
      (density (curve j) (P.a t)).mean (P.live t) := by
  rw [(values _ _ _).1]
  have h := (P.size t ht).ne'
  have r : (P.live t).2.2 = 3/4 := rfl
  rw [r]
  field_simp
  linarith [square j (P.a t)]

def path : Path (curve j) J where
  a := P.a
  v := speed j ∘ P.a
  r := P.live
  port := 0
  op := P.op
  interval := P.interval
  size := P.size
  levels _ ht := level j (P.size _ ht)
  kin := P.move
  spin t ht := by simpa only [Pi.zero_apply,add_zero] using P.spinD ht
  isolated _ _ := rfl
  entry := ⟨0,P.zero,(P.pure 0).le⟩
  normal _ ht := P.matter ht

theorem measured (ht : t ∈ J) (x l b : ℝ) :
    P.path.measured t ht x l b = 7/32 := by
  rw [Path.measured,sum,mixed]
  change ((√7/4*cos (P.angle t))^2+(√7/4*sin (P.angle t))^2)/2 = _
  rw [mul_pow,mul_pow,div_pow,sq_sqrt (by norm_num : (0:ℝ) ≤ 7)]
  linear_combination 7/32 * Real.sin_sq_add_cos_sq (P.angle t)

end SymmetryOrder.Reaction.Spectrum.Radius
