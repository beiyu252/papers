import Unified.EntropySamples
import Unified.Master

/-! Mixing actual matrices with the maximally mixed reference implements
both finite families of diluted tests. -/
noncomputable section
namespace Unified
open Matrix SymmetryOrderLaw Finset
open SymmetryOrder.Kraus (mixed Spectrum)
open SymmetryOrder.Prediction.MatrixStates (statistic)
open scoped ComplexOrder

variable {ι : Type} [Fintype ι] [DecidableEq ι] [Nonempty ι] {A B : Mat ι} {r : ℝ}

def blend (A : Mat ι) (r : ℝ) := r • A + (1-r) • mixed ι

theorem blend_state (ha : State A) (hr : r ∈ Set.Ioc (0:ℝ) 1) : State (blend A r) :=
  states_convex ha (white_state ι) hr.1.le (sub_nonneg.mpr hr.2) (by ring)

theorem blend_spectrum (ha : State A) (hr : r ∈ Set.Ioc (0:ℝ) 1) :
    Spectrum (blend A r) (dilute ha.1.isHermitian.eigenvalues r) := by
  let p := ha.1.isHermitian.eigenvalues
  obtain ⟨hp,V,hv,hw,he⟩ := spectral_witness ha
  have hd : SymmetryOrder.Kraus.diag (dilute p r) =
      r • SymmetryOrder.Kraus.diag p + (1-r) • mixed ι := by
    ext i j
    by_cases e : i = j
    · subst j
      simp [dilute, mixed, weight, SymmetryOrder.Kraus.diag, Complex.real_smul]
    · simp [mixed, e, SymmetryOrder.Kraus.diag]
  refine ⟨⟨?_,?_⟩,V,hv,hw,?_⟩
  · intro i
    exact add_nonneg (mul_nonneg hr.1.le (hp.1 i))
      (mul_nonneg (sub_nonneg.mpr hr.2) (weight_pos ι).le)
  · have hwgt : (Fintype.card ι : ℝ) * weight ι = 1 :=
      mul_inv_cancel₀ (by positivity)
    simp only [dilute, sum_add_distrib, ← mul_sum, hp.2, sum_const,card_univ,
      nsmul_eq_mul, mul_one]
    rw [hwgt]
    ring
  · change blend A r = V * SymmetryOrder.Kraus.diag (dilute p r) * Vᴴ
    rw [hd,mul_add,add_mul,mul_smul_comm,mul_smul_comm,smul_mul_assoc,smul_mul_assoc]
    have e : V * mixed ι * Vᴴ = mixed ι := by
      rw [mixed,mul_smul_comm,Matrix.mul_one,smul_mul_assoc,hw]
    rw [e]
    exact congrArg (fun X => r • X + (1-r) • mixed ι) he

omit [Nonempty ι] in
theorem spectrum_deficit (ha : State A) {p : ι → ℝ} (hs : Spectrum A p) :
    deficit ha.1.isHermitian.eigenvalues = deficit p := by
  obtain ⟨_,V,hv,hw,he⟩ := hs
  have hm (n : ℕ) : ∑ i, ha.1.isHermitian.eigenvalues i ^ n = ∑ i, p i ^ n := by
    have h : A^n = rot V ((SymmetryOrder.Kraus.diag p)^n) := by
      induction n with
      | zero => rw [pow_zero,pow_zero,rot,Matrix.mul_one,hw]
      | succ n ih =>
        rw [pow_succ,pow_succ,ih, ← rot_prod hv, show rot V (SymmetryOrder.Kraus.diag p) = A from he.symm]
    rw [← trace_moment, h, rot, SymmetryOrder.Kraus.trace_rotate V hv, SymmetryOrder.Kraus.diag,
      diagonal_pow, trace_diagonal]
    simp [Complex.re_sum, ← Complex.ofReal_pow]
  rw [← bits_deficit, ← bits_deficit, bits, bits,
    all_statistics hm (fun x => x * Real.log x)]

theorem mixed_readouts (ha : State A) (hr : r ∈ Set.Ioc (0:ℝ) 1) :
    let b := blend_state ha hr
    let p := dilute ha.1.isHermitian.eigenvalues r
    statistic (spectral_witness b).state = gain p (1/2) ∧
      deficit b.1.isHermitian.eigenvalues = deficit p :=
  ⟨(gain_stat (blend_spectrum ha hr)).symm,
    spectrum_deficit (blend_state ha hr) (blend_spectrum ha hr)⟩

theorem mixed_tests (ha : State A) (hb : State B) (R : Finset ℝ)
    (size : R.card+1 = Fintype.card ι) (inside : ∀ r ∈ R, r ∈ Set.Ioc (0:ℝ) 1) :
    let iso := ∀ a : ℝ, (univ.filter (fun i => ha.1.isHermitian.eigenvalues i = a)).card =
      (univ.filter (fun i => hb.1.isHermitian.eigenvalues i = a)).card
    ((∀ r, ∀ hr : r ∈ R, statistic (spectral_witness (blend_state ha (inside r hr))).state =
       statistic (spectral_witness (blend_state hb (inside r hr))).state) ↔ iso) ∧
    ((∀ r, ∀ hr : r ∈ R, deficit (blend_state ha (inside r hr)).1.isHermitian.eigenvalues =
       deficit (blend_state hb (inside r hr)).1.isHermitian.eigenvalues) ↔ iso) := by
  have hp := (spectral_witness ha).1
  have hq := (spectral_witness hb).1
  constructor
  · refine Iff.trans ?_ (equal_prior_samples hp.1 hq.1 hp.2 hq.2 R size inside)
    refine forall_congr' fun r => forall_congr' fun hr => ?_
    rw [(mixed_readouts ha (inside r hr)).1, (mixed_readouts hb (inside r hr)).1]
  · refine Iff.trans ?_ (entropy_samples hp.1 hq.1 hp.2 hq.2 R size inside)
    refine forall_congr' fun r => forall_congr' fun hr => ?_
    rw [(mixed_readouts ha (inside r hr)).2, (mixed_readouts hb (inside r hr)).2]

end Unified
