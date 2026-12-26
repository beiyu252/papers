import SymmetryOrder.Quantum.Projection

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Projection

/-! # Finite Haar averages, complex rates and transported records (§§2, 10.3) -/

theorem transported_record {X Y H : Type*} [MeasurableSpace X] [MeasurableSpace Y]
    [MeasurableSpace H] [NormedAddCommGroup H] [OpensMeasurableSpace H]
    (μ : Measure X) (T : X ≃ᵐ Y) {f : X → H} (hf : Measurable f) :
    (∫⁻ y, ‖f (T.symm y)‖ₑ^2 ∂(μ.map T)) = ∫⁻ x, ‖f x‖ₑ^2 ∂μ := by
  rw [lintegral_map (f := fun y => ‖f (T.symm y)‖ₑ^2) ((hf.comp T.symm.measurable).enorm.pow_const 2) T.measurable]
  simp

namespace Action

variable {G 𝕜 H : Type*} [Group G] [MeasurableSpace G] [MeasurableMul G]
  [TopologicalSpace G] [OpensMeasurableSpace G] [CompactSpace G]
  [RCLike 𝕜] [NormedAddCommGroup H] [InnerProductSpace 𝕜 H] [CompleteSpace H]
  (μ : Measure G) [IsProbabilityMeasure μ] [μ.IsMulLeftInvariant]

omit [TopologicalSpace G] [OpensMeasurableSpace G] [CompactSpace G] in
lemma uniform_weight [Fintype G] [MeasurableSingletonClass G] (g : G) :
    μ.real {g} = (Fintype.card G : ℝ)⁻¹ := by
  have hh (h : G) : μ.real {h} = μ.real {g} := by
    have e : ((fun z => (g*h⁻¹)*z) ⁻¹' ({g} : Set G)) = {h} := by
      ext z
      simp [mul_assoc,inv_mul_eq_one,eq_comm]
    unfold Measure.real
    rw [← measure_preimage_mul μ (g*h⁻¹) {g},e]
  have hn := integral_fintype (fun _ : G => (1:ℝ)) (integrable_const (μ := μ) 1)
  simp [hh] at hn
  exact eq_inv_of_mul_eq_one_right hn.symm

theorem arithmetic [Fintype G] [MeasurableSingletonClass G] [NormedSpace ℝ H]
    (A : Action G 𝕜 H) (x : H) :
    A.P μ x = (Fintype.card G : ℝ)⁻¹ • ∑ g, A.V g x := by
  rw [P,integral_fintype _ (A.integrable μ x),Finset.smul_sum]
  simp_rw [uniform_weight μ]

theorem complex_rates [InnerProductSpace ℂ H] (A : Action G ℂ H)
    {f : ℝ → H} {v : H} {t : ℝ} (hd : HasDerivAt f v t)
    (constant : ∀ᶠ s in 𝓝 t, ‖f s‖ = ‖f t‖) :
    HasDerivAt (fun s => ‖A.P μ (f s)‖^2) (2*(inner ℂ (A.P μ (f t)) v).re) t ∧
    HasDerivAt (fun s => ‖f s-A.P μ (f s)‖^2) (-(2*(inner ℂ (A.P μ (f t)) v).re)) t := by
  letI := InnerProductSpace.rclikeToReal ℂ H
  let P := ((A.linear μ).mkContinuous 1
    (fun x => by simpa using A.contraction μ x)).restrictScalars ℝ
  have hp (x y : H) : inner ℝ (P x) (P y) = inner ℝ (P x) y := by
    exact congrArg RCLike.re (A.fixed_pair μ x y)
  exact rates P hp hd constant

end Action

end Projection

end SymmetryOrder

end
