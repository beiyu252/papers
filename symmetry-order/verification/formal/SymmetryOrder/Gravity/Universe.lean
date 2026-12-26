import SymmetryOrder.Gravity.RoundExamples
import SymmetryOrder.Gravity.NoKilling
import Mathlib.Geometry.Manifold.Instances.Sphere
import Mathlib.Geometry.Manifold.IsManifold.InteriorBoundary

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Radial

/-!
# The spatial universe of (29) as a compact manifold without boundary

The polar chart represents every point, including both poles. We work
on the unit sphere in Euclidean four-space with lengths multiplied by a.
The lapse has a single global expression in the first coordinate.
-/

open Real
open scoped ContDiff Manifold
namespace Round

abbrev E (n : ℕ) := EuclideanSpace ℝ (Fin n)
abbrev Sky := Unit 4

theorem closed_space {a : ℝ} (ha : 0 < a) :
    IsManifold (𝓡 3) ω Sky ∧ (𝓡 3).boundary Sky = ∅ ∧
    @CompactSpace Sky (intrinsic 4 ha).toPseudoMetricSpace.toUniformSpace.toTopologicalSpace ∧
    @CompleteSpace Sky (intrinsic 4 ha).toPseudoMetricSpace.toUniformSpace := by
  exact ⟨by infer_instance,ModelWithCorners.Boundaryless.boundary_eq_empty,compact 4 ha,
    complete 4 ha⟩

def join (t : ℝ) (x : E 3) : E 4 := WithLp.toLp 2 (Fin.cons t (fun i => x i))

lemma first (t : ℝ) (x : E 3) : join t x 0 = t := rfl
lemma rest (t : ℝ) (x : E 3) (i : Fin 3) : join t x i.succ = x i := by
  change Fin.cons (α := fun _ : Fin 4 => ℝ) t (fun i => x i) i.succ = _
  rw [Fin.cons_succ]

theorem join_norm (t : ℝ) (x : E 3) : ‖join t x‖^2 = t^2 + ‖x‖^2 := by
  rw [EuclideanSpace.norm_sq_eq,Fin.sum_univ_succ,first,Real.norm_eq_abs,sq_abs,
    EuclideanSpace.norm_sq_eq]
  simp only [rest]

def polar (χ : ℝ) (u : Unit 3) : Sky :=
  ⟨join (cos χ) (sin χ • u.val),by
    rw [Metric.mem_sphere,dist_zero_right]
    have he := join_norm (cos χ) (sin χ • u.val)
    rw [norm_smul,unit,mul_one,Real.norm_eq_abs,sq_abs,cos_sq_add_sin_sq] at he
    exact (sq_eq_one_iff.mp he).resolve_right (by have := norm_nonneg (join (cos χ) (sin χ • u.val));linarith)⟩

lemma axis (χ : ℝ) (u : Unit 3) : (polar χ u).val 0 = cos χ := rfl

lemma tangent_norm (u : Unit 3) (v : E 3) (h : inner ℝ u.val v = 0) (b c : ℝ) :
    ‖b • u.val + c • v‖^2 = b^2 + c^2*‖v‖^2 := by
  rw [norm_add_sq_real,real_inner_smul_left,real_inner_smul_right,h,norm_smul,norm_smul,unit,
    Real.norm_eq_abs,Real.norm_eq_abs,mul_one,mul_pow,sq_abs,sq_abs]
  ring

/-- Squared line element of the round metric in polar coordinates. -/
theorem line_element (a χ b : ℝ) (u : Unit 3) (v : E 3) (hv : inner ℝ u.val v = 0) :
    ‖a • join (-sin χ*b) ((cos χ*b) • u.val + sin χ • v)‖^2 =
      a^2 * (b^2 + sin χ^2 * ‖v‖^2) := by
  rw [norm_smul,mul_pow,Real.norm_eq_abs,sq_abs,join_norm,tangent_norm u v hv]
  linear_combination a^2*b^2*(sin_sq_add_cos_sq χ)
def tail (y : Sky) : E 3 := WithLp.toLp 2 (fun i : Fin 3 => y.val i.succ)

lemma rebuild (y : Sky) : join (y.val 0) (tail y) = y.val := by
  ext i
  refine Fin.cases ?_ (fun j => ?_) i
  · exact first _ _
  · rw [rest]; rfl

theorem cover (y : Sky) : ∃ χ ∈ Icc (0:ℝ) π, ∃ u : Unit 3, polar χ u = y := by
  have h : (y.val 0)^2 + ‖tail y‖^2 = 1 := by
    rw [← join_norm,rebuild,unit,one_pow]
  have h₀ : -1 ≤ y.val 0 := by nlinarith [sq_nonneg ‖tail y‖]
  have h₁ : y.val 0 ≤ 1 := by nlinarith [sq_nonneg ‖tail y‖]
  let χ := arccos (y.val 0)
  have hs : sin χ = ‖tail y‖ := by
    unfold χ
    rw [sin_arccos,show 1-(y.val 0)^2 = ‖tail y‖^2 by linarith,
      sqrt_sq (norm_nonneg _)]
  have e : ∃ u : Unit 3, ‖tail y‖ • u.val = tail y := by
    by_cases hz : tail y = 0
    · refine ⟨⟨EuclideanSpace.single (0:Fin 3) (1:ℝ),by simp⟩,by simp [hz]⟩
    have hn := (norm_pos_iff.mpr hz).ne'
    exact ⟨⟨‖tail y‖⁻¹ • tail y,by
      rw [Metric.mem_sphere,dist_zero_right,norm_smul,Real.norm_eq_abs,
        abs_inv,abs_norm,inv_mul_cancel₀ hn]⟩,smul_inv_smul₀ hn _⟩
  obtain ⟨u,hu⟩ := e
  refine ⟨χ,⟨arccos_nonneg _,arccos_le_pi _⟩,u,Subtype.ext ?_⟩
  change join (cos χ) (sin χ • u.val) = y.val
  rw [hs,hu,show cos χ = _ from cos_arccos h₀ h₁,rebuild]

end Round

end Radial

end SymmetryOrder

end
