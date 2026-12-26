import SymmetryOrder.Gravity.Angular
import SymmetryOrder.Gravity.Counting
import SymmetryOrder.Gravity.Matter

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Radial

/-! # Direct readings of (29) and the infinite cylinder -/

open Real

theorem angular_pair (J : Frame.Jet) (s : ℝ) :
    let A := (J.kt+2*J.kr)/3
    let B := √(((J.kt-A)^2+2*(J.kr-A)^2)/3)
    Spatial.symmetric s (JetPlanes J) = phi (s^2*|A|) ∧
    Spatial.ordered s (JetPlanes J) = phi (s^2*B) := by
  rw [planes_eq]
  have hh := Spatial.eq18 s (Spatial.principal J.kt J.kr)
  rw [Spatial.principal_A,Spatial.principal_B] at hh
  exact hh

namespace Closed.World

variable (W : World)

def record (t : ℝ) (c d : ℝ → ℝ) (s : ℝ) (X : ℝ → Spatial.M → ℝ) :=
  ∫⁻ x in Ioo (0:ℝ) π,
    ENNReal.ofReal (4*π*W.a^3*sin x^2*(X s (JetPlanes (W.jet t x (c x) (d x)))/s^3))

lemma record_const (t : ℝ) (c d : ℝ → ℝ) (s : ℝ) (X : ℝ → Spatial.M → ℝ)
    {w : ℝ} (hw : ∀ x ∈ Ioo (0:ℝ) π, X s (JetPlanes (W.jet t x (c x) (d x))) = w) :
    W.record t c d s X = ENNReal.ofReal (W.vol*(w/s^3)) := by
  rw [record,vol,intervalIntegral.integral_of_le pi_pos.le,integral_Ioc_eq_integral_Ioo]
  have hm : IntegrableOn (fun x : ℝ => 4*π*W.a^3*sin x^2) (Ioo 0 π) volume :=
    (show Continuous (fun x : ℝ => 4*π*W.a^3*sin x^2) by fun_prop).integrableOn_Icc.mono_set
      Ioo_subset_Icc_self
  have hn (x : ℝ) : 0 ≤ 4*π*W.a^3*sin x^2 := by have := W.size; positivity
  rw [ENNReal.ofReal_mul (integral_nonneg (fun x => hn x)),mul_comm _ (ENNReal.ofReal (w/s^3)),
    ofReal_integral_eq_lintegral_ofReal hm (Eventually.of_forall hn),
    ← lintegral_const_mul' _ _ ENNReal.ofReal_ne_top]
  apply lintegral_congr_ae
  filter_upwards [ae_restrict_mem measurableSet_Ioo] with x hx
  rw [hw x hx,ENNReal.ofReal_mul (hn x),mul_comm]

theorem integrated (t : ℝ) (c d : ℝ → ℝ) (s : ℝ) :
    W.record t c d s Spatial.symmetric = W.S s ∧
    W.record t c d s Spatial.ordered = W.O s := by
  constructor
  · refine W.record_const t c d s _ ?_
    intro x hx
    have hc := W.channels t x (c x) (d x) (sin_pos_of_mem_Ioo hx).ne'
    exact (angular_pair (W.jet t x (c x) (d x)) s).1.trans (by
      rw [hc.1,abs_of_nonneg (by positivity)])
  · refine W.record_const t c d s _ ?_
    intro x hx
    have hc := W.channels t x (c x) (d x) (sin_pos_of_mem_Ioo hx).ne'
    exact (angular_pair (W.jet t x (c x) (d x)) s).2.trans (by rw [hc.2])

theorem conservation (t u : ℝ) (c d f g : ℝ → ℝ) (s : ℝ) :
    W.record t c d s Spatial.symmetric + W.record t c d s Spatial.ordered =
    W.record u f g s Spatial.symmetric + W.record u f g s Spatial.ordered := by
  rw [(W.integrated t c d s).1,(W.integrated t c d s).2,(W.integrated u f g s).1,
      (W.integrated u f g s).2]

/-- Two different positive finite assignments from the complete measured
curves. Both agree on every nonempty standard, not just a finite sample. -/
theorem two_rules :
    ∃ α β : ℝ, 0 < α ∧ α < β ∧
    (∀ C : Cluster W.G, 0 < C.energy →
      curveRule W.G α C.DS C.DO = C.energy ∧ curveRule W.G β C.DS C.DO = C.energy) ∧
    (∀ t c d, ∀ α' : ℝ,
      curveRule W.G α' (fun s => W.record t c d s Spatial.symmetric)
        (fun s => W.record t c d s Spatial.ordered) = curveRule W.G α' W.S W.O) ∧
    0 < curveRule W.G α W.S W.O ∧
    curveRule W.G α W.S W.O < curveRule W.G β W.S W.O ∧ curveRule W.G β W.S W.O < ∞ := by
  refine ⟨1,2,by norm_num,by norm_num,fun C hp =>
    ⟨standard_curves C hp _,standard_curves C hp _⟩,?_,
    W.curve_separation (by norm_num) (by norm_num)⟩
  intro t c d α
  rw [show (fun s => W.record t c d s Spatial.symmetric) = W.S from
        funext (fun s => (W.integrated t c d s).1),
      show (fun s => W.record t c d s Spatial.ordered) = W.O from
        funext (fun s => (W.integrated t c d s).2)]

end Closed.World

namespace Cylinder

def signal (a s : ℝ) (c : ℝ → ℝ) (X : ℝ → Spatial.M → ℝ) :=
  ∫⁻ z : ℝ, ENNReal.ofReal (4*π*a^2*(X s (JetPlanes (jet a (c z)))/s^3))

lemma divergent {a s : ℝ} (ha : 0 < a) (hs : 0 < s) (c : ℝ → ℝ)
    (X : ℝ → Spatial.M → ℝ) {w : ℝ} (hw : 0 < w)
    (he : ∀ z, X s (JetPlanes (jet a (c z))) = w) : signal a s c X = ∞ := by
  unfold signal
  simp_rw [he]
  rw [lintegral_const,Real.volume_univ,ENNReal.mul_top
    (ENNReal.ofReal_ne_zero_iff.mpr (by positivity))]

theorem readings {a s : ℝ} (ha : 0 < a) (hs : 0 < s) (c : ℝ → ℝ) :
    signal a s c Spatial.symmetric = ∞ ∧ signal a s c Spatial.ordered = ∞ := by
  constructor
  · refine divergent ha hs c _ (phi_pos (show 0 < s^2 * (1/(3*a^2)) from by positivity).ne') ?_
    intro z
    rw [(angular_pair (jet a (c z)) s).1,(intensities ha (c z)).1,
      abs_of_nonneg (by positivity)]
  · refine divergent ha hs c _ (phi_pos (show 0 < s^2 * (√2/(3*a^2)) from by positivity).ne') ?_
    intro z
    rw [(angular_pair (jet a (c z)) s).2,(intensities ha (c z)).2]

end Cylinder

end Radial

end SymmetryOrder

end
