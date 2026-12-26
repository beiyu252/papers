import SymmetryOrder.Core
import Mathlib.MeasureTheory.Measure.Haar.Unique
import Mathlib.MeasureTheory.Integral.Bochner.ContinuousLinearMap
import Mathlib.Analysis.InnerProductSpace.Calculus

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Projection

/-!
# Theorem 1. Haar average, orthogonal components and isometries

For a complex Hilbert space use its underlying real normed space in the
Bochner integral. There is no finite dimensionality restriction.
-/

section
variable {𝕜 H : Type*} [RCLike 𝕜] [NormedAddCommGroup H] [InnerProductSpace 𝕜 H]

theorem iff_isometry (P Q : H → H) (W : H →ₗ[𝕜] H)
    (hp : ∀ x, inner 𝕜 (P x) (x-P x) = 0) (hq : ∀ x, inner 𝕜 (Q x) (x-Q x) = 0) :
    (∀ x, ‖Q (W x)‖^2 + ‖W x-Q (W x)‖^2 = ‖P x‖^2 + ‖x-P x‖^2) ↔ Isometry W := by
  simp_rw [fun x => SymmetryOrder.split Q x (hq x),fun x => SymmetryOrder.split P x (hp x)]
  constructor
  · intro h
    apply Isometry.of_dist_eq
    intro x y
    rw [dist_eq_norm,dist_eq_norm,← map_sub]
    exact (sq_eq_sq₀ (norm_nonneg _) (norm_nonneg _)).mp (h (x-y))
  · intro h x
    have he := h.dist_eq x 0
    rw [map_zero,dist_zero_right,dist_zero_right] at he
    exact congrArg (fun a : ℝ => a^2) he

variable {G : Type*} [Group G] [MeasurableSpace G] [MeasurableMul G]
  [TopologicalSpace G] [OpensMeasurableSpace G] [CompactSpace G]
  [NormedSpace ℝ H] [CompleteSpace H]

structure Action (G : Type*) [Group G] [TopologicalSpace G]
    (𝕜 H : Type*) [RCLike 𝕜] [NormedAddCommGroup H] [InnerProductSpace 𝕜 H] where
  V : G → H →ₗᵢ[𝕜] H
  mult : ∀ g h x, V (g*h) x = V g (V h x)
  orbit : ∀ x, Continuous (fun g => V g x)

namespace Action
variable (A : Action G 𝕜 H) (μ : Measure G) [IsProbabilityMeasure μ] [μ.IsMulLeftInvariant]

def P (x : H) : H := ∫ g, A.V g x ∂μ

omit [MeasurableMul G] [μ.IsMulLeftInvariant] [CompleteSpace H] [NormedSpace ℝ H] in
lemma integrable (x : H) : Integrable (fun g => A.V g x) μ :=
  (A.orbit x).integrable_of_hasCompactSupport (HasCompactSupport.of_compactSpace _)

theorem invariant (x : H) (h : G) : A.V h (A.P μ x) = A.P μ x := by
  have ht := (A.V h).toContinuousLinearMap.integral_comp_comm (A.integrable μ x)
  calc
    _ = ∫ g, A.V h (A.V g x) ∂μ := ht.symm
    _ = ∫ g, A.V (h*g) x ∂μ := integral_congr_ae (Eventually.of_forall fun _ => (A.mult _ _ _).symm)
    _ = _ := integral_mul_left_eq_self (fun g => A.V g x) h

theorem fixed (x : H) : A.P μ x = x ↔ ∀ h, A.V h x = x := by
  constructor
  · intro hx h
    simpa [hx] using A.invariant μ x h
  · intro h
    simp [P,h]

theorem idempotent (x : H) : A.P μ (A.P μ x) = A.P μ x :=
  (A.fixed μ _).mpr (A.invariant μ x)

omit [MeasurableMul G] [μ.IsMulLeftInvariant] in
lemma pair (x y : H) :
    ∫ g, inner 𝕜 x (A.V g y) ∂μ = inner 𝕜 x (A.P μ y) :=
  (innerSL 𝕜 x).integral_comp_comm (A.integrable μ y)

theorem fixed_pair (x y : H) : inner 𝕜 (A.P μ x) (A.P μ y) = inner 𝕜 (A.P μ x) y := by
  rw [← A.pair]
  have hh (g : G) : inner 𝕜 (A.P μ x) (A.V g y) = inner 𝕜 (A.P μ x) y := by
    simpa [A.invariant μ x g] using (A.V g).inner_map_map (A.P μ x) y
  simp [hh]

theorem self_adjoint (x y : H) : inner 𝕜 (A.P μ x) y = inner 𝕜 x (A.P μ y) := by
  rw [← A.fixed_pair,← inner_conj_symm,← inner_conj_symm x, A.fixed_pair]

theorem orthogonal (x : H) : inner 𝕜 (A.P μ x) (x - A.P μ x) = 0 := by
  rw [inner_sub_right,A.fixed_pair,sub_self]

theorem sum (x : H) : ‖A.P μ x‖^2 + ‖x-A.P μ x‖^2 = ‖x‖^2 :=
  SymmetryOrder.split _ _ (A.orthogonal μ x)

omit [MeasurableMul G] [μ.IsMulLeftInvariant] in
def linear : H →ₗ[𝕜] H where
  toFun := A.P μ
  map_add' := by
    intro x y
    simp only [P,map_add]
    exact integral_add (A.integrable μ x) (A.integrable μ y)
  map_smul' := by
    intro c x
    simp only [P,map_smul,RingHom.id_apply]
    exact integral_smul _ _

theorem contraction (x : H) : ‖A.P μ x‖ ≤ ‖x‖ := by
  apply (sq_le_sq₀ (norm_nonneg _) (norm_nonneg _)).mp
  exact (le_add_of_nonneg_right (sq_nonneg _)).trans (A.sum μ x).le

theorem distance (x : H) :
    ‖x-A.P μ x‖^2 = (1/2:ℝ)*∫ g, ‖x-A.V g x‖^2 ∂μ := by
  have hi : Integrable (fun g => inner 𝕜 x (A.V g x)) μ :=
    (innerSL 𝕜 x).integrable_comp (A.integrable μ x)
  have hi' : Integrable (fun g => RCLike.re (inner 𝕜 x (A.V g x))) μ := hi.re
  have hp : RCLike.re (inner 𝕜 x (A.P μ x)) = ‖A.P μ x‖^2 := by
    rw [← A.self_adjoint,← A.fixed_pair,inner_self_eq_norm_sq]
  have hs (g : G) : ‖x-A.V g x‖^2 = ‖x‖^2 -
      2*RCLike.re (inner 𝕜 x (A.V g x)) + ‖x‖^2 := by
    rw [norm_sub_sq (𝕜 := 𝕜),(A.V g).norm_map]
  simp_rw [hs]
  rw [integral_add ((integrable_const _).sub' (hi'.const_mul _)) (integrable_const _),
    integral_sub (integrable_const _) (hi'.const_mul _),integral_const_mul,integral_re hi,
    A.pair,hp]
  simp
  linarith [A.sum μ x]

end Action
end

section
variable {H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℝ H]

theorem rates (P : H →L[ℝ] H) (h : ∀ x y, inner ℝ (P x) (P y) = inner ℝ (P x) y)
    {f : ℝ → H} {v : H} {t : ℝ} (hd : HasDerivAt f v t)
    (constant : ∀ᶠ s in 𝓝 t, ‖f s‖ = ‖f t‖) :
    HasDerivAt (fun s => ‖P (f s)‖^2) (2*inner ℝ (P (f t)) v) t ∧
    HasDerivAt (fun s => ‖f s-P (f s)‖^2) (-(2*inner ℝ (P (f t)) v)) t := by
  have hp := (P.hasFDerivAt.comp_hasDerivAt t hd).norm_sq
  simp only [Function.comp_apply,h] at hp
  refine ⟨hp,?_⟩
  apply (hp.const_sub (‖f t‖^2)).congr_of_eventuallyEq
  filter_upwards [constant] with s hs
  have ho : inner ℝ (P (f s)) (f s-P (f s)) = 0 := by rw [inner_sub_right,h,sub_self]
  have he := SymmetryOrder.split P _ ho
  change _ = ‖f t‖^2 - ‖P (f s)‖^2
  linarith [congrArg (fun a : ℝ => a^2) hs]

end

end Projection

end SymmetryOrder

end
