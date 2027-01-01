import Unified.AnalyticTolerance

/-! A strictly positive tolerance can be decisive. Its values away
from the limit need no regularity. -/
noncomputable section
namespace Unified.Nearby

open Set Filter Topology Matrix SymmetryOrderLaw Contact Tolerance
open scoped ComplexOrder Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I]
  {L : Mat I →ₗ[ℝ] Mat I} {A : ℝ → Mat I} {X Y : Mat I}
  {a c δ : ℝ} {f g ε : ℝ → ℝ} {J S : Set ℝ}

open Sampling Window Realization

variable {η : ℝ → ℝ}

def rapid (a t : ℝ) : ℝ := Real.exp (-(|t-a|)⁻¹)

theorem rapid_pos (a t : ℝ) : 0 < rapid a t := Real.exp_pos _

theorem rapid_small (s : ∃ᶠ t in 𝓝[≠] a, t ∈ S) :
    SmallAt S (rapid a) a := by
  intro n
  have ht : Tendsto (fun t => t-a) (𝓝[≠] a) (𝓝[≠] 0) := by
    refine tendsto_nhdsWithin_iff.mpr ⟨?_,?_⟩
    · simpa only [sub_self] using (tendsto_id.mono_left
        (nhdsWithin_le_nhds (s := {a}ᶜ) (a := a))).sub_const a
    · filter_upwards [self_mem_nhdsWithin] with t ht
      exact sub_ne_zero.mpr ht
  have g : Tendsto (fun t => |t-a|⁻¹) (𝓝[≠] a) atTop :=
    tendsto_inv_nhdsGT_zero.comp (tendsto_abs_nhdsNE_zero.comp ht)
  have e := ((Real.tendsto_pow_mul_exp_neg_atTop_nhds_zero n).comp g).eventually
    (gt_mem_nhds zero_lt_one)
  apply (s.and_eventually (e.and self_mem_nhdsWithin)).mono
  rintro t ⟨m,w,h⟩
  have p := pow_pos (abs_pos.mpr (sub_ne_zero.mpr h)) n
  change |t-a|⁻¹ ^ n * rapid a t < 1 at w
  rw [inv_pow,inv_mul_lt_iff₀ p,mul_one] at w
  exact ⟨m,w.le⟩

theorem positive_choice (bd : Bornology.IsBounded S) (h : S.Infinite) :
    ∃ ε : ℝ → ℝ, (∀ t, 0 < ε t) ∧ ∃ a, SmallAt S (joint ε ε) a := by
  obtain ⟨a,w⟩ := bounded_samples bd h
  refine ⟨rapid a,rapid_pos a,a,?_⟩
  rw [show joint (rapid a) (rapid a) = rapid a by funext t; simp [joint]]
  exact rapid_small w

end Unified.Nearby
