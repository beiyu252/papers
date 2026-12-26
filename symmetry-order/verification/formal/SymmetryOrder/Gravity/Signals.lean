import SymmetryOrder.Gravity.Model

noncomputable section

open Filter Set MeasureTheory Real
open scoped Topology ENNReal NNReal

namespace SymmetryOrder.Radial

/-!
Signals and the radial mass equation. The scale parameter k = √2 G s²
is a change of units only. None of the definitions tests finiteness first.
-/

def integralPlus (f : ℝ → ℝ) : ℝ≥0∞ := ∫⁻ x in Ioi (0:ℝ), ENNReal.ofReal (f x)

lemma integralPlus_eq {f : ℝ → ℝ} (hf : IntegrableOn f (Ioi (0:ℝ)))
    (hn : ∀ x ∈ Ioi (0:ℝ), 0 ≤ f x) :
    integralPlus f = ENNReal.ofReal (∫ x in Ioi (0:ℝ), f x) := by
  exact (ofReal_integral_eq_lintegral_ofReal hf
    ((ae_restrict_mem measurableSet_Ioi).mono hn)).symm

lemma integralPlus_mono {f g : ℝ → ℝ} (h : ∀ x ∈ Ioi (0:ℝ), f x ≤ g x) :
    integralPlus f ≤ integralPlus g := by
  apply lintegral_mono_ae
  filter_upwards [ae_restrict_mem measurableSet_Ioi] with x hx
  exact ENNReal.ofReal_le_ofReal (h x hx)

lemma integralPlus_const {f g : ℝ → ℝ} {c : ℝ} (hc : 0 ≤ c)
    (h : ∀ x ∈ Ioi (0:ℝ), f x = c*g x) :
    integralPlus f = ENNReal.ofReal c * integralPlus g := by
  unfold integralPlus
  rw [← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
  apply lintegral_congr_ae
  filter_upwards [ae_restrict_mem measurableSet_Ioi] with x hx
  rw [h x hx, ENNReal.ofReal_mul hc]

def scale (G s : ℝ) := √2*G*s^2

lemma scale_infty {G : ℝ} (hG : 0 < G) : Tendsto (scale G) atTop atTop := by
  exact (tendsto_pow_atTop (by decide : (2:ℕ) ≠ 0)).const_mul_atTop (by positivity)

namespace Cluster
variable {G : ℝ} (C : Cluster G)

/-- Equations (20)–(21) in x = r³ coordinates. The second channel is signed
here; the response function is even and discards that sign. -/
def A (x : ℝ) := 2*G*C.p x
def B (x : ℝ) := √2*G*(C.m x / x - C.p x)
def curvature (x : ℝ) := 2*G*C.m x/x
def rho (x : ℝ) := 3*C.p x/(4*π)

theorem area_derivative {r : ℝ} (hr : 0 < r) :
    HasDerivAt (fun z => C.m (z^3)) (4*π*r^2*C.rho (r^3)) r := by
  have h := (C.deriv (r^3) (by exact pow_pos hr 3)).comp r ((hasDerivAt_id' r).pow 3)
  convert h using 1
  simp only [rho, Nat.cast_ofNat, Nat.reduceSub, mul_one]
  field_simp

theorem radial_constraint {x : ℝ} (hx : 0 < x) :
    HasDerivAt C.curvature ((C.A x-C.curvature x)/x) x := by
  convert ((C.deriv x hx).const_mul (2*G)).div (hasDerivAt_id' x) hx.ne' using 1
  simp only [A,curvature]
  field_simp

theorem curvature_split {x : ℝ} (hx : 0 < x) :
    (1-C.q x ^ 2)/(radius x)^2 = C.curvature x ∧
    C.curvature x - C.A x = √2*C.B x ∧ 8*π*G*C.rho x = 3*C.A x := by
  have hr := radius_pos hx
  refine ⟨?_,?_,?_⟩
  · rw [C.q_sq hx]
    unfold u curvature
    field_simp
    linear_combination -2*G*C.m x * (radius_cube hx.le)
  · unfold curvature A B
    have hh : (√2)^2 = 2 := Real.sq_sqrt (by norm_num)
    linear_combination -G*(C.m x / x - C.p x)*hh
  · unfold rho A
    field_simp
    ring

/-- Coefficients of the spectrum at the rescaled sensitivity k. -/
def sym (k x : ℝ) := C.weight x * phi (√2*k*C.p x) / k
def ord (k x : ℝ) := C.weight x * phi (k*(C.m x/x-C.p x)) / k
def ref (k x : ℝ) := C.weight x * phi (k*(C.m x/x)) / k

def DS (s : ℝ) : ℝ≥0∞ :=
  integralPlus (fun x => (4*π/(3*s^3))*C.weight x*phi (s^2*|C.A x|))
def DO (s : ℝ) : ℝ≥0∞ :=
  integralPlus (fun x => (4*π/(3*s^3))*C.weight x*phi (s^2*|C.B x|))

/-- This is the unseparated quantity available to an observer. -/
def total (s : ℝ) : ℝ≥0∞ := C.DS s + C.DO s

theorem sym_nn {k x : ℝ} (hk : 0 < k) (hx : 0 < x) : 0 ≤ C.sym k x :=
  div_nonneg (mul_nonneg (C.w_nn hx) (phi_nonneg _)) hk.le

theorem ord_nn {k x : ℝ} (hk : 0 < k) (hx : 0 < x) : 0 ≤ C.ord k x :=
  div_nonneg (mul_nonneg (C.w_nn hx) (phi_nonneg _)) hk.le

theorem sym_cont (k : ℝ) : ContinuousOn (C.sym k) (Ioi 0) :=
  (C.w_cont.mul (phi_cont.comp_continuousOn
    (continuousOn_const.mul C.cp))).div_const k

theorem ord_cont (k : ℝ) : ContinuousOn (C.ord k) (Ioi 0) :=
  (C.w_cont.mul (phi_cont.comp_continuousOn
    (continuousOn_const.mul (((C.cm.mono Ioi_subset_Ici_self).div continuousOn_id
      (fun x hx => (show 0 < x from hx).ne')).sub C.cp)))).div_const k

theorem ref_cont (k : ℝ) : ContinuousOn (C.ref k) (Ioi 0) :=
  (C.w_cont.mul (phi_cont.comp_continuousOn
    (continuousOn_const.mul ((C.cm.mono Ioi_subset_Ici_self).div continuousOn_id
      (fun x hx => (show 0 < x from hx).ne'))))).div_const k

/-- Convert the two physical coefficients to volume-coordinate integrals. -/
theorem DS_scaled {s : ℝ} (hs : 0 < s) :
    ENNReal.ofReal s * C.DS s =
      ENNReal.ofReal (4*π*√2*G/3) * integralPlus (C.sym (scale G s)) := by
  have hg := C.grav
  have h2 : (√2)^2 = 2 := Real.sq_sqrt (by norm_num)
  unfold DS
  rw [← integralPlus_const (f := fun x =>
    s*((4*π/(3*s^3))*C.weight x*phi (s^2*|C.A x|))) hs.le (fun _ _ => rfl)]
  apply integralPlus_const (by positivity)
  intro x hx
  have hh : s^2*|C.A x| = |√2*scale G s*C.p x| := by
    rw [show √2*scale G s*C.p x = s^2*C.A x by
      unfold scale A
      linear_combination G*s^2*C.p x*h2,abs_mul,abs_of_nonneg (sq_nonneg s)]
  rw [hh,phi_abs]
  unfold sym scale
  field_simp

theorem DO_scaled {s : ℝ} (hs : 0 < s) :
    ENNReal.ofReal s * C.DO s =
      ENNReal.ofReal (4*π*√2*G/3) * integralPlus (C.ord (scale G s)) := by
  have hg := C.grav
  unfold DO
  rw [← integralPlus_const (f := fun x =>
    s*((4*π/(3*s^3))*C.weight x*phi (s^2*|C.B x|))) hs.le (fun _ _ => rfl)]
  apply integralPlus_const (by positivity)
  intro x hx
  have hh : s^2*|C.B x| = |scale G s*(C.m x/x-C.p x)| := by
    rw [show scale G s*(C.m x/x-C.p x) = s^2*C.B x by unfold scale B; ring,
      abs_mul,abs_of_nonneg (sq_nonneg s)]
  rw [hh,phi_abs]
  unfold ord scale
  field_simp

end Cluster

end SymmetryOrder.Radial

end
