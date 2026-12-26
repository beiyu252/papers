import SymmetryOrder.Gravity.Logarithmic

noncomputable section

open Filter Set MeasureTheory Real
open scoped Topology ENNReal NNReal

namespace SymmetryOrder.Radial

/-!
# From the spatial metric to the measured sum

The spatial line element in the sphere-radius coordinate is
  dr²/q(r³)² + r² dΩ².
Thus d/dξ = q d/dr = 3 r² q d/dx with x=r³, and the proper measure
after angular integration is 4π/(3 q) dx. kT,kR are its two sectional
curvatures. The normal Einstein equation is used in the form
  8πG ρ = kT + 2 kR.
Only this sign and the compactness domain of §12 are imposed here.
The recovery theorem below will not use a lapse, a spin probe or a
postulated relation between the energies of two data sets.
-/

def tangent (q : ℝ → ℝ) (x : ℝ) := (1 - q x^2) / radius x^2
def radial (q dq : ℝ → ℝ) (x : ℝ) := -3*radius x*q x*dq x

structure Slice (G : ℝ) where
  grav : 0 < G
  q : ℝ → ℝ
  dq : ℝ → ℝ
  center : q 0 = 1
  cq : ContinuousOn q (Ici 0)
  cd : ContinuousOn dq (Ioi 0)
  diff : ∀ x ∈ Ioi (0:ℝ), HasDerivAt q (dq x) x
  orient : ∀ x ∈ Ioi (0:ℝ), 0 < q x
  weak : ∀ x ∈ Ioi (0:ℝ), 2/3 < q x ^ 2
  matter : ∀ x ∈ Ioi (0:ℝ), 0 ≤ tangent q x + 2*radial q dq x

namespace Slice

variable {G : ℝ} (S : Slice G)

def kt := tangent S.q
def kr := radial S.q S.dq
def isotropic (x : ℝ) := (S.kt x + 2*S.kr x)/3
def anisotropic (x : ℝ) :=
  √(((S.kt x-S.isotropic x)^2 + 2*(S.kr x-S.isotropic x)^2)/3)

def density (x : ℝ) := (S.kt x + 2*S.kr x)/(8*π*G)
def properVolume (x : ℝ) := (4*π/3)*(S.q x)⁻¹
def properMatter := integralPlus (fun x => S.properVolume x * S.density x)
def binding := integralPlus (fun x => (1-S.q x)*(S.properVolume x*S.density x))
/-- Restoring the geometric factor q of §12 gives the binding-corrected energy. -/
def gravitating := integralPlus (fun x => S.q x*(S.properVolume x*S.density x))

/-- A definition that uses only curvature, proper volume and a choice of scale. -/
def measured (s : ℝ) :=
  spectrum (fun x => (S.q x)⁻¹) (fun x => |S.isotropic x|) s +
  spectrum (fun x => (S.q x)⁻¹) S.anisotropic s

def enclosed (x : ℝ) := radius x*(1-S.q x^2)/(2*G)
def rate (x : ℝ) := (S.kt x+2*S.kr x)/(6*G)

lemma kt_cont : ContinuousOn S.kt (Ioi 0) :=
  (continuousOn_const.sub ((S.cq.mono Ioi_subset_Ici_self).pow 2)).div
    (radius_cont.continuousOn.pow 2) (fun _ hx => (pow_pos (radius_pos hx) 2).ne')

lemma kr_cont : ContinuousOn S.kr (Ioi 0) :=
  ((continuousOn_const.mul radius_cont.continuousOn).mul
    (S.cq.mono Ioi_subset_Ici_self)).mul S.cd

lemma rate_cont : ContinuousOn S.rate (Ioi 0) :=
  (S.kt_cont.add (continuousOn_const.mul S.kr_cont)).div_const _

theorem enclosed_rate {x : ℝ} (hx : 0 < x) : HasDerivAt S.enclosed (S.rate x) x := by
  have hr := radius_pos hx
  have hg := S.grav
  convert ((radius_derivative hx).mul
    (((S.diff x hx).pow 2).const_sub 1)).div_const (2*G) using 1
  simp only [Pi.pow_apply,Nat.cast_ofNat,Nat.reduceSub]
  unfold rate kt kr tangent radial
  conv_rhs => rw [show radius x/(3*x) = 1/(3*radius x^2) by
    field_simp
    nlinarith [radius_cube hx.le]]
  field_simp
  ring

/-- No assumption on m or m' is needed to construct the mass data. -/
def cluster : Cluster G where
  grav := S.grav
  m := S.enclosed
  p := S.rate
  center := by simp [enclosed, S.center]
  cm := (radius_cont.continuousOn.mul (continuousOn_const.sub (S.cq.pow 2))).div_const _
  cp := S.rate_cont
  deriv := fun _ hx => S.enclosed_rate hx
  density := fun x hx => div_nonneg (S.matter x hx) (mul_nonneg (by norm_num) S.grav.le)
  weak := by
    intro x hx
    have hw := S.weak x hx
    have hr := radius_pos hx
    have hg := S.grav
    change G * S.enclosed x / radius x < 1/6
    rw [show G*S.enclosed x/radius x = (1-S.q x^2)/2 by unfold enclosed; field_simp]
    linarith

theorem q_eq {x : ℝ} (hx : 0 < x) : S.cluster.q x = S.q x := by
  have hg := S.grav
  have hr := radius_pos hx
  have he : S.cluster.u x = (1-S.q x^2)/2 := by
    change G*(radius x*(1-S.q x^2)/(2*G))/radius x = _
    field_simp
  nlinarith [S.orient x hx,S.cluster.q_pos hx,S.cluster.q_sq hx]

theorem nonneg {x : ℝ} (hx : 0 < x) : 0 ≤ S.density x :=
  div_nonneg (S.matter x hx) (by have := S.grav; positivity)

theorem density_identity {x : ℝ} (hx : 0 < x) :
    S.q x*(S.properVolume x*S.density x) = S.cluster.p x := by
  have hq := S.orient x hx
  have hg := S.grav
  change _ = S.rate x
  unfold properVolume density rate
  field_simp
  ring

theorem energy_identity : S.gravitating = S.cluster.energy := by
  rw [← S.cluster.mass_integral]
  exact integralPlus_congr fun _ hx => S.density_identity hx

theorem isotropic_eq (x : ℝ) : S.isotropic x = S.cluster.A x := by
  have hg := S.grav
  change _ = 2*G*S.rate x
  unfold isotropic rate
  field_simp
  ring

theorem tangent_eq {x : ℝ} (hx : 0 < x) : S.kt x = S.cluster.curvature x := by
  rw [← (S.cluster.curvature_split hx).1,S.q_eq hx]
  rfl

theorem anisotropic_eq {x : ℝ} (hx : 0 < x) :
    S.anisotropic x = |S.cluster.B x| := by
  have hb := (S.cluster.curvature_split hx).2.1
  rw [← S.tangent_eq hx, ← S.isotropic_eq] at hb
  have hd : ((S.kt x-S.isotropic x)^2+2*(S.kr x-S.isotropic x)^2)/3 =
      (S.cluster.B x)^2 := by
    calc
      _ = (S.kt x-S.isotropic x)^2/2 := by unfold isotropic; ring
      _ = _ := by rw [hb,mul_pow,Real.sq_sqrt (by norm_num : (0:ℝ) ≤ 2)];ring
  rw [anisotropic,hd,Real.sqrt_sq_eq_abs]

theorem measured_eq (s : ℝ) : S.measured s = S.cluster.total s := by
  unfold measured spectrum Cluster.total Cluster.DS Cluster.DO
  congr 1
  · apply integralPlus_congr
    intro x hx
    dsimp only
    rw [S.isotropic_eq,Cluster.weight,S.q_eq hx]
  · apply integralPlus_congr
    intro x hx
    dsimp only
    rw [S.anisotropic_eq hx,Cluster.weight,S.q_eq hx]

/-- Intrinsic form of the recovery limit. Both sides use only q and its derivative. -/
theorem measured_limit :
    Tendsto (estimate G S.measured) atTop (𝓝 S.gravitating) := by
  rw [funext S.measured_eq,S.energy_identity]
  exact S.cluster.recover

theorem proper_split : S.gravitating + S.binding = S.properMatter := by
  have hm : ContinuousOn (fun x => S.q x*(S.properVolume x*S.density x)) (Ioi 0) :=
    S.rate_cont.congr (fun _ hx => S.density_identity hx)
  unfold gravitating binding properMatter integralPlus
  have ha : AEMeasurable (fun x => ENNReal.ofReal (S.q x*(S.properVolume x*S.density x)))
      (volume.restrict (Ioi 0)) :=
    (ENNReal.continuous_ofReal.comp_continuousOn hm).aemeasurable measurableSet_Ioi
  dsimp only
  rw [← lintegral_add_left' ha]
  apply lintegral_congr_ae
  filter_upwards [ae_restrict_mem measurableSet_Ioi] with x hx
  have h1 := S.orient x hx
  have h2 : S.q x ≤ 1 := S.q_eq hx ▸ S.cluster.q_le hx
  have h3 : 0 ≤ S.properVolume x*S.density x :=
    mul_nonneg (by unfold properVolume; positivity) (S.nonneg hx)
  rw [← ENNReal.ofReal_add (mul_nonneg h1.le h3) (mul_nonneg (sub_nonneg.mpr h2) h3)]
  congr 1
  ring

/-- End-to-end theorem from the equality of large-scale sums to equality of
the binding-corrected physical integrals, valid even for infinite readings. -/
theorem from_sum {D : Slice G} (h : S.measured =ᶠ[atTop] D.measured) :
    S.gravitating = D.gravitating := by
  apply tendsto_nhds_unique_of_eventuallyEq S.measured_limit D.measured_limit
  filter_upwards [h] with s hs
  rw [estimate,estimate,hs]

theorem static_total {T : Type*} (slices : T → Slice G)
    (fixed : ∀ t t' x, 0 < x → (slices t).q x = (slices t').q x) :
    ∀ t t' s, (slices t).measured s = (slices t').measured s := by
  intro t t' s
  have hd (x : ℝ) (hx : 0 < x) : (slices t).dq x = (slices t').dq x := by
    have eq : (slices t').q =ᶠ[𝓝 x] (slices t).q := by
      filter_upwards [lt_mem_nhds hx] with y hy using fixed t' t y hy
    exact (((slices t).diff x hx).congr_of_eventuallyEq eq).unique ((slices t').diff x hx)
  unfold measured spectrum
  congr 1 <;> apply integralPlus_congr <;> intro x hx <;>
    simp only [anisotropic,isotropic,kt,kr,tangent,radial,fixed t t' x hx,hd x hx]

theorem static_energy {T : Type*} (slices : T → Slice G)
    (fixed : ∀ t t' x, 0 < x → (slices t).q x = (slices t').q x) :
    ∀ t t', (slices t).gravitating = (slices t').gravitating := by
  intro t t'
  exact (slices t).from_sum (Eventually.of_forall (static_total slices fixed t t'))

end Slice

end SymmetryOrder.Radial

end
