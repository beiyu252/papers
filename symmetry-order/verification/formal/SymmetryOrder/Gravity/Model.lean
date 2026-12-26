import Mathlib.Analysis.SpecialFunctions.ImproperIntegrals
import Mathlib.Analysis.SpecialFunctions.Pow.Deriv
import Mathlib.Analysis.SpecialFunctions.Integrals.Basic
import Mathlib.MeasureTheory.Integral.IntegralEqImproper
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.MeasureTheory.Integral.Prod
import Mathlib.MeasureTheory.Integral.IntervalIntegral.IntegrationByParts
import Mathlib.Tactic.FunProp
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum

noncomputable section

open Filter Set MeasureTheory Real
open scoped Topology ENNReal NNReal

namespace SymmetryOrder.Radial

/-!
# Spherical models, in a volume coordinate

We use x = r³ (NOT proper volume). Thus r² dr = dx/3. All integrals
over x have domain (0,∞); the physical factor 4π/3 is restored below.
Here m is the Misner–Sharp mass and p = dm/dx. The compactness
bound is exactly the one in §12. There is no upper bound on the mass
and no asymptotic condition on the lapse or on p.
-/

def radius (x : ℝ) : ℝ := x ^ ((1:ℝ)/3)

lemma radius_pos {x : ℝ} (hx : 0 < x) : 0 < radius x := Real.rpow_pos_of_pos hx _

lemma radius_cube {x : ℝ} (hx : 0 ≤ x) : radius x ^ 3 = x := by
  unfold radius
  rw [← Real.rpow_mul_natCast hx]
  norm_num

lemma radius_cont : Continuous radius :=
  Real.continuous_rpow_const (by norm_num)

lemma radius_infty : Tendsto radius atTop atTop :=
  tendsto_rpow_atTop (by norm_num)

def phi (z : ℝ) : ℝ := z^2/(1+z^2)

lemma phi_cont : Continuous phi := by
  unfold phi
  exact (continuous_id.pow 2).div (continuous_const.add (continuous_id.pow 2))
    (fun x => by change (1:ℝ) + x^2 ≠ 0; positivity)

lemma phi_nonneg (x : ℝ) : 0 ≤ phi x := by unfold phi; positivity

lemma phi_pos {x : ℝ} (hx : x ≠ 0) : 0 < phi x := by unfold phi; positivity

lemma phi_le_one (x : ℝ) : phi x ≤ 1 := by
  unfold phi
  exact (div_le_iff₀ (by positivity : 0 < 1+x^2)).mpr (by linarith)

lemma phi_abs (x : ℝ) : phi |x| = phi x := by simp [phi]

lemma phi_le_half {x : ℝ} (hx : 0 ≤ x) : phi x ≤ x/2 := by
  unfold phi
  apply (div_le_iff₀ (by positivity : 0 < 1+x^2)).mpr
  nlinarith [mul_nonneg hx (sq_nonneg (x-1))]

lemma phi_le_sq (x : ℝ) : phi x ≤ x^2 := by
  unfold phi
  apply (div_le_iff₀ (by positivity : 0 < 1+x^2)).mpr
  nlinarith [sq_nonneg (x^2)]

lemma phi_mono {x y : ℝ} (hx : 0 ≤ x) (h : x ≤ y) : phi x ≤ phi y := by
  unfold phi
  apply (div_le_div_iff₀ (by positivity : 0 < 1+x^2)
    (by positivity : 0 < 1+y^2)).mpr
  nlinarith

/-- A global Lipschitz constant. In particular no pointwise decay of p is needed. -/
lemma phi_lip (x y : ℝ) : |phi x - phi y| ≤ |x-y| := by
  have h : phi x - phi y = (x-y)*((x+y)/((1+x^2)*(1+y^2))) := by
    unfold phi
    have h1 : 0 < 1+x^2 := by positivity
    have h2 : 0 < 1+y^2 := by positivity
    field_simp
    ring
  rw [h,abs_mul]
  apply mul_le_of_le_one_right (abs_nonneg _)
  rw [abs_div, abs_of_pos (by positivity : 0 < (1+x^2)*(1+y^2))]
  rw [div_le_iff₀ (by positivity : 0 < (1+x^2)*(1+y^2))]
  apply abs_le.mpr
  constructor <;> nlinarith [sq_nonneg (x*y),sq_nonneg (x-1/2),sq_nonneg (x+1/2),
    sq_nonneg (y-1/2),sq_nonneg (y+1/2)]

structure Cluster (G : ℝ) where
  grav : 0 < G
  m : ℝ → ℝ
  p : ℝ → ℝ
  center : m 0 = 0
  cm : ContinuousOn m (Ici 0)
  cp : ContinuousOn p (Ioi 0)
  deriv : ∀ x ∈ Ioi (0 : ℝ), HasDerivAt m (p x) x
  density : ∀ x ∈ Ioi (0 : ℝ), 0 ≤ p x
  weak : ∀ x ∈ Ioi (0 : ℝ), G * m x / radius x < 1/6

namespace Cluster

variable {G : ℝ} (C : Cluster G)

def u (x : ℝ) := G * C.m x / radius x
def q (x : ℝ) := √(1-2*C.u x)
def weight (x : ℝ) := (C.q x)⁻¹

theorem mono : MonotoneOn C.m (Ici 0) := by
  refine monotoneOn_of_deriv_nonneg (convex_Ici _) C.cm ?_ ?_
  · rw [interior_Ici]
    exact fun x hx => (C.deriv x hx).differentiableAt.differentiableWithinAt
  · rw [interior_Ici]
    exact fun x hx => by rw [(C.deriv x hx).deriv]; exact C.density x hx

theorem mass_nn {x : ℝ} (hx : 0 ≤ x) : 0 ≤ C.m x := by
  rw [← C.center]
  exact C.mono (by simp) hx hx

theorem u_nn {x : ℝ} (hx : 0 < x) : 0 ≤ C.u x :=
  div_nonneg (mul_nonneg C.grav.le (C.mass_nn hx.le)) (radius_pos hx).le

theorem u_lt {x : ℝ} (hx : 0 < x) : C.u x < 1/6 := C.weak x hx

theorem q_sq {x : ℝ} (hx : 0 < x) : C.q x ^ 2 = 1-2*C.u x :=
  Real.sq_sqrt (by linarith [C.u_lt hx])

theorem q_lo {x : ℝ} (hx : 0 < x) : 1/2 < C.q x := by
  nlinarith [C.q_sq hx, C.u_lt hx, show 0 ≤ C.q x from Real.sqrt_nonneg _]

theorem q_pos {x : ℝ} (hx : 0 < x) : 0 < C.q x := by linarith [C.q_lo hx]

theorem q_le {x : ℝ} (hx : 0 < x) : C.q x ≤ 1 := by nlinarith [C.q_sq hx,C.u_nn hx]

theorem w_lo {x : ℝ} (hx : 0 < x) : 1 ≤ C.weight x :=
  (one_le_inv₀ (C.q_pos hx)).mpr (C.q_le hx)

theorem w_nn {x : ℝ} (hx : 0 < x) : 0 ≤ C.weight x := le_trans zero_le_one (C.w_lo hx)

theorem w_hi {x : ℝ} (hx : 0 < x) : C.weight x ≤ 2 := by
  rw [weight, inv_eq_one_div, div_le_iff₀ (C.q_pos hx)]
  linarith [C.q_lo hx]

theorem w_cont : ContinuousOn C.weight (Ioi 0) := by
  have hu : ContinuousOn C.u (Ioi 0) :=
    (continuousOn_const.mul (C.cm.mono Ioi_subset_Ici_self)).div radius_cont.continuousOn
      (fun _ h => (radius_pos h).ne')
  exact (continuousOn_const.sub (continuousOn_const.mul hu)).sqrt.inv₀
    fun _ h => (C.q_pos h).ne'

theorem w_infty {M : ℝ} (h : Tendsto C.m atTop (𝓝 M)) :
    Tendsto C.weight atTop (𝓝 1) := by
  have hu : Tendsto C.u atTop (𝓝 0) := (h.const_mul G).div_atTop radius_infty
  have hq : Tendsto C.q atTop (𝓝 1) := by
    simpa using ((tendsto_const_nhds (x := (1:ℝ))).sub (hu.const_mul 2)).sqrt
  simpa [weight] using hq.inv₀ one_ne_zero

/-- The global quantity is an extended real, defined without assuming finiteness. -/
def energy : ℝ≥0∞ := ⨆ x : ℝ, ENNReal.ofReal (C.m (max x 0))

theorem mass_le_energy (x : ℝ) (hx : 0 ≤ x) : ENNReal.ofReal (C.m x) ≤ C.energy := by
  simpa [max_eq_left hx] using le_iSup (fun y : ℝ => ENNReal.ofReal (C.m (max y 0))) x

theorem upper {M : ℝ} (h : Tendsto C.m atTop (𝓝 M)) {x : ℝ} (hx : 0 ≤ x) : C.m x ≤ M := by
  apply le_of_tendsto_of_tendsto tendsto_const_nhds h
  filter_upwards [eventually_ge_atTop x] with y hy
  exact C.mono hx (hx.trans hy) hy

theorem energy_of_limit {M : ℝ} (h : Tendsto C.m atTop (𝓝 M)) :
    C.energy = ENNReal.ofReal M := by
  apply le_antisymm
  · exact iSup_le fun x => ENNReal.ofReal_le_ofReal (C.upper h (le_max_right x 0))
  · apply le_of_tendsto (ENNReal.tendsto_ofReal h)
    filter_upwards [eventually_ge_atTop (0:ℝ)] with x hx using C.mass_le_energy x hx

theorem mass_dichotomy : (∃ M : ℝ, Tendsto C.m atTop (𝓝 M)) ∨ Tendsto C.m atTop atTop := by
  let F := fun x : ℝ => C.m (max x 0)
  have hmono : Monotone F := fun a b h => C.mono (le_max_right a 0) (le_max_right b 0)
    (max_le_max h le_rfl)
  have he : F =ᶠ[atTop] C.m := by
    filter_upwards [eventually_ge_atTop (0:ℝ)] with x hx using congrArg C.m (max_eq_left hx)
  by_cases hb : BddAbove (range F)
  · exact Or.inl ⟨_, (tendsto_atTop_ciSup hmono hb).congr' he⟩
  · exact Or.inr ((tendsto_atTop_atTop_of_monotone' hmono hb).congr' he)

theorem energy_of_unbounded (h : Tendsto C.m atTop atTop) : C.energy = ∞ := by
  apply top_unique
  apply le_of_tendsto (ENNReal.tendsto_ofReal_atTop.comp h)
  filter_upwards [eventually_ge_atTop (0:ℝ)] with x hx using C.mass_le_energy x hx

theorem energy_pos {x : ℝ} (hx : 0 ≤ x) (h : 0 < C.m x) : 0 < C.energy :=
  lt_of_lt_of_le (ENNReal.ofReal_pos.mpr h) (C.mass_le_energy x hx)

end Cluster

end SymmetryOrder.Radial

end
