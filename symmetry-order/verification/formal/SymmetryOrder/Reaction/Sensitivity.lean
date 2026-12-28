import SymmetryOrder.Reaction.Threshold

noncomputable section

open Real Set Filter Topology

namespace SymmetryOrder.Reaction.Spectrum

open Closed

/-!
# Sharp resolution for a calibrated sector observation

At a fixed known radius, cancel the spin matrix in the measured
energy levels. The remaining scalar for a sector is V times its
level curve. The noise model is absolute error in this scalar.
This is a bound for this instrument, not all possible probes.
-/

def scalar (a : ℝ) (j : Bool) := V*curve j a
def separation (a : ℝ) := scalar a false-scalar a true

theorem remove_spin (a : ℝ) (j : Bool) :
    H a j * inverse = scalar a j • (1 : Pauli.Q) := by
  rw [factor,smul_mul_assoc,right]
  rfl

theorem separation_value (a : ℝ) :
    separation a = V*a*expNegInvGlue (a-1)/5 := by
  simp [separation,scalar,curve,cut]
  ring

theorem signed_gap {a : ℝ} (h : 1 < a) : 0 < separation a := by
  have v := (strict h).2
  have q : curve false a = a := by simp [curve,cut]
  exact sub_pos.mpr (mul_lt_mul_of_pos_left (v.trans_eq q.symm) vol)

def robust (a ε : ℝ) :=
  ∃ read : ℝ → Bool, ∀ (j : Bool) (x : ℝ), |x-scalar a j| ≤ ε → read x = j

theorem threshold_noise {a ε : ℝ} (h : 1 < a) :
    robust a ε ↔ 2*ε < separation a := by
  have p := signed_gap h
  unfold separation at *
  constructor
  · rintro ⟨read,r⟩
    by_contra! e
    let x := (scalar a true + scalar a false)/2
    have ma : read x = true :=
      r _ x (abs_le.mpr (by dsimp [x]; constructor <;> linarith))
    have mb : read x = false :=
      r _ x (abs_le.mpr (by dsimp [x]; constructor <;> linarith))
    simp [ma] at mb
  · intro w
    refine ⟨fun x => decide (2*x < scalar a true+scalar a false),?_⟩
    intro j x q
    cases j
    · have e : ¬ 2*x < scalar a true+scalar a false := by linarith [(abs_le.mp q).1]
      simp [e]
    · have e : 2*x < scalar a true+scalar a false := by linarith [(abs_le.mp q).2]
      simp [e]

theorem loss :
    Tendsto (fun a => (separation a)⁻¹) (𝓝[>] (1:ℝ)) atTop ∧
      ∀ ε > (0:ℝ), ∀ᶠ a in 𝓝[>] (1:ℝ), ¬ robust a ε := by
  have b : Continuous separation :=
    (continuous_const.mul (smooth_curve _).continuous).sub
      (continuous_const.mul (smooth_curve _).continuous)
  have l : Tendsto separation (𝓝[>] (1:ℝ)) (𝓝 0) := by
    have z : separation 1 = 0 := by
      rw [separation_value,sub_self,expNegInvGlue.zero_of_nonpos le_rfl]
      ring
    simpa only [z] using b.continuousAt.tendsto.mono_left
      (nhdsWithin_le_nhds (a := (1:ℝ)) (s := Ioi 1))
  have pos : Tendsto separation (𝓝[>] (1:ℝ)) (𝓝[>] 0) :=
    tendsto_nhdsWithin_iff.mpr ⟨l, by
      filter_upwards [self_mem_nhdsWithin] with a ha
      exact signed_gap ha⟩
  refine ⟨tendsto_inv_nhdsGT_zero.comp pos,?_⟩
  intro ε h
  filter_upwards [self_mem_nhdsWithin, l.eventually (gt_mem_nhds
    (show 0 < 2*ε by positivity))] with a ha v
  exact fun q => (lt_asymm ((threshold_noise ha).mp q) v)

end SymmetryOrder.Reaction.Spectrum
