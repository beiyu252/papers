import SymmetryOrderLaw.Evolution

/-!
Sharpness and stability of the one-delay obstruction. The tolerance is
a probability error for the delayed binary X readout, not an error in its
signed expectation. The two differ by a factor of two.
-/

namespace SymmetryOrderLaw.Device

open Matrix Finset Real Ellipse
open scoped ComplexOrder Kronecker Matrix.Norms.Operator

noncomputable section

variable {e : Type} [Fintype e] [DecidableEq e]
variable (W : Wiring (Fin 2) e)
variable {R T : Mat (Fin 2 × e)}

def Xerror (R T : Mat (Fin 2 × e)) : ℝ :=
  |reading (wired W (qubit (1,0)) 1) T - (1 + (step sampleTime (coords W R)).1)/2|

theorem stable_bound (hr : State R) (ht : State T)
    {δ : ℝ} (hd : Xerror W R T ≤ δ) :
    (2 * reading (upper W) R - 1)^2 ≤ 41/45 * (1+2*δ)^2 := by
  have q := coord_bound W ht
  have ht1 : -1 ≤ (coords W T).1 ∧ (coords W T).1 ≤ 1 := by
    constructor <;> nlinarith
  let x := (step sampleTime (coords W R)).1
  have HE : |((coords W T).1 - x)/2| ≤ δ := by
    refine le_trans (le_of_eq ?_) hd
    unfold Xerror
    congr 1
    dsimp only [x, coords]
    ring
  obtain ⟨l,u⟩ := abs_le.mp HE
  have h1 : x ≤ 1+2*δ := by linarith
  have h2 : -(1+2*δ) ≤ x := by linarith
  rw [upper_reading W hr, sample_identity]
  exact mul_le_mul_of_nonneg_left
    (show x^2 ≤ (1 + 2*δ)^2 by nlinarith [mul_nonneg (sub_nonneg.mpr h1) (sub_nonneg.mpr h2)])
    (by norm_num)

/-- Even two percentage points of probability error leave a strict
margin at both ends of the frozen spectral readout. -/
theorem positive_margin (hr : State R) (ht : State T)
    (hd : Xerror W R T ≤ 1/50) :
    1/300 < reading (upper W) R ∧ reading (upper W) R < 299/300 := by
  have h := stable_bound W hr ht hd
  constructor <;> nlinarith

theorem sample_signed (u : Point) :
    2 * readPlus u - 1 = √(41/45) * (step sampleTime u).1 := by
  have h : π * sampleTime / 2 = arctan (1/9) := by
    unfold sampleTime
    field_simp [Real.pi_ne_zero]
  have s : √(41/45) = 3 * √(1 + (1/9)^2) / √10 := by
    have hx : (3 * √(1 + (1/9)^2) / √10)^2 = 41/45 := by
      rw [div_pow, mul_pow, Real.sq_sqrt (by norm_num), Real.sq_sqrt (by norm_num)]
      norm_num
    rw [← hx, Real.sqrt_sq (by positivity)]
  simp only [readPlus, step, h, Real.sin_arctan, Real.cos_arctan, s]
  field_simp
  ring

/-- The extremal readings are attained by complete histories. The
desired sign c is encoded in a pure X state at the sampling time. -/
theorem sharp_bound [Nonempty e] (V : unitaryGroup e ℂ) (c : ℝ) (hc : c^2 = 1) :
    ∃ γ ∈ together W (blank e) paths,
      advance W V sampleTime (γ 0) = γ sampleTime ∧
      (coords W (γ sampleTime)).1 = c ∧
      2 * reading (upper W) (γ 0) - 1 = √(41/45)*c := by
  let u : Point := step (-sampleTime) (c,0)
  have hu : energy u ≤ 1 := by
    unfold u
    rw [energy_fixed]
    norm_num [energy, hc]
  have hu' : step sampleTime u = (c,0) := by
    rw [show u = step (-sampleTime) (c,0) from rfl, ← step_add, add_neg_cancel, step_zero]
  let γ := fun t => wired W (path u t) (blank e)
  have hg : γ ∈ together W (blank e) paths :=
    ⟨path u,⟨u,hu,rfl⟩,rfl⟩
  have H := include_device W plane_history (blank_state (e := e))
  have hR := H.valid _ (H.inside γ hg 0)
  refine ⟨γ,hg,?_,?_,?_⟩
  · simpa only [add_zero] using through_signal W V u sampleTime 0
  · change (coords W (wired W (qubit (step sampleTime u)) (blank e))).1 = c
    rw [coords_product W blank_state, hu']
  · rw [upper_reading W hR, sample_signed]
    change √(41/45) * (step sampleTime
      (coords W (wired W (qubit (step 0 u)) (blank e)))).1 = √(41/45)*c
    rw [coords_product W blank_state, step_zero, hu']

end

end SymmetryOrderLaw.Device
