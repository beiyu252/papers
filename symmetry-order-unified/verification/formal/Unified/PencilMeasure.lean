import Unified.FinitePencil
import Mathlib.MeasureTheory.Integral.RieszMarkovKakutani.Real

/-! Weak limits on the compact spectral axis. An ultrafilter refining the
directed limit is shared by all test functions, including all priors. -/
noncomputable section
namespace Unified.Pencil
open Set Filter Topology MeasureTheory CompactlySupported CompactlySupportedContinuousMap

variable {ι : Type*} (F : ι → Packet) (U : Ultrafilter ι)

theorem bounded_eval (L : Packet) (f : Axis → ℝ) {C : ℝ} (b : ∀ x, ‖f x‖ ≤ C) :
    |L.eval f| ≤ 2*C := by
  unfold Packet.eval
  apply (Finset.abs_sum_le_sum_abs _ _).trans
  rw [← mass L,Finset.sum_mul]
  apply Finset.sum_le_sum
  intro i _
  rw [abs_mul,abs_of_nonneg (L.pos i),← Real.norm_eq_abs]
  exact mul_le_mul_of_nonneg_left (b _) (L.pos i)

theorem bounded_limit (f : C_c(Axis,ℝ)) :
    ∃ a, Tendsto (fun i => (F i).eval f) (U : Filter ι) (𝓝 a) := by
  obtain ⟨C,b⟩ := isCompact_univ.exists_bound_of_continuousOn f.continuous.continuousOn
  let e := fun i => (F i).eval f
  have sub : (Ultrafilter.map e U : Filter ℝ) ≤ 𝓟 (Icc (-(2*C)) (2*C)) := by
    rw [Ultrafilter.coe_map,le_principal_iff,mem_map]
    exact mem_of_superset univ_mem fun i _ =>
      abs_le.mp (bounded_eval (F i) f (fun x => b x (mem_univ _)))
  obtain ⟨a,_,h⟩ := isCompact_Icc.ultrafilter_le_nhds _ sub
  rw [Ultrafilter.coe_map] at h
  exact ⟨a,h⟩

theorem limit_functional :
    ∃ Λ : C_c(Axis,ℝ) →ₚ[ℝ] ℝ, ∀ f : C_c(Axis,ℝ),
      Tendsto (fun i => (F i).eval f) (U : Filter ι) (𝓝 (Λ f)) := by
  choose a ha using bounded_limit F U
  let L : C_c(Axis,ℝ) →ₗ[ℝ] ℝ := {
    toFun := a
    map_add' f g := by
      apply tendsto_nhds_unique (ha (f+g))
      refine ((ha f).add (ha g)).congr' (Eventually.of_forall fun i => ?_)
      simp only [Packet.eval,add_apply,mul_add,Finset.sum_add_distrib]
    map_smul' c f := by
      simp only [RingHom.id_apply,smul_eq_mul]
      apply tendsto_nhds_unique (ha (c • f))
      refine ((ha f).const_mul c).congr' (Eventually.of_forall fun i => ?_)
      simp only [Packet.eval,smul_apply,smul_eq_mul,Finset.mul_sum]
      exact Finset.sum_congr rfl fun j _ => mul_left_comm _ _ _
  }
  have pos : ∀ f, 0 ≤ f → 0 ≤ L f := by
    intro f hf
    exact ge_of_tendsto (ha f) (Eventually.of_forall fun i =>
      Finset.sum_nonneg fun j _ => mul_nonneg ((F i).pos j) (hf _))
  exact ⟨PositiveLinearMap.mk₀ L pos,ha⟩

theorem weak_limit :
    ∃ μ : Measure Axis, IsFiniteMeasure μ ∧ ∀ f : Axis → ℝ, Continuous f →
      Tendsto (fun i => (F i).eval f) (U : Filter ι) (𝓝 (∫ x, f x ∂μ)) := by
  obtain ⟨Λ,hΛ⟩ := limit_functional F U
  let μ := RealRMK.rieszMeasure Λ
  have lim (f : Axis → ℝ) (hf : Continuous f) :
      Tendsto (fun i => (F i).eval f) (U : Filter ι) (𝓝 (∫ x, f x ∂μ)) := by
    let g : C_c(Axis,ℝ) := ContinuousMap.liftCompactlySupported ⟨f,hf⟩
    change Tendsto (fun i => (F i).eval g) _ (𝓝 (∫ x, g x ∂RealRMK.rieszMeasure Λ))
    rw [RealRMK.integral_rieszMeasure]
    exact hΛ g
  refine ⟨μ,?_,lim⟩
  have h : ∫ _x : Axis, (1:ℝ) ∂μ = 2 := by
    refine tendsto_nhds_unique (lim _ continuous_const) ?_
    simpa only [Packet.eval,mul_one,mass] using
      (tendsto_const_nhds (x := (2:ℝ)) (f := (U : Filter ι)))
  rw [integral_const,smul_eq_mul,mul_one,Measure.real] at h
  exact ⟨lt_top_iff_ne_top.mpr fun he => by simp [he] at h⟩

end Unified.Pencil
