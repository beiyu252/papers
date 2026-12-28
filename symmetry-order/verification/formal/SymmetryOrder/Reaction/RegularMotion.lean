import SymmetryOrder.Reaction.SmoothPressure

noncomputable section

open Set Filter Topology Real
open scoped ContDiff

namespace SymmetryOrder.Reaction.Spectrum

/-!
# Well-posed radius equation at each fixed value of the control

The parameter is a sector of the isolated apparatus. It stays
fixed on a trajectory. The speed is a smooth function of radius,
including where the two speeds meet to infinite order.
-/

structure Radius (j : Bool) (J : Set ℝ) where
  a : ℝ → ℝ
  op : IsOpen J
  interval : IsPreconnected J
  zero : 0 ∈ J
  start : a 0 = 1
  size : ∀ t ∈ J, 0 < a t
  move : ∀ t ∈ J, HasDerivAt a (speed j (a t)) t

namespace Radius

variable {j : Bool} {J : Set ℝ} (P : Radius j J)

theorem exist (j : Bool) :
    ∃ r > (0:ℝ), Nonempty (Radius j (Ioo (-r) r)) := by
  have sk : ContDiffAt ℝ 1 (speed j) 1 := (smooth_speed j).contDiffAt.of_le (by simp)
  obtain ⟨a,e,b,hb,m⟩ := Flow.solve sk 0
  simp only [zero_sub, zero_add] at m
  have u : (0:ℝ) ∈ Ioo (-b) b := ⟨neg_lt_zero.mpr hb,hb⟩
  have d (t : ℝ) (ht : t ∈ Ioo (-b) b) : HasDerivAt a (speed j (a t)) t :=
    Flow.remove m (fun _ _ => rfl) ht
  have g : ∀ᶠ t in 𝓝 0, 0 < a t :=
    (d 0 u).continuousAt.eventually (lt_mem_nhds (by rw [e]; exact one_pos))
  obtain ⟨r,hr,q⟩ := Metric.eventually_nhds_iff.mp g
  refine ⟨min b r, lt_min hb hr, ⟨a,isOpen_Ioo,isPreconnected_Ioo,
    ⟨neg_lt_zero.mpr (lt_min hb hr),lt_min hb hr⟩,e,?_,?_⟩⟩
  · intro t ht
    apply q
    rw [Real.dist_eq,sub_zero,abs_lt]
    exact ⟨lt_of_le_of_lt (neg_le_neg (min_le_right _ _)) ht.1,ht.2.trans_le (min_le_right _ _)⟩
  · intro t ht
    exact d t ⟨lt_of_le_of_lt (neg_le_neg (min_le_left _ _)) ht.1,ht.2.trans_le (min_le_left _ _)⟩

theorem unique (Q : Radius j J) : EqOn P.a Q.a J := by
  have z (R : Radius j J) : Flow.motion J (speed j) R.a 0 := by
    intro t ht
    simpa only [Pi.zero_apply,add_zero] using R.move t ht
  exact Flow.isolated (fun _ _ => (smooth_speed j).contDiffAt.of_le (by simp))
    P.op P.interval (z P) (z Q) (fun _ _ => rfl) (fun _ _ => rfl) P.zero
    (P.start.trans Q.start.symm)

theorem smooth : ContDiffOn ℝ ∞ P.a J := by
  have d : DifferentiableOn ℝ P.a J := fun t ht =>
    (P.move _ ht).differentiableAt.differentiableWithinAt
  refine contDiffOn_infty.mpr ?_
  intro n
  induction n with
  | zero => simpa using d.continuousOn
  | succ n ih =>
    rw [Nat.cast_succ,contDiffOn_succ_iff_deriv_of_isOpen P.op]
    refine ⟨d,by simp,?_⟩
    have f := ((smooth_speed j).of_le
      (show (n : WithTop ℕ∞) ≤ ∞ from by exact WithTop.coe_le_coe.mpr (show (n : ℕ∞) ≤ ⊤ from le_top))).comp_contDiffOn ih
    exact f.congr (fun t ht => (P.move t ht).deriv)

theorem ordered : StrictMonoOn P.a J := by
  apply strictMonoOn_of_deriv_pos P.interval.convex P.smooth.continuousOn
  intro x hx
  rw [(P.move x (interior_subset hx)).deriv]
  exact running _ _

end Radius

end SymmetryOrder.Reaction.Spectrum
