import SymmetryOrder.Gravity.Intensity
import SymmetryOrder.Gravity.Volume

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Spatial

/-!
# Intrinsic signals under relabeling and change of frame (§11.2)

No radial chart, field equation, time-translation or finite-volume
hypothesis is needed for this part. The geometric data on the slices
are the curvature operators and proper volume. A fixed metric identifies
them up to a local change of orthonormal frame.
-/

open Radial

theorem sq_turn (R : SO) (K : M) : sq (turn R.val K) = sq K := by
  have e : (turn R.val K)ᵀ * turn R.val K = turn R.val (Kᵀ*K) := by
    rw [turn,turn,Matrix.transpose_mul,Matrix.transpose_mul,Matrix.transpose_transpose,
      ← Matrix.mul_assoc,← Matrix.mul_assoc,← Matrix.mul_assoc,← Matrix.mul_assoc,
      Matrix.mul_assoc (R.val * Kᵀ),Matrix.mul_eq_one_comm.mp (orth R)]
    simp [Matrix.mul_assoc]
  rw [sq,e,trace_turn,sq]

theorem rotate_channels (R : SO) (K : M) (s : ℝ) :
    symmetric s (turn R.val K) = symmetric s K ∧ ordered s (turn R.val K) = ordered s K := by
  have ha : A (turn R.val K) = A K := by rw [A,trace_turn,A]
  have hb : B (turn R.val K) = B K := by
    rw [B,B,subtract_mean,subtract_mean,sq_turn,ha]
  simp only [(eq18 _ _).1,(eq18 _ _).2,ha,hb,and_self]

def bounded (x : ℝ≥0∞) : ℝ := if x = ∞ then 1 else x.toReal / (1+x.toReal)

theorem bounded_spec (x : ℝ≥0∞) :
    bounded x ∈ Icc (0:ℝ) 1 ∧ (bounded x = 1 ↔ x = ∞) := by
  by_cases hx : x = ∞
  · simp [bounded,hx]
  have hp := x.toReal_nonneg
  have h : x.toReal/(1+x.toReal) < 1 :=
    (div_lt_one (by positivity)).mpr (by linarith)
  simp only [bounded,if_neg hx,mem_Icc]
  exact ⟨⟨by positivity,h.le⟩,iff_of_false h.ne hx⟩

theorem bounded_injective : Function.Injective bounded := by
  intro x y h
  by_cases hx : x = ∞
  · exact hx.trans ((bounded_spec y).2.mp (h.symm.trans ((bounded_spec x).2.mpr hx))).symm
  have hy : y ≠ ∞ := fun e =>
    hx ((bounded_spec x).2.mp (h.trans ((bounded_spec y).2.mpr e)))
  rw [bounded,bounded,if_neg hx,if_neg hy] at h
  have hh := (div_eq_div_iff (by positivity : 1+x.toReal ≠ 0)
    (by positivity : 1+y.toReal ≠ 0)).mp h
  exact (ENNReal.toReal_eq_toReal_iff' hx hy).mp (by linarith)

variable {X Y : Type*} [MeasurableSpace X] [MeasurableSpace Y]
    (μ : Measure X) (K : X → M) (ν : Measure Y) (L : Y → M)

def record (f : ℝ → M → ℝ) (s : ℝ) :=
  ∫⁻ x, ENNReal.ofReal (f s (K x) / s^3) ∂μ

theorem comoving (e : X ≃ᵐ Y) (vol : MeasurePreserving e μ ν) (R : X → SO)
    (fixed : ∀ᵐ x ∂μ, K x = turn (R x).val (L (e x))) :
    record μ K symmetric = record ν L symmetric ∧
    record μ K ordered = record ν L ordered ∧
    logIntegral (record μ K symmetric) + logIntegral (record μ K ordered) =
      logIntegral (record ν L symmetric) + logIntegral (record ν L ordered) := by
  have pair (f : ℝ → M → ℝ)
      (eqn : ∀ k w s, f s (turn (w : SO).val k) = f s k) :
      record μ K f = record ν L f := by
    funext s
    unfold record
    rw [← vol.lintegral_comp_emb e.measurableEmbedding]
    apply lintegral_congr_ae
    filter_upwards [fixed] with x hx
    rw [hx,eqn]
  have hs := pair symmetric (fun k w s => (rotate_channels w k s).1)
  have ho := pair ordered (fun k w s => (rotate_channels w k s).2)
  exact ⟨hs,ho,by rw [hs,ho]⟩

end Spatial

end SymmetryOrder

end
