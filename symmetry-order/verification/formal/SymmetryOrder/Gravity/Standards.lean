import SymmetryOrder.Gravity.Steps

noncomputable section

open Filter Set MeasureTheory Real
open scoped Topology ENNReal NNReal

namespace SymmetryOrder.Radial

/-!
# Independent calibration by arbitrarily dilute hollow standards (§13)

The laboratory parameter L indexes different solutions. We can vary it
at fixed M because the full family is constructed here. This is not a
trajectory with a postulated constant energy.
-/

namespace Standards
open Shell

structure Lab where
  G : ℝ
  M : ℝ
  grav : 0 < G
  mass : 0 < M

namespace Lab
variable (D : Lab)

/-- For every L ≥ 6GM+1 the inner and outer radii are L and 2L. -/
def inner (L : ℝ) := max (6*D.G*D.M+1) L
def shape (L x : ℝ) := step (D.inner L ^ 3) (7*D.inner L^3) x
def m (L x : ℝ) := D.M * D.shape L x
def small (L : ℝ) := D.G * D.M / D.inner L
def upper (L : ℝ) := (√(1-2*D.small L))⁻¹

lemma inner_gt (L : ℝ) : 6*D.G*D.M < D.inner L :=
  (lt_add_one _).trans_le (le_max_left _ _)
lemma inner_pos (L : ℝ) : 0 < D.inner L :=
  lt_trans (by have := D.grav;have := D.mass;positivity) (D.inner_gt L)
lemma small_pos (L : ℝ) : 0 < D.small L := div_pos (mul_pos D.grav D.mass) (D.inner_pos L)
lemma small_lt (L : ℝ) : D.small L < 1/6 :=
  (div_lt_iff₀ (D.inner_pos L)).mpr (by linarith [D.inner_gt L])

theorem smooth_profile (L : ℝ) : ContDiff ℝ smooth (D.m L) :=
  contDiff_const.mul (step_cd _ _)

lemma inside {x L : ℝ} (h : x ≤ D.inner L^3) : D.m L x = 0 := by
  have := D.inner_pos L
  rw [m,shape,step_from (by positivity) h,mul_zero]

lemma outside {x L : ℝ} (h : (2*D.inner L)^3 ≤ x) : D.m L x = D.M := by
  have := D.inner_pos L
  rw [m,shape,step_to (by positivity) (by linarith),mul_one]

theorem compactness {x L : ℝ} (hx : 0 < x) : D.G*D.m L x / radius x ≤ D.small L := by
  rcases le_total x (D.inner L^3) with hi|ho
  · rw [D.inside hi,mul_zero,zero_div]
    exact (D.small_pos _).le
  have hl := D.inner_pos L
  have he : D.inner L ≤ radius x :=
    (show Odd 3 by decide).strictMono_pow.le_iff_le.mp ((radius_cube hx.le).symm ▸ ho)
  have hm : D.m L x ≤ D.M :=
    mul_le_of_le_one_right D.mass.le (step_between _ _ _).2
  exact div_le_div₀ (mul_pos D.grav D.mass).le
    (mul_le_mul_of_nonneg_left hm D.grav.le) hl he

def body (L : ℝ) : Cluster D.G where
  grav := D.grav
  m := D.m L
  p := deriv (D.m L)
  center := D.inside (by have := D.inner_pos L;positivity)
  cm := (D.smooth_profile L).continuous.continuousOn
  cp := ((D.smooth_profile L).continuous_deriv smooth_one).continuousOn
  deriv := fun x _ => ((D.smooth_profile L).differentiable smooth_one x).hasDerivAt
  density := fun _ _ => Monotone.deriv_nonneg (show Monotone (D.m L) from
    fun _ _ h => mul_le_mul_of_nonneg_left
      (step_mono _ (by have := D.inner_pos L; positivity) h) D.mass.le)
  weak := fun _ hx => (D.compactness (L := L) hx).trans_lt (D.small_lt L)

theorem body_mass (L : ℝ) : (D.body L).energy = ENNReal.ofReal D.M := by
  apply (D.body L).energy_of_limit
  apply tendsto_const_nhds.congr'
  filter_upwards [eventually_ge_atTop ((2*D.inner L)^3)] with x hx using (D.outside hx).symm

theorem body_speed {x : ℝ} (L : ℝ) (hx : 0 < x) :
    (D.body L).speedSq x ≤ 2*D.small L := by
  have hh : (D.body L).u x ≤ D.small L := D.compactness hx
  have ht := D.small_lt L
  rw [Cluster.speedSq,div_le_iff₀ (by linarith : 0 < 1-2*(D.body L).u x)]
  nlinarith [mul_le_mul_of_nonneg_left hh (D.small_pos L).le,
    mul_le_mul_of_nonneg_left ht.le (D.small_pos L).le]

def matter (L : ℝ) := integralPlus (fun x => (D.body L).weight x*(D.body L).p x)
def labEnergy (L : ℝ) := (D.matter L).toReal

theorem sandwich (L : ℝ) :
    D.M ≤ D.labEnergy L ∧ D.labEnergy L ≤ D.upper L * D.M := by
  have lower : ENNReal.ofReal D.M ≤ D.matter L := by
    rw [← D.body_mass L, ← (D.body L).mass_integral]
    exact integralPlus_mono fun x hx =>
      le_mul_of_one_le_left ((D.body L).density x hx) ((D.body L).w_lo hx)
  have hs : 0 < 1-2*D.small L := by linarith [D.small_lt L]
  have hu : 0 < D.upper L := inv_pos.mpr (Real.sqrt_pos.mpr hs)
  have upper : D.matter L ≤ ENNReal.ofReal (D.upper L * D.M) := by
    rw [ENNReal.ofReal_mul hu.le,← D.body_mass L,← (D.body L).mass_integral,
      ← integralPlus_const (f := fun x => D.upper L*(D.body L).p x) hu.le (fun _ _ => rfl)]
    apply integralPlus_mono
    intro x hx
    apply mul_le_mul_of_nonneg_right _ ((D.body L).density x hx)
    apply (inv_le_inv₀ ((D.body L).q_pos hx) (Real.sqrt_pos.mpr hs)).mpr
    apply Real.sqrt_le_sqrt
    have hu : (D.body L).u x ≤ D.small L := D.compactness hx
    linarith
  have ht := (lt_of_le_of_lt upper ENNReal.ofReal_lt_top).ne
  exact ⟨by simpa [labEnergy,ENNReal.toReal_ofReal D.mass.le] using ENNReal.toReal_mono ht lower,
    by simpa [labEnergy,ENNReal.toReal_ofReal (mul_pos hu D.mass).le] using
      ENNReal.toReal_mono ENNReal.ofReal_ne_top upper⟩

theorem dilute : Tendsto D.small atTop (𝓝 0) := by
  have hi : Tendsto D.inner atTop atTop :=
    tendsto_atTop_mono (fun x => le_max_right _ x) tendsto_id
  exact tendsto_const_nhds.div_atTop hi

theorem calibration_limit : Tendsto D.labEnergy atTop (𝓝 D.M) := by
  have hl : Tendsto D.upper atTop (𝓝 1) := by
    have ht : Tendsto (fun L => 1-2*D.small L) atTop (𝓝 1) := by
      simpa using (tendsto_const_nhds (x := (1:ℝ))).sub (D.dilute.const_mul 2)
    simpa [upper] using (Real.continuous_sqrt.continuousAt.tendsto.comp ht).inv₀
      (by simp : √(1:ℝ) ≠ 0)
  have hw := hl.mul_const D.M
  rw [one_mul] at hw
  exact tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hw
    (fun L => (D.sandwich L).1) (fun L => (D.sandwich L).2)

/-- The two independent requirements in §13.1: a common value on
vacuum orbits and comparison with local inertial energies. -/
theorem unique (F : ℝ → ℝ → ℝ)
    (orbit : ∀ r t, 6*D.G*D.M < r → 6*D.G*D.M < t →
      F r (1-3*D.G*D.M/r) = F t (1-3*D.G*D.M/t))
    (weak : Tendsto (fun L => F (3*D.inner L) (1-3*D.G*D.M/(3*D.inner L)) /
        D.labEnergy L) atTop (𝓝 1))
    {r : ℝ} (hr : 6*D.G*D.M < r) :
    F r (1-3*D.G*D.M/r) = D.M := by
  have h := weak.mul D.calibration_limit
  rw [one_mul] at h
  apply tendsto_nhds_unique (tendsto_const_nhds (f := atTop (α := ℝ)))
  apply h.congr
  intro L
  have he := D.mass.trans_le (D.sandwich L).1
  rw [div_mul_cancel₀ _ he.ne']
  exact orbit _ _ (by linarith [D.inner_gt L,D.inner_pos L]) hr

end Lab

theorem zero_point {f : ℝ → ℝ} (hc : ContinuousAt f 0)
    (h : ∀ x > 0, f x = x) : f 0 = 0 := by
  apply tendsto_nhds_unique (hc.continuousWithinAt (s := Ioi 0))
  exact (show Tendsto id (𝓝[>] (0:ℝ)) (𝓝 0) from nhdsWithin_le_nhds).congr'
    (eventually_mem_nhdsWithin.mono (fun x hx => (h x hx).symm))

end Standards

end SymmetryOrder.Radial

end
