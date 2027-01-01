import Unified.ClosedField

/-! The finite, strictly positive witness after von Neumann closure.
All closed algebras are computed inside the same representation. -/
noncomputable section
namespace Unified.Torus
open Set Slab Coherent Radiation FLRW Cosmos Amplify MeasureTheory

variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]

def ClosedResult (F : Modes freq) (G : Family width H) : Prop :=
  let W := readout F G
  let ω := vector (G.ket 0) (ket_norm G 0)
  let σ := vector (G.ket (position width (ray 0))) (ket_norm G _)
  let E := quantum ω (three_quarters ω σ)
  let B := generated (complexSector W 0)
  ∀ t ∈ Icc 0 last,
    let M := generated (complexSector W t)
    EqOn (profile E M) (profile E B) (Ioo 0 1) ∧
    (∀ ν, total E M ν = total E B ν) ∧ kosaki E M = kosaki E B ∧
    (∀ s ∈ Ioo (0:ℝ) 1, 0 < profile E M s ∧ profile E M s ≤ s/(2*(1+s))) ∧
    0 < kosaki E M ∧ kosaki E M ≤ ENNReal.ofReal (Real.log 2/2)

theorem closed_signal (F : Modes freq) (G : Family width H) : ClosedResult F G := by
  let W := readout F G
  let C : Set (H →L[ℂ] H) := {Complex.I • (1 : H →L[ℂ] H)}
  let ω := vector (G.ket 0) (ket_norm G 0)
  let σ := vector (G.ket (position width (ray 0))) (ket_norm G _)
  let E := quantum ω (three_quarters ω σ)
  let S := sector W C 0
  let M := fun t => generated (complexSector W t)
  have both (t : ℝ) (ht : t ∈ Icc 0 last) :
      EqOn (profile E S) (profile E (M t)) (Ioo 0 1) ∧
      (∀ ν, total E S ν = total E (M t) ν) ∧ kosaki E S = kosaki E (M t) :=
    von_neumann_field (by unfold scale; fun_prop) scale_pos (fun _ => continuousOn_const)
      (label_law F G) (pure_test _ (ket_norm G 0))
      (mixed_test _ _ (ket_norm G 0) (ket_norm G (position width (ray 0)))) ht
  have h0 := left_mem_Icc.mpr last_pos.le
  obtain ⟨p0,i0,k0⟩ := both 0 h0
  have sig := signal G F width_pos (ray 0) C 0 h0
  intro t ht
  obtain ⟨p,i,k⟩ := both t ht
  refine ⟨p.symm.trans p0,fun ν => (i ν).symm.trans (i0 ν),k.symm.trans k0,?_,?_⟩
  · intro s hs
    change 0 < profile E (M t) s ∧ profile E (M t) s ≤ _
    rw [← p hs]
    exact sig.1 _ hs
  · change 0 < kosaki E (M t) ∧ kosaki E (M t) ≤ _
    rw [← k]
    exact sig.2

end Unified.Torus
