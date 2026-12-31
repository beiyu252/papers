import Unified.SheetContinuation
import Mathlib.Topology.LocallyConstant.Basic

/-!
Use the logarithm plane as the parameter of paths. On a disc in this
plane a weighted sum of continued logarithms starting at the prescribed
height stays equal to the identity by local injectivity and continuation.
This makes the two directions of transport symmetric.
-/
noncomputable section
namespace Unified.LogPeriods

open Filter Topology Finset BranchModel Metric

variable {I : Type} [Fintype I] {P : I → Curve} {k : I → ℤ}
  {c z v : ℂ} {L : I → ℂ → ℂ} {U V : Set ℂ}

theorem exp_identity {f : ℂ → ℂ} (hc : ContinuousAt f v) (hv : f v = v)
    (he : ∀ᶠ u in 𝓝 v, Complex.exp (f u) = Complex.exp u) : f =ᶠ[𝓝 v] id := by
  let d (u : ℂ) := f u - u
  have h : ContinuousAt (fun u => (d u).im) v :=
    Complex.continuous_im.continuousAt.comp (hc.sub continuousAt_id)
  have e : (d v).im = 0 := by simp [d,hv]
  have near : ∀ᶠ u in 𝓝 v, (d u).im ∈ Set.Ioo (-Real.pi) Real.pi :=
    h.eventually (isOpen_Ioo.mem_nhds (by dsimp only; rw [e]; exact ⟨neg_neg_of_pos Real.pi_pos,Real.pi_pos⟩))
  filter_upwards [near,he] with u hu h'
  have hz : Complex.exp (d u) = 1 := by
    unfold d
    rw [Complex.exp_sub,h',div_self (Complex.exp_ne_zero _)]
  have hlog := Complex.log_exp hu.1 hu.2.le
  rw [hz,Complex.log_one] at hlog
  exact sub_eq_zero.mp hlog.symm

theorem height_identity (ho : IsOpen V) (hc : IsPreconnected V) (hv : v ∈ V)
    (he : height k L (Complex.exp v) = v)
    (hl : ∀ w ∈ V, Sheet P k c (Complex.exp w) L) :
    ∀ w ∈ V, height k L (Complex.exp w) = w := by
  let f := height k L ∘ Complex.exp
  have an : AnalyticOnNhd ℂ f V := fun w hw =>
    (height_hol k (hl w hw).hol).comp analyticAt_cexp
  have h : ∀ᶠ u in 𝓝 v, Complex.exp (f u) = Complex.exp u := by
    filter_upwards [ho.mem_nhds hv] with u hu
    exact (hl u hu).product.self_of_nhds
  have e := exp_identity (an v hv).continuousAt he h
  exact fun _ hw => an.eqOn_of_preconnected_of_eventuallyEq analyticOnNhd_id hc hv e hw

theorem transport (ou : IsOpen U) (cu : IsPreconnected U) (cover : ∀ i, Extends (P i) U)
    (ov : IsOpen V) (cv : IsPreconnected V) (sub : Set.MapsTo Complex.exp V U)
    (hv : v ∈ V) (hr : ∀ i, Regular (P i) (Complex.exp v))
    (l : Lift P k c (Complex.exp v) v) :
    ∀ w ∈ V, Lift P k c (Complex.exp w) w := by
  obtain ⟨F,hf,he⟩ := l
  obtain ⟨M,hM,hs⟩ := extend_sheet ou cu (sub hv) hr cover hf
  have eq : height k M (Complex.exp v) = v := by simpa only [height,hM] using he
  have val := height_identity ov cv hv eq (fun _ hw => hs _ (sub hw))
  exact fun w hw => ⟨M,hs _ (sub hw),val w hw⟩

theorem local_transport (hr : ∀ i, Regular (P i) (Complex.exp v)) (k : I → ℤ) (c : ℂ) :
    ∀ᶠ w in 𝓝 v, (∀ i, Regular (P i) (Complex.exp w)) →
      (Lift P k c (Complex.exp w) w ↔ Lift P k c (Complex.exp v) v) := by
  choose S ns ex using fun i => neighborhood (hr i)
  have n : (⋂ i, S i) ∈ 𝓝 (Complex.exp v) := iInter_mem.mpr ns
  obtain ⟨r,rp,rs⟩ := Metric.mem_nhds_iff.mp n
  let U := ball (Complex.exp v) r
  have cov (i) : Extends (P i) U :=
    BranchModel.restrict (ex i) (rs.trans (Set.iInter_subset S i))
  have h : Complex.exp ⁻¹' U ∈ 𝓝 v := Complex.continuous_exp.continuousAt (ball_mem_nhds _ rp)
  obtain ⟨d,dp,ds⟩ := Metric.mem_nhds_iff.mp h
  have tr := transport (v := v) (U := U) isOpen_ball (convex_ball _ _).isPreconnected cov
    (V := ball v d) isOpen_ball (convex_ball _ _).isPreconnected (Set.mapsTo_iff_subset_preimage.mpr ds)
    (k := k) (c := c)
  have hv : v ∈ ball v d := mem_ball_self dp
  filter_upwards [ball_mem_nhds v dp] with w hw rw'
  exact ⟨fun e => transport isOpen_ball (convex_ball _ _).isPreconnected cov
    isOpen_ball (convex_ball _ _).isPreconnected (Set.mapsTo_iff_subset_preimage.mpr ds)
    hw rw' e _ hv,fun e => tr hv hr e _ hw⟩

end Unified.LogPeriods
