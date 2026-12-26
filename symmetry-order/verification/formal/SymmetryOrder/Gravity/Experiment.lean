import SymmetryOrder.Gravity.Examples

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Radial

/-!
# Testing the zero point and the unit with actual exterior orbits

No formula for a mass or for a calibrated reading occurs in the apparatus
hypotheses. In particular, orbit independence is tested on individual
smooth bodies, rather than on an abstract family of spin frequencies.
-/

open Real Shell Standards

variable {G : ℝ}

/-- The profile is constant outside a bounded matter region. The two
chosen spheres can both be taken strictly inside its vacuum exterior. -/
def exterior (C : Cluster G) (r t : ℝ) :=
  0 < r ∧ 0 < t ∧ 0 < C.m (r^3) ∧ ∃ R, 0 < R ∧ R < min r t ∧
    ∀ z ≥ R^3, C.m z = C.m (r^3)

theorem build_standard (hg : 0 < G) {M r t : ℝ}
    (hm : 0 < M) (hr : 6*G*M < r) (ht : 6*G*M < t) :
    ∃ C : Cluster G, ContDiff ℝ smooth C.m ∧ ContinuousOn C.u (Ici 0) ∧
      exterior C r t ∧ C.m (r^3) = M := by
  obtain ⟨L,hL,hL'⟩ := exists_between (lt_min hr ht)
  obtain ⟨R,hR,hR'⟩ := exists_between hL'
  have hl : 0 < L := lt_trans (by positivity) hL
  have hp := hl.trans hR
  have hr' := hp.trans (lt_min_iff.mp hR').1
  have ht' := hp.trans (lt_min_iff.mp hR').2
  let w := R^3-L^3
  have hw : 0 < w := sub_pos.mpr ((show Odd 3 by decide).strictMono_pow hR)
  let f := fun x => M*step (L^3) w x
  have hf : ContDiff ℝ smooth f := contDiff_const.mul (step_cd _ _)
  have inside {x : ℝ} (h : x ≤ L^3) : f x = 0 := by
    unfold f
    rw [step_from hw h,mul_zero]
  have outside {x : ℝ} (h : R^3 ≤ x) : f x = M := by
    unfold f
    rw [step_to hw (show L^3+w ≤ x by unfold w; linarith),mul_one]
  have weak (x : ℝ) (hx : 0 < x) : G*f x/radius x < 1/6 := by
    rcases le_total x (L^3) with h|h
    · rw [inside h,mul_zero,zero_div]
      norm_num
    have hh : L ≤ radius x := (show Odd 3 from by decide).strictMono_pow.le_iff_le.mp
      (by rw [radius_cube hx.le];exact h)
    have hg' : G*f x ≤ G*M := mul_le_mul_of_nonneg_left
      (mul_le_of_le_one_right hm.le (step_between _ _ _).2) hg.le
    rw [div_lt_iff₀ (radius_pos hx)]
    linarith
  let C : Cluster G := {
    grav := hg
    m := f
    p := deriv f
    center := inside (by positivity)
    cm := hf.continuous.continuousOn
    cp := (hf.continuous_deriv smooth_one).continuousOn
    deriv := fun x _ => (hf.differentiable smooth_one x).hasDerivAt
    density := fun _ _ => Monotone.deriv_nonneg (show Monotone f from
      fun _ _ h => mul_le_mul_of_nonneg_left (step_mono _ hw h) hm.le)
    weak := weak }
  have hc : C.m (r^3) = M :=
    outside ((show Odd 3 from by decide).strictMono_pow (lt_min_iff.mp hR').1).le
  refine ⟨C,hf,?_,⟨hr',ht',hc.symm ▸ hm,R,hp,hR',fun z hz => (outside hz).trans hc.symm⟩,hc⟩
  intro x hx
  rcases (show 0 ≤ x from hx).eq_or_lt with he|he
  · subst x
    have h : C.u =ᶠ[𝓝 (0:ℝ)] (fun _ => 0) := by
      filter_upwards [gt_mem_nhds (pow_pos hl 3)] with y hy
      change G*f y/radius y = 0
      rw [inside hy.le,mul_zero,zero_div]
    exact (continuousAt_const.congr_of_eventuallyEq h).continuousWithinAt
  exact (continuousWithinAt_const.mul (C.cm x hx)).div radius_cont.continuousWithinAt
    (radius_pos he).ne'

namespace Standards.Lab

def diluteFamily (D : Lab) :=
  ∀ ε > 0, ∀ᶠ L in atTop, ∀ x > 0,
    (D.body L).u x < ε ∧ (D.body L).speedSq x < ε

theorem dilute_family (D : Lab) : D.diluteFamily := by
  intro ε hε
  filter_upwards [D.dilute.eventually (gt_mem_nhds (half_pos hε))] with L hL
  intro x hx
  exact ⟨lt_of_le_of_lt (D.compactness (L := L) hx) (by linarith),
    lt_of_le_of_lt (D.body_speed L hx) (by linarith)⟩

lemma local_reading (D : Lab) (L : ℝ) : (D.specimen L).localEnergy.toReal = D.labEnergy L :=
  congrArg ENNReal.toReal ((D.body L).data_local _)

end Standards.Lab

structure Apparatus (G : ℝ) where
  F : ℝ → ℝ → ℝ
  orbit : ∀ C : Cluster G, ContDiff ℝ smooth C.m → ContinuousOn C.u (Ici 0) →
    ∀ r t : ℝ, exterior C r t → F r (C.spinSq (r^3)) = F t (C.spinSq (t^3))
  weak : ∀ D : Lab, D.G = G → D.diluteFamily →
    Tendsto (fun L => F (3*D.inner L) ((D.body L).spinSq ((3*D.inner L)^3)) /
      (D.specimen L).localEnergy.toReal) atTop (𝓝 1)
  flat : ∀ r : ℝ, 0 < r → ContinuousAt (F r) 1

namespace Apparatus
variable (P : Apparatus G)

lemma agree {C : Cluster G} {r t : ℝ} (h : exterior C r t) :
    C.m (t^3) = C.m (r^3) := by
  obtain ⟨_,_,_,_,_,hu,he⟩ := h
  exact he _ ((show Odd 3 by decide).strictMono_pow (lt_min_iff.mp hu).2).le

def gauge (hg : 0 < G) : Gauge G where
  F := P.F
  flat := P.flat
  orbit := by
    intro m r t hm hr ht
    obtain ⟨C,hs,hc,he,hM⟩ := build_standard hg hm hr ht
    have h := P.orbit C hs hc r t he
    rw [C.spin_law (pow_pos he.1 3),C.spin_law (pow_pos he.2.1 3),
      Cluster.u,Cluster.u,agree he,hM,radius_of_cube he.1.le,radius_of_cube he.2.1.le] at h
    simpa only [← mul_div_assoc,← mul_assoc] using h
  weak := by
    intro D hd
    have h := P.weak D hd D.dilute_family
    simp_rw [D.local_reading] at h
    exact h

def ofGauge (A : Gauge G) : Apparatus G where
  F := A.F
  flat := A.flat
  orbit := by
    intro C _ _ r t he
    have h := A.calibrated C (pow_pos he.1 3)
    have k := A.calibrated C (pow_pos he.2.1 3)
    rw [radius_of_cube he.1.le] at h
    rw [radius_of_cube he.2.1.le,agree he] at k
    exact h.trans k.symm
  weak := by
    intro D hd _
    simp_rw [D.local_reading]
    exact A.weak D hd

theorem measured {C : Cluster G} {x : ℝ} (hx : 0 < x) :
    P.F (radius x) (C.spinSq x) = C.m x :=
  (P.gauge C.grav).calibrated C hx

theorem all_agree (P' : Apparatus G) (C : Cluster G) {x : ℝ} (hx : 0 < x) :
    P.F (radius x) (C.spinSq x) = P'.F (radius x) (C.spinSq x) :=
  (P.measured hx).trans (P'.measured hx).symm

theorem existence (hg : 0 < G) : Nonempty (Apparatus G) :=
  ⟨ofGauge (Gauge.standard hg)⟩

end Apparatus

end Radial

end SymmetryOrder

end
