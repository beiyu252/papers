import Unified.QuantumGravity

/-! Trace-reversed test pairing in four flat dimensions.
The scalar product need agree with integration only when one argument
is a compact test. No integration of two general histories is needed. -/
noncomputable section
namespace Unified.Einstein
open Finset

variable {E : Type*} [AddCommGroup E] [Module ℝ E]
  (d : Axis → E →ₗ[ℝ] E)

structure Testing (d : Axis → E →ₗ[ℝ] E) where
  tests : Submodule ℝ E
  stable : ∀ i, ∀ f ∈ tests, d i f ∈ tests
  pair : E →ₗ[ℝ] E →ₗ[ℝ] ℝ
  symmetric : ∀ f h, pair f h = pair h f
  parts : ∀ i, ∀ f ∈ tests, ∀ h, pair (d i f) h = -pair f (d i h)

variable {d} (B : Testing d)

def contraction (f : TensorField E) : E := ∑ i, sign i • f i i

def vect (v w : VectorField E) : ℝ :=
  ∑ i, sign i * B.pair (v i) (w i)

def plain (f h : TensorField E) : ℝ :=
  ∑ i, ∑ j, sign i * sign j * B.pair (f i j) (h i j)

def probe (f h : TensorField E) : ℝ :=
  plain B f h - (1/2:ℝ) * B.pair (contraction f) (contraction h)

theorem contraction_sub (f h : TensorField E) :
    contraction (f-h) = contraction f - contraction h := by
  simp [contraction,smul_sub,sum_sub_distrib]

theorem probe_sub (f g h : TensorField E) :
    probe B (f-g) h = probe B f h - probe B g h := by
  simp only [probe,plain,contraction_sub,Pi.sub_apply,map_sub,LinearMap.sub_apply,mul_sub,
    sum_sub_distrib]
  ring

theorem probe_symm (f h : TensorField E) : probe B f h = probe B h f := by
  unfold probe plain
  rw [B.symmetric (contraction f)]
  congr 1
  refine sum_congr rfl fun i _ => sum_congr rfl fun j _ => ?_
  rw [B.symmetric (f i j)]

theorem vect_symm (v w : VectorField E) : vect B v w = vect B w v := by
  refine sum_congr rfl fun i _ => ?_
  rw [B.symmetric (v i)]

theorem gauge_trace (w : VectorField E) :
    contraction (gauge d w) = (-2:ℝ) • divergence d w := by
  have diag (i : Axis) : sign i • gauge d w i i =
      sign i • d i (w i) + sign i • d i (w i) - divergence d w := by
    simp [gauge,metricTerm,smul_sub,smul_add,smul_smul,sign_sq]
  rw [contraction]
  simp_rw [diag]
  rw [sum_sub_distrib,sum_add_distrib,sum_const,card_univ]
  change divergence d w + divergence d w - (4:ℕ) • divergence d w = _
  module

theorem contract_trace (f : TensorField E) (x : E) :
    plain B f (fun i j => metricTerm i j x) = B.pair (contraction f) x := by
  simp only [plain,contraction,map_sum,LinearMap.sum_apply]
  refine sum_congr rfl fun i _ => ?_
  rw [sum_eq_single i]
  · simp [metricTerm,sign_sq]
  · intro j _ h
    simp [metricTerm,Ne.symm h]
  · simp

theorem probe_gauge (f : TensorField E) (sym : SymmetricField f) (w : VectorField E) :
    probe B f (gauge d w) = 2 * ∑ i, ∑ j, sign i * sign j * B.pair (f i j) (d i (w j)) := by
  have swap : ∑ i, ∑ j, sign i * sign j * B.pair (f i j) (d j (w i)) =
      ∑ i, ∑ j, sign i * sign j * B.pair (f i j) (d i (w j)) := by
    rw [sum_comm]
    refine sum_congr rfl fun i _ => sum_congr rfl fun j _ => ?_
    rw [mul_comm (sign j),sym j i]
  have tr := contract_trace B f (divergence d w)
  unfold plain at tr
  rw [probe,gauge_trace]
  simp only [plain,gauge,map_sub,map_add,map_smul,smul_eq_mul,mul_sub,mul_add,
    sum_sub_distrib,sum_add_distrib]
  rw [tr,swap]
  ring

end Unified.Einstein
