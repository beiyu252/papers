import Unified.GaussianSignal

/-! The nonzero harmonics on a three-torus of period 2π, two transverse
tensor polarizations. Within each ± pair one label denotes the cosine
harmonic and the other the sine harmonic. No zero-frequency TT mode is used. -/
noncomputable section
namespace Unified.Torus
open Set MeasureTheory Slab Coherent FLRW Cosmos Radiation

abbrev ModeIndex := {k : ℤ × ℤ × ℤ // k ≠ 0} × Fin 2

def freq (i : ModeIndex) :=
  (i.1.val.1 : ℝ)^2 + (i.1.val.2.1 : ℝ)^2 + (i.1.val.2.2 : ℝ)^2

def width (i : ModeIndex) := Real.sqrt (Real.sqrt (freq i) / 2)

theorem positive_freq (i : ModeIndex) : 0 < freq i := by
  apply lt_of_le_of_ne (by unfold freq; positivity)
  intro h
  unfold freq at h
  have eq := (add_eq_zero_iff_of_nonneg (add_nonneg (sq_nonneg _) (sq_nonneg _))
    (sq_nonneg _)).mp h.symm
  obtain ⟨a,b⟩ := (add_eq_zero_iff_of_nonneg (sq_nonneg _) (sq_nonneg _)).mp eq.1
  apply i.1.property
  apply Prod.ext
  · exact_mod_cast sq_eq_zero_iff.mp a
  apply Prod.ext
  · exact_mod_cast sq_eq_zero_iff.mp b
  · exact_mod_cast sq_eq_zero_iff.mp eq.2

theorem width_pos (i : ModeIndex) : 0 < width i :=
  Real.sqrt_pos.mpr (half_pos (Real.sqrt_pos.mpr (positive_freq i)))

def ray (n : ℕ) : ModeIndex := (⟨((n:ℤ)+1,0,0),by
  intro h
  have e : (n:ℤ)+1 = 0 := congrArg Prod.fst h
  omega⟩,0)

theorem band : Resonant freq := by
  have inj : Function.Injective ray := by
    intro n m h
    have e : (n:ℤ)+1 = (m:ℤ)+1 := congrArg (fun i : ModeIndex => i.1.val.1) h
    omega
  apply (infinite_range_of_injective inj).mono
  rintro _ ⟨n,rfl⟩
  exact ⟨n+1,Nat.succ_pos _,by simp [freq,ray]⟩

variable {H : Type} [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]

def Demonstrates (F : Modes freq) (G : Family width H) : Prop :=
  let W := readout F G
  let C : Set (H →L[ℂ] H) := {Complex.I • (1 : H →L[ℂ] H)}
  let ω := vector (G.ket 0) (ket_norm G 0)
  let σ := vector (G.ket (position width (ray 0))) (ket_norm G _)
  let E := quantum ω (three_quarters ω σ)
  OnSolutions (reciprocal scale) (stiffness scale freq 0) 0 last W ∧
  (¬∃ U : H ≃ₗᵢ[ℂ] H, ∀ v x, W last x (U v) = U (W 0 x v)) ∧
  ∀ t ∈ Icc 0 last,
    let S := sector W C t
    let T := sector W C 0
    CCR (W t) ∧ profile E S = profile E T ∧
    (∀ ν, total E S ν = total E T ν) ∧ kosaki E S = kosaki E T ∧
    (∀ s ∈ Ioo (0:ℝ) 1, 0 < profile E S s ∧ profile E S s ≤ s/(2*(1+s))) ∧
    0 < kosaki E S ∧ kosaki E S ≤ ENNReal.ofReal (Real.log 2/2)

theorem demonstration (F : Modes freq) (G : Family width H) : Demonstrates F G := by
  let C : Set (H →L[ℂ] H) := {Complex.I • (1 : H →L[ℂ] H)}
  let ω := vector (G.ket 0) (ket_norm G 0)
  let σ := vector (G.ket (position width (ray 0))) (ket_norm G _)
  obtain ⟨no,all⟩ := expanding F G width_pos band C ω (three_quarters ω σ)
  refine ⟨label_law F G,no,fun t ht => ?_⟩
  obtain ⟨ccr,prof,tot,ent,_⟩ := all t ht
  exact ⟨ccr,prof,tot,ent,signal G F width_pos (ray 0) C t ht⟩

theorem witness :
    ∃ (H : Type) (_ : NormedAddCommGroup H) (_ : InnerProductSpace ℂ H) (_ : CompleteSpace H)
      (F : Modes freq) (G : Family width H), Demonstrates F G := by
  obtain ⟨H,n,h,c,⟨G⟩⟩ := construct width width_pos
  obtain ⟨F⟩ := regular freq
  exact ⟨H,n,h,c,F,G,demonstration F G⟩

end Unified.Torus
