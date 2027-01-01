import Unified.SmallBudgets
import Unified.AffineDetection

/-! No positivity, normalization or Hermitian assumption is made on
the orbit even at the sample times. Each sample has a nearby witness. -/
noncomputable section
namespace Unified.Nearby

open Set Filter Topology Matrix SymmetryOrderLaw Contact Tolerance
open scoped ComplexOrder Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I]
  {L : Mat I →ₗ[ℝ] Mat I} {A : ℝ → Mat I} {X Y : Mat I}
  {a c δ : ℝ} {f g ε : ℝ → ℝ} {J S : Set ℝ}

open Incidence

def Sample (X : Mat I) (c δ : ℝ) : Prop :=
  ∃ Y : Mat I, energy (X-Y) ≤ δ^2 ∧ Close Y c δ

theorem Sample.nonneg (h : Sample X c δ) : 0 ≤ δ :=
  (abs_nonneg _).trans h.choose_spec.2.choose_spec

theorem same_matrix (v : Close X c δ) : Sample X c δ :=
  ⟨X,by simp [energy,sq_nonneg],v⟩

theorem norm_control (h : energy X ≤ δ^2) (p : 0 ≤ δ) :
    ‖X‖ ≤ (Fintype.card I : ℝ) * δ := by
  let r : NNReal := ⟨(Fintype.card I : ℝ) * δ,by positivity⟩
  change ‖X‖₊ ≤ r
  rw [Matrix.linfty_opNNNorm_def]
  refine Finset.sup_le fun i _ => ?_
  rw [← NNReal.coe_le_coe,NNReal.coe_sum]
  change ∑ j, ‖X i j‖ ≤ (Fintype.card I : ℝ) * δ
  simpa using (Finset.sum_le_sum (s := Finset.univ) (fun j _ => entry_bound h p i j))

theorem linear_value (ha : ∀ t, AnalyticAt ℝ A t) (s : SmallAt S ε a)
    (r : ∀ t ∈ S, Sample (A t) (f t) (ε t))
    (b : Mat I →L[ℝ] ℝ) {w : ℝ} (e : ∀ Y : Mat I, State Y → b Y = w) (t : ℝ) :
    b (A t) = w := by
  have g : AnalyticOnNhd ℝ (fun u => b (A u) - w) univ :=
    fun u _ => ((b.analyticAt _).comp (ha u)).fun_sub analyticAt_const
  have z : ∀ᶠ u in 𝓝 a, b (A u) - w = 0 := by
    by_contra ne
    obtain ⟨n,h⟩ := minimum_power (g a (mem_univ _)) ne
    obtain ⟨u,⟨m,l⟩,lt⟩ := (((scaled s (K := ‖b‖ * (Fintype.card I : ℝ))
      (by positivity)) n).and_eventually h).exists
    obtain ⟨Y,d,q⟩ := r u m
    have bnd := (b.le_opNorm (A u-Y)).trans (mul_le_mul_of_nonneg_left
      (norm_control d (r _ m).nonneg) (norm_nonneg _))
    rw [map_sub,e Y q.choose,Real.norm_eq_abs,← mul_assoc] at bnd
    exact lt.not_ge (bnd.trans l)
  have u := g.eqOn_of_preconnected_of_frequently_eq (analyticOnNhd_const (v := 0))
    isPreconnected_univ (mem_univ a) (z.filter_mono nhdsWithin_le_nhds).frequently
  exact sub_eq_zero.mp (u (mem_univ t))

theorem affine (ha : ∀ t, AnalyticAt ℝ A t) (s : SmallAt S ε a)
    (r : ∀ t ∈ S, Sample (A t) (f t) (ε t)) : AffineState A := by
  intro t
  refine ⟨defect_zero.mp ?_,linear_value ha s r (realTrace I) (fun _ v => v.2) t⟩
  by_contra ne
  obtain ⟨b,h⟩ := dual ne
  have z := linear_value ha s r (b.comp (defect I).toContinuousLinearMap)
    (w := 0) (fun Y v => by
      change b (defect I Y) = 0
      rw [defect_zero.mpr v.1.1,map_zero]) t
  exact one_ne_zero (h.symm.trans z)

end Unified.Nearby
