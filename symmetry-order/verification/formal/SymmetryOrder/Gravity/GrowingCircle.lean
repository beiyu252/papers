import SymmetryOrder.Gravity.RoundExamples
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv

noncomputable section

open Set MeasureTheory Real
open scoped ENNReal

namespace SymmetryOrder.Radial

/-!
# An expanding circle times a fixed round sphere

We prove the tangent identity for the local change of coordinates,
compactness of the spatial product, the two curvature signals obtained
from the cylindrical field, and their strict increase. Periodic z has
period 2π. The integration cell has length 2πt and sphere area 4πb².
-/

/-- One channel of a spatially homogeneous slice. -/
def homogeneous (V p s : ℝ) := ENNReal.ofReal (V*(phi (s^2*p)/s^3))

theorem homogeneous_log {V p : ℝ} (hV : 0 < V) (hp : 0 ≤ p) :
    logIntegral (homogeneous V p) = ENNReal.ofReal (V*(kappa*(p*√p))) := by
  have he : logIntegral (homogeneous V p) =
      ENNReal.ofReal V*integralPlus (fun s => phi (s^2*p)/s^4) := by
    rw [logIntegral,integralPlus,← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
    apply lintegral_congr_ae
    filter_upwards [ae_restrict_mem measurableSet_Ioi] with s hs
    have h : 0 < s := hs
    rw [homogeneous,← ENNReal.ofReal_div_of_pos h,← ENNReal.ofReal_mul hV.le]
    congr 1
    ring
  rw [he,scale_log hp,← ENNReal.ofReal_mul hV.le]

namespace GrowingCircle

variable {t b u s : ℝ}

theorem compact (ht : 0 < t) (hb : 0 < b) :
    letI : MetricSpace (Round.Unit 2) := Round.intrinsic 2 ht
    letI : MetricSpace (Round.Unit 3) := Round.intrinsic 3 hb
    CompactSpace (Round.Unit 2 × Round.Unit 3) := by
  letI : MetricSpace (Round.Unit 2) := Round.intrinsic 2 ht
  letI : MetricSpace (Round.Unit 3) := Round.intrinsic 3 hb
  letI : CompactSpace (Round.Unit 2) := Round.compact 2 ht
  letI : CompactSpace (Round.Unit 3) := Round.compact 3 hb
  infer_instance

theorem pullback {x dt dz : ℝ} {f z : ℝ → ℝ}
    (hf : HasDerivAt f dt x) (hz : HasDerivAt z dz x) (h : 0 < f x) :
    let C := cosh (z x)
    let S := sinh (z x)
    let T := dt*C + f x * (S*dz)
    let Z := dt*S + f x * (C*dz)
    HasDerivAt (fun y => f y*cosh (z y)) T x ∧
    HasDerivAt (fun y => f y*sinh (z y)) Z x ∧
    0 < C*(f x*C)-S*(f x*S) ∧
    -T^2+Z^2 = -dt^2+(f x)^2*dz^2 := by
  refine ⟨hf.mul hz.cosh,hf.mul hz.sinh,?_,?_⟩ <;> dsimp only
  · convert h using 1
    linear_combination f x * Real.cosh_sq_sub_sinh_sq (z x)
  · linear_combination ((f x)^2*dz^2-dt^2) * Real.cosh_sq_sub_sinh_sq (z x)

def vol (t b : ℝ) := (2*π*t)*(4*π*b^2)
def A (b : ℝ) := 1/(3*b^2)
def B (b : ℝ) := √2/(3*b^2)
def D (t b : ℝ) (X : ℝ → Spatial.M → ℝ) (s : ℝ) :=
  ENNReal.ofReal (vol t b*(X s (JetPlanes (Cylinder.jet b 0))/s^3))

theorem components (hb : 0 < b) (t : ℝ) :
    D t b Spatial.symmetric = homogeneous (vol t b) (A b) ∧
    D t b Spatial.ordered = homogeneous (vol t b) (B b) := by
  constructor <;> funext s
  · rw [D,(angular_pair (Cylinder.jet b 0) s).1,(Cylinder.intensities hb 0).1,
      abs_of_nonneg (by positivity)]
    rfl
  · rw [D,(angular_pair (Cylinder.jet b 0) s).2,(Cylinder.intensities hb 0).2]
    rfl

theorem log_value (ht : 0 < t) (hb : 0 < b) :
    logIntegral (D t b Spatial.symmetric) + logIntegral (D t b Spatial.ordered) =
      ENNReal.ofReal (8*π^2*kappa*(1+√2*√(√2))*t/(3*√3*b)) := by
  have hv : 0 < vol t b := by unfold vol; positivity
  rw [(components hb t).1,(components hb t).2,
    homogeneous_log hv (by unfold A; positivity),homogeneous_log hv (by unfold B; positivity),
    ← ENNReal.ofReal_add (by unfold kappa A; positivity) (by unfold kappa B; positivity)]
  congr 1
  unfold A B vol
  rw [Real.sqrt_div zero_le_one,Real.sqrt_div (Real.sqrt_nonneg _),
    Real.sqrt_mul (by norm_num : (0:ℝ) ≤ 3),Real.sqrt_sq hb.le,Real.sqrt_one]
  field_simp
  ring

/-- Integrating along one fundamental interval in z gives exactly
the volume factor used in D, including the proper length element t dz. -/
theorem cell (t b : ℝ) (s : ℝ) (X : ℝ → Spatial.M → ℝ) :
    (∫⁻ _z in Ico (0:ℝ) (2*π), ENNReal.ofReal
      (t*(4*π*b^2)*(X s (JetPlanes (Cylinder.jet b 0))/s^3))) = D t b X s := by
  rw [lintegral_const,Measure.restrict_apply_univ,Real.volume_Ico,sub_zero,
    ← ENNReal.ofReal_mul' (by positivity)]
  unfold D vol
  congr 1
  ring

/-- In an orthonormal frame the covariant time component is +ρ.
The longitudinal pressure saturates the dominant energy inequality. -/
theorem source {G : ℝ} (hb : 0 < b) (hg : 0 < G) :
    let ρ := 1/(8*π*G*b^2)
    let J := Cylinder.jet b 0
    0 < ρ ∧ |-ρ| = ρ ∧ J.ein .time .time = 8*π*G*ρ ∧
    J.ein .ray .ray = 8*π*G*(-ρ) ∧ J.ein .azi .azi = 0 ∧
    J.ein .pol .pol = 0 ∧ J.ein .time .ray = 0 := by
  obtain ⟨_,_,ht,hr,ha,hp,hz⟩ := Cylinder.field_equations b 0
  obtain ⟨h₁,h₂,h₃,_⟩ := Cylinder.matter hb hg
  exact ⟨h₁,h₂,ht.trans h₃.symm,hr.trans (by rw [mul_neg,h₃]),ha,hp,hz⟩

def Grows (x y : ℝ≥0∞) := 0 < x ∧ x < y ∧ y < ∞

lemma pair {x y z w : ℝ≥0∞} (h : Grows x y) (k : Grows z w) :
    Grows (x+z) (y+w) :=
  ⟨lt_of_lt_of_le h.1 le_self_add,ENNReal.add_lt_add h.2.1 k.2.1,ENNReal.add_lt_top.mpr ⟨h.2.2,k.2.2⟩⟩

lemma grows (ht : 0 < t) (hu : t < u) (hb : 0 < b) {w : ℝ} (hw : 0 < w) :
    Grows (ENNReal.ofReal (vol t b*w)) (ENNReal.ofReal (vol u b*w)) := by
  unfold vol
  have hp : 0 < (2*π*t)*(4*π*b^2)*w := by positivity
  exact ⟨ENNReal.ofReal_pos.mpr hp,(ENNReal.ofReal_lt_ofReal_iff_of_nonneg hp.le).mpr
    (mul_lt_mul_of_pos_right (mul_lt_mul_of_pos_right
      (mul_lt_mul_of_pos_left hu (by positivity)) (by positivity)) hw), ENNReal.ofReal_lt_top⟩

lemma channel (ht : 0 < t) (hu : t < u) (hb : 0 < b) (hs : 0 < s)
    {p : ℝ} (hp : 0 < p) :
    Grows (homogeneous (vol t b) p s) (homogeneous (vol u b) p s) ∧
    Grows (logIntegral (homogeneous (vol t b) p)) (logIntegral (homogeneous (vol u b) p)) := by
  have hu' := ht.trans hu
  rw [homogeneous_log (by unfold vol; positivity) hp.le,
      homogeneous_log (by unfold vol; positivity) hp.le]
  exact ⟨grows ht hu hb (div_pos (phi_pos (by positivity)) (by positivity)),
    grows ht hu hb (by unfold kappa; positivity)⟩

def increases (t u b s : ℝ) (X : ℝ → Spatial.M → ℝ) :=
  Grows (D t b X s) (D u b X s) ∧ Grows (logIntegral (D t b X)) (logIntegral (D u b X))

/-- Both finite, strictly positive components grow, as do both sums. -/
theorem counterexample (ht : 0 < t) (hu : t < u) (hb : 0 < b) (hs : 0 < s) :
    let S := Spatial.symmetric
    let O := Spatial.ordered
    increases t u b s S ∧ increases t u b s O ∧
    Grows (D t b S s + D t b O s) (D u b S s + D u b O s) ∧
    Grows (logIntegral (D t b S) + logIntegral (D t b O))
      (logIntegral (D u b S) + logIntegral (D u b O)) := by
  have hS : increases t u b s Spatial.symmetric := by
    rw [increases,(components hb t).1,(components hb u).1]
    exact channel ht hu hb hs (by unfold A; positivity)
  have hO : increases t u b s Spatial.ordered := by
    rw [increases,(components hb t).2,(components hb u).2]
    exact channel ht hu hb hs (by unfold B; positivity)
  exact ⟨hS,hO,pair hS.1 hO.1,pair hS.2 hO.2⟩

end GrowingCircle

end SymmetryOrder.Radial

end
