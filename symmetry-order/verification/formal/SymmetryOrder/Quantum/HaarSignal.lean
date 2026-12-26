import SymmetryOrder.Quantum.StrongContinuity
import SymmetryOrder.Quantum.Projection

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Density.HS

/-!
# Haar measurements derived from a unitary action on the physical space

The inputs are the original action U and a positive operator of unit trace.
The action on columns, its continuity, the projection and the inverse
square root are constructed internally. The measured orbit can subsequently
be conjugated by any unitary W, with no commutation requirement.
-/

open Levels.State Excitation
variable {J H : Type*} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
    (b : HilbertBasis J ℂ H) (X : Columns J H)

def evaluate (v : H) : Columns J H →L[ℂ] H :=
  LinearMap.mkContinuous
    (show Columns J H →ₗ[ℂ] H from {
      toFun Y := operator b Y v
      map_add' := by intro Y Z; rw [operator_add]; rfl
      map_smul' := by intro z Y; rw [operator_smul]; rfl }) ‖v‖ (by
        intro Y
        rw [mul_comm]
        exact (norm_tsum_le_tsum_norm (product b Y v).1).trans (product b Y v).2)

variable {G : Type*} [Group G] [TopologicalSpace G] (U : G → H ≃ₗᵢ[ℂ] H)
    (mul : ∀ g h v, U (g*h) v = U g (U h v)) (hU : ∀ v, Continuous fun g => U g v)

include mul in
omit [TopologicalSpace G] in
theorem representation (g h : G) : V b (U (g*h)) X = V b (U g) (V b (U h) X) := by
  have inv (v : H) : (U (g*h)).symm v = (U h).symm ((U g).symm v) := by
    apply (U (g*h)).injective
    rw [LinearIsometryEquiv.apply_symm_apply,mul,LinearIsometryEquiv.apply_symm_apply,
      LinearIsometryEquiv.apply_symm_apply]
  apply lp.ext
  funext i
  change U (g*h) (operator b X ((U (g*h)).symm (b i))) =
    U g (operator b (V b (U h) X) ((U g).symm (b i)))
  rw [mul,inv,conjugation]

def induced : Projection.Action G ℂ (Columns J H) where
  V g := V b (U g)
  mult g h Y := representation b Y U mul g h
  orbit Y := strong b Y U hU

variable [MeasurableSpace G] [MeasurableMul G] [OpensMeasurableSpace G] [CompactSpace G]
    (μ : Measure G) [IsProbabilityMeasure μ] [μ.IsMulLeftInvariant]

omit [MeasurableMul G] [μ.IsMulLeftInvariant] in
theorem average (v : H) :
    operator b ((induced b U mul hU).P μ X) v =
      ∫ g, U g (operator b X ((U g).symm v)) ∂μ := by
  have hh := (evaluate b v).integral_comp_comm ((induced b U mul hU).integrable μ X)
  change (∫ g, operator b (V b (U g) X) v ∂μ) = _ at hh
  simp_rw [conjugation] at hh
  exact hh.symm

theorem haar_signal (A : H →L[ℂ] H) (ha : A.IsPositive)
    (tr : HasSum (fun j => inner ℂ (b j) (A (b j))) 1) :
    let P := (induced b U mul hU).P μ
    (∀ Y v, operator b (P Y) v = ∫ g, U g (operator b Y ((U g).symm v)) ∂μ) ∧
    (∀ Y g, V b (U g) (P Y) = P Y) ∧
    ∃ d : Coordinates H, A = d.T ∧
      ∀ (c : ℝ) (hc : 0 ≤ c), (∃! B, InverseRoot A c B) ∧
        (∀ B, InverseRoot A c B → d.Y c = A * B) ∧
        d.ρ.F c ≤ d.ρ.purity ∧ d.ρ.purity ≤ 1 ∧
        let x := d.columnSignal b hc
        (operator b x = d.Y c) ∧
        ‖P x‖^2 + ‖x-P x‖^2 = d.ρ.F c ∧
        ‖x-P x‖^2 = (1/2:ℝ) * ∫ g, ‖x - V b (U g) x‖^2 ∂μ ∧
        ∀ W : H ≃ₗᵢ[ℂ] H,
          let y := (d.rotate W).columnSignal b hc
          (∀ v, (d.rotate W).T (W v) = W (A v)) ∧
          V b W x = y ∧ ‖P y‖^2 + ‖y-P y‖^2 = ‖P x‖^2 + ‖x-P x‖^2 := by
  let R := induced b U mul hU
  obtain ⟨d,hd,_,_,_,_,_,_,_,_,h⟩ := density_theorem A b ha tr
  refine ⟨fun Y => average b Y U mul hU μ,R.invariant μ,d,hd,?_⟩
  intro c hc
  obtain ⟨hr,hy,_,_,hp,hu,hs⟩ := h c hc
  refine ⟨hr,hy,hp,hu,signal b d hc,d.split hc b _ (R.orthogonal μ),R.distance μ _,?_⟩
  intro W
  obtain ⟨hw,_,he⟩ := hs W _ _ (R.orthogonal μ) (R.orthogonal μ)
  exact ⟨fun v => (hw v).1,rotate_Y b W d hc,he⟩

end Density.HS

end SymmetryOrder

end
