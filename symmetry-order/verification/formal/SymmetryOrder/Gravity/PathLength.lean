import SymmetryOrder.Gravity.Cartesian

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Radial.Data

/-!
# Distance as the infimum of piecewise C¹ lengths

Each segment may be traversed in either direction. The length lower
bound applies to *all* such paths, including those through the centre
and those with nonconstant angles.
-/

variable {G : ℝ} (D : Data G)
variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]

def segmentLength (γ v : ℝ → H) := ∫ t in (0:ℝ)..1, D.speed (γ t) (v t)

inductive Route (D : Data G) : H → H → ℝ → Prop
  | segment (γ v : ℝ → H) (hv : ContinuousOn v (Icc 0 1))
      (hd : ∀ t ∈ Icc (0:ℝ) 1, HasDerivAt γ (v t) t) :
      Route D (γ 0) (γ 1) (D.segmentLength γ v)
  | reverse {x y c} : Route D x y c → Route D y x c
  | append {x y z c e} : Route D x y c → Route D y z e → Route D x z (c + e)

lemma speed_integrable {γ v : ℝ → H} (hg : ContinuousOn γ (Icc 0 1))
    (hv : ContinuousOn v (Icc 0 1)) :
    IntervalIntegrable (fun t => D.speed (γ t) (v t)) volume 0 1 := by
  apply ContinuousOn.intervalIntegrable
  rw [uIcc_of_le zero_le_one]
  have hp : ContinuousOn (fun t => (γ t,v t)) (Icc 0 1) := hg.prodMk hv
  have hs := (D.speed_continuous (H := H)).comp_continuousOn hp
  exact hs

theorem straight (x y : H) : ∃ c, D.Route x y c ∧ c ≤ 2*dist x y := by
  let γ : ℝ → H := fun t => x + t • (y-x)
  let v : ℝ → H := fun _ => y-x
  have hc : ContinuousOn γ (Icc 0 1) := (continuous_const.add
    (continuous_id.smul continuous_const)).continuousOn
  have hv : ContinuousOn v (Icc 0 1) := continuousOn_const
  have hd (t : ℝ) : HasDerivAt γ (v t) t := by
    simpa [γ,v] using (((hasDerivAt_id' t).smul_const (y-x)).const_add x)
  refine ⟨D.segmentLength γ v,?_,?_⟩
  · simpa [show γ 0 = x by simp [γ],show γ 1 = y by simp [γ]] using
      (Route.segment (D := D) γ v hv (fun t _ => hd t))
  · have h : D.segmentLength γ v ≤ ∫ _t in (0:ℝ)..1, 2*‖y-x‖ := by
      apply intervalIntegral.integral_mono_on zero_le_one (D.speed_integrable hc hv)
        intervalIntegrable_const
      intro t _
      exact (D.speed_bounds (γ t) (v t)).2.trans
        (mul_le_mul_of_nonneg_right (D.stretch_bounds _).2 (norm_nonneg _))
    simpa [dist_comm x y,dist_eq_norm] using h

variable [CompleteSpace H]

theorem length_lower {x y : H} {c : ℝ} (path : D.Route x y c) : dist x y ≤ c := by
  induction path with
  | segment γ v hv hd =>
    have hc : ContinuousOn γ (Icc 0 1) :=
      fun t ht => (hd t ht).continuousAt.continuousWithinAt
    have hv' := ContinuousOn.intervalIntegrable (μ := volume)
      (show ContinuousOn v (uIcc (0:ℝ) 1) by rwa [uIcc_of_le zero_le_one])
    have h := intervalIntegral.integral_eq_sub_of_hasDerivAt (f := γ)
      (by rwa [uIcc_of_le zero_le_one]) hv'
    rw [dist_comm,dist_eq_norm,← h]
    exact (intervalIntegral.norm_integral_le_integral_norm zero_le_one).trans
      (intervalIntegral.integral_mono_on zero_le_one hv'.norm (D.speed_integrable hc hv)
        (fun t _ => (D.speed_bounds _ _).1))
  | reverse _ h => rwa [dist_comm]
  | append _ _ h k => exact (dist_triangle _ _ _).trans (add_le_add h k)

def pathDist (x y : H) := sInf {c | D.Route x y c}

omit [CompleteSpace H] in
lemma path_nonempty (x y : H) : {c | D.Route x y c}.Nonempty := by
  obtain ⟨c,h,_⟩ := D.straight x y
  exact ⟨c,h⟩

lemma path_le {x y : H} {c : ℝ} (h : D.Route x y c) : D.pathDist x y ≤ c :=
  csInf_le (s := {c | D.Route x y c}) ⟨dist x y,fun _ p => D.length_lower p⟩ h

theorem metric_bounds (x y : H) : dist x y ≤ D.pathDist x y ∧ D.pathDist x y ≤ 2*dist x y := by
  obtain ⟨_,p,h⟩ := D.straight x y
  exact ⟨le_csInf (D.path_nonempty x y) (fun _ q => D.length_lower q),(D.path_le p).trans h⟩

omit [CompleteSpace H] in
theorem path_symm (x y : H) : D.pathDist x y = D.pathDist y x := by
  unfold pathDist
  apply congrArg sInf
  ext c
  exact ⟨fun h => Route.reverse h,fun h => Route.reverse h⟩

theorem path_triangle (x y z : H) : D.pathDist x z ≤ D.pathDist x y + D.pathDist y z := by
  apply sub_le_iff_le_add.mp
  apply le_csInf (D.path_nonempty x y)
  intro c p
  rw [sub_le_iff_le_add,add_comm,← sub_le_iff_le_add]
  apply le_csInf (D.path_nonempty y z)
  intro e q
  rw [sub_le_iff_le_add,add_comm]
  exact D.path_le (Route.append p q)

end Radial.Data

end SymmetryOrder

end
