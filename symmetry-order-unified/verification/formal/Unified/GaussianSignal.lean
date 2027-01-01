import Unified.ExpandingWeyl
import Unified.HalfBit

/-! An explicit pair, with strictly positive finite information. The
probe sees opposite expectations in the two pure vector preparations. -/
noncomputable section
namespace Unified.Radiation
open Slab Coherent FLRW Cosmos Set MeasureTheory
open scoped ComplexInnerProductSpace ENNReal

variable {I H : Type*} {e d : I → ℝ} [NormedAddCommGroup H] [InnerProductSpace ℂ H]

def position (d : I → ℝ) (i : I) : Phase I :=
  Finsupp.single i (Real.pi / (2*d i),0)

theorem phase_flip (hd : ∀ i, 0 < d i) (i : I) :
    symp (position d i) (kick d 1 i) = Real.pi := by
  rw [position,kick,Slab.atom,Finsupp.single_eq_same,bracket]
  have p := hd i
  dsimp only
  field_simp
  ring

variable (G : Family d H)

theorem opposite_value (hd : ∀ i, 0 < d i) (i : I) :
    ⟪G.ket (position d i), G.W (kick d 1 i) (G.ket (position d i))⟫ =
      -amplitude d (kick d 1 i) := by
  have half : phase Real.pi * phase Real.pi = -1 := by
    rw [← phase_sum,phase,show (Real.pi+Real.pi)/2 = Real.pi by ring,Complex.exp_pi_mul_I]
  rw [G.action,inner_smul_right,G.overlap,Coherent.kernel,add_sub_cancel_right,twist,anti (kick d 1 i),
    neg_neg,phase_flip hd]
  rw [plus_right,Slab.self,add_zero,phase_flip hd,mul_left_comm,half,mul_neg_one]

variable [CompleteSpace H]

theorem seen (hd : ∀ i, 0 < d i) (i : I) :
    (vector (G.ket 0) (ket_norm G 0)).read (G.W (kick d 1 i)) ≠
      (vector (G.ket (position d i)) (ket_norm G _)).read (G.W (kick d 1 i)) := by
  change ⟪G.ket 0,G.W (kick d 1 i) (G.ket 0)⟫.re ≠
    ⟪G.ket (position d i),G.W (kick d 1 i) (G.ket (position d i))⟫.re
  rw [vacuum,opposite_value G hd,Complex.neg_re,amplitude,Complex.exp_ofReal_re]
  exact fun eq => (Real.exp_pos _).not_ge (by linarith)

theorem signal (F : Modes e) (hd : ∀ i, 0 < d i) (i : I)
    (C : Set (H →L[ℂ] H)) :
    let ω := vector (G.ket 0) (ket_norm G 0)
    let σ := vector (G.ket (position d i)) (ket_norm G _)
    let E := quantum ω (three_quarters ω σ)
    ∀ t ∈ Icc 0 last,
      let S := sector (readout F G) C t
      (∀ s ∈ Ioo (0:ℝ) 1, 0 < profile E S s ∧ profile E S s ≤ s/(2*(1+s))) ∧
      0 < kosaki E S ∧ kosaki E S ≤ ENNReal.ofReal (Real.log 2/2) := by
  intro ω σ E t ht S
  have mem : G.W (kick d 1 i) ∈ S := by
    apply StarAlgebra.subset_adjoin ℝ (C ∪ range (readout F G t))
    right
    exact ⟨forward F t (kick d 1 i),by rw [readout,returns F ht]⟩
  exact half_bit ω σ S (sector_one _ _ _) mem (seen G hd i)

end Unified.Radiation
