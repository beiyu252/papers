import SymmetryOrder.Directional.Subspace
import Mathlib.Analysis.Calculus.ContDiff.Basic

noncomputable section

open Set
open scoped Interval

namespace SymmetryOrder.Directional.Response

variable {X : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]
    {s t : ℝ}

/-!
# A finite response bound from the differential law

The union of segments joining two continuous trajectories on a
clock interval is compact, even in infinite dimension.
-/

theorem tube {x y : ℝ → X} {F : X → X} {N : ℝ → ℝ}
    (hf : ContDiff ℝ 1 F) (hx : ContinuousOn x [[s,t]]) (hy : ContinuousOn y [[s,t]])
    (hn : ContinuousOn N [[s,t]]) :
    ∃ C : ℝ, 0 < C ∧ ∀ u ∈ [[s,t]],
      ‖N u • (F (x u) - F (y u))‖ ≤ C * ‖x u-y u‖ := by
  let J := [[s,t]] ×ˢ Icc (0:ℝ) 1
  let z : ℝ × ℝ → X := fun p => (1-p.2) • y p.1 + p.2 • x p.1
  have hz : ContinuousOn z J := by
    have hfst : MapsTo Prod.fst J [[s,t]] := fun _ a => a.1
    have sx := hx.comp continuous_fst.continuousOn hfst
    have sy := hy.comp continuous_fst.continuousOn hfst
    exact ((continuous_const.sub continuous_snd).continuousOn.smul sy).add
      (continuous_snd.continuousOn.smul sx)
  have hJ : IsCompact J := isCompact_uIcc.prod isCompact_Icc
  obtain ⟨c,hc⟩ := (hJ.image_of_continuousOn hz).exists_bound_of_continuousOn
    (hf.continuous_fderiv le_rfl).continuousOn
  obtain ⟨m,hm⟩ := isCompact_uIcc.exists_bound_of_continuousOn hn
  refine ⟨|m| * |c|+1,by positivity,?_⟩
  intro u hu
  have bd : ∀ p ∈ _root_.segment ℝ (y u) (x u), ‖fderiv ℝ F p‖ ≤ |c| := by
    rw [segment_eq_image]
    rintro _ ⟨v,hv,rfl⟩
    exact (hc _ ⟨(u,v),⟨hu,hv⟩,rfl⟩).trans (le_abs_self _)
  have a := (convex_segment (𝕜 := ℝ) (y u) (x u)).norm_image_sub_le_of_norm_fderiv_le
    (fun x _ => hf.differentiable le_rfl x) bd (left_mem_segment ..) (right_mem_segment ..)
  rw [norm_smul]
  calc
    _ ≤ |m| * (|c| * ‖x u-y u‖) :=
      mul_le_mul ((hm u hu).trans (le_abs_self _)) a (norm_nonneg _) (abs_nonneg _)
    _ ≤ _ := by rw [← mul_assoc]; gcongr; linarith

theorem silent_curve {z : ℝ → X} {C : ℝ} (hc : 0 < C)
    (h : ∀ u ∈ [[s,t]], ∃ v, HasDerivAt z v u ∧ ‖v‖ ≤ C * ‖z u‖)
    (eq : z s = 0) : z t = 0 := by
  obtain ⟨m,hm⟩ := isCompact_uIcc.exists_bound_of_continuousOn
    (f := z) (s := [[s,t]]) fun u hu => (h u hu).choose_spec.1.continuousAt.continuousWithinAt
  let r := (|m|+1)⁻¹
  have hp : 0 < r := by unfold r; positivity
  let d : ℕ → Unit → ℝ → ℝ := fun _ _ u => ‖r • z u‖
  have e : Estimate [[s,t]] (fun _ => C) d := by
    constructor
    · intro u hu n i
      rw [show d n i u = ‖r • z u‖ from rfl,abs_of_nonneg (norm_nonneg _),norm_smul,
        Real.norm_eq_abs,abs_of_pos hp]
      have h₁ : ‖z u‖ ≤ |m|+1 := by linarith [hm u hu,le_abs_self m]
      exact (inv_mul_le_iff₀ (by positivity : 0 < |m|+1)).2 (by rwa [mul_one])
    intro a ha b hb n i M hM bnd
    rw [mul_right_comm]
    apply difference (f := fun u => r • z u)
    intro u hu
    obtain ⟨v,hv,hb'⟩ := h u (uIcc_subset_uIcc ha hb hu)
    have q := bnd u hu ()
    change |‖r • z u‖| ≤ M at q
    rw [abs_of_nonneg (norm_nonneg _),norm_smul] at q
    refine ⟨_,hv.const_smul r,?_⟩
    rw [norm_smul]
    have h' := mul_le_mul_of_nonneg_left hb' (norm_nonneg r)
    rw [mul_left_comm] at h'
    exact h'.trans (mul_le_mul_of_nonneg_left q hc.le)
  have rC : Rates (fun _ => C) := ⟨fun _ => hc,monotone_const⟩
  have hi : Silent d s := by intro n i; simp [d,eq]
  have hc' : ceiling (fun _ => C) C :=
    fun n => le_mul_of_one_le_right hc.le (by simp)
  have ht := propagate rC e (Set.Subset.refl _) hi (divergent rC hc hc') 0 ()
  exact (smul_eq_zero.mp (norm_eq_zero.mp ht)).resolve_left hp.ne'

end SymmetryOrder.Directional.Response
