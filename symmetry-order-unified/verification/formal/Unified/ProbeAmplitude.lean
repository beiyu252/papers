import Unified.SignalBounds
import Unified.TensorTorus

/-! A quantitative effect inside every mode sector. -/
noncomputable section
namespace Unified.Radiation
open Set Coherent Slab FLRW Cosmos

variable {I H : Type*} {e d : I → ℝ} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
  [CompleteSpace H] (G : Family d H)

theorem signal_size (hd : ∀ i, 0 < d i) (i : I) :
    let ω := vector (G.ket 0) (ket_norm G 0)
    let σ := vector (G.ket (position d i)) (ket_norm G _)
    let y := G.W (kick d 1 i)
    (ω.read y - (three_quarters ω σ).read y)^2 = Real.exp (-1)/4 := by
  intro ω σ y
  have h : ω.read y = Real.exp (-(1:ℝ)^2/2) := by
    change (inner ℂ (G.ket 0) (G.W (kick d 1 i) (G.ket 0))).re = _
    rw [vacuum,amplitude,kick_size hd,Complex.exp_ofReal_re]
  have g : σ.read y = -Real.exp (-(1:ℝ)^2/2) := by
    change (inner ℂ (G.ket (position d i)) (G.W (kick d 1 i) (G.ket (position d i)))).re = _
    rw [opposite_value G hd,amplitude,kick_size hd,Complex.neg_re,Complex.exp_ofReal_re]
  change (ω.read y - (1/2 : ℝ)*(ω.read y + 1/2*(ω.read y+σ.read y)))^2 = _
  rw [h,g,show (-1:ℝ) = -(1:ℝ)^2/2 + -(1:ℝ)^2/2 by norm_num,Real.exp_add]
  ring

theorem signal_interval (F : Modes e) (hd : ∀ i, 0 < d i) (i : I)
    (C : Set (H →L[ℂ] H)) {t : ℝ} (ht : t ∈ Icc 0 last) :
    let ω := vector (G.ket 0) (ket_norm G 0)
    let σ := vector (G.ket (position d i)) (ket_norm G _)
    let E := quantum ω (three_quarters ω σ)
    let S := sector (readout F G) C t
    ∀ s ∈ Ioo (0:ℝ) 1, s*(1-s)*(Real.exp (-1)/4) ≤ profile E S s ∧
      profile E S s ≤ s/(3+s) := by
  intro ω σ E S s hs
  have mem : G.W (kick d 1 i) ∈ S := by
    apply StarAlgebra.subset_adjoin ℝ (C ∪ range (readout F G t))
    right
    exact ⟨forward F t (kick d 1 i),by rw [readout,returns F ht]⟩
  have one : (1 : H →L[ℂ] H) ∈ S := sector_one _ _ _
  have unit (x : Phase I) : G.W x * star (G.W x) = 1 := by
    rw [(canonical_relations G).involution]
    exact ContinuousLinearMap.ext (Weyl_inverse G x)
  have inv (x : Phase I) : star (G.W x) * G.W x = 1 := by
    rw [(canonical_relations G).involution]
    have eq := unit (-x)
    rw [(canonical_relations G).involution,neg_neg] at eq
    exact eq
  refine ⟨?_,reference_upper ω σ S one hs⟩
  rw [← signal_size G hd i]
  exact probe_lower ω (three_quarters ω σ) S one mem (inv _) (unit _) hs

end Unified.Radiation
