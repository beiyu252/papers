import SymmetryOrder.Core
import SymmetryOrder.Gravity.Tonelli
import Mathlib.Analysis.Calculus.ParametricIntegral

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Levels

/-! # Countable spectral sums, Eq. (2) to Eq. (4) -/

open Radial Real

structure State where
  p : ℕ → ℝ
  nn : ∀ j, 0 ≤ p j
  trace : HasSum p 1

def response (c a : ℝ) := a/√(1+c*a^2)
def signal (a s : ℝ) := phi (s^2*a)

lemma response_sq {c : ℝ} (hc : 0 ≤ c) (a : ℝ) :
    response c a ^ 2 = Probe.f c a := by
  rw [response,div_pow,Real.sq_sqrt (Probe.denom_pos hc a).le,Probe.f]

lemma eq3 (a s b : ℝ) :
    signal a (b*s) = b^4*signal a s/(1+(b^4-1)*signal a s) := by
  rw [signal,mul_pow,mul_assoc]
  exact Geometry.rescale _ _

lemma signal_nn (a s : ℝ) : 0 ≤ signal a s := phi_nonneg _
lemma signal_le (a s : ℝ) : signal a s ≤ 1 := phi_le_one _

lemma sig_deriv (a t : ℝ) :
    HasDerivAt (fun u => signal a (exp u))
      (4*signal a (exp t)*(1-signal a (exp t))) t := by
  have h := (Probe.detector_derivative (show (0:ℝ) ≤ 1 by norm_num) _).comp t
    (((Real.hasDerivAt_exp t).pow 2).mul_const a)
  simp only [Probe.f,Probe.fp,Function.comp_def,one_mul,Pi.pow_apply,
    Nat.cast_ofNat,Nat.reduceSub] at h
  apply h.congr_deriv
  unfold signal phi
  field_simp
  ring

lemma pow_d (a t : ℝ) (n : ℕ) :
    HasDerivAt (fun u => signal a (exp u)^n)
      (4*n*(signal a (exp t)^n-signal a (exp t)^(n+1))) t := by
  apply ((sig_deriv a t).pow n).congr_deriv
  cases n with
  | zero => simp
  | succ n =>
    simp only [Nat.cast_succ,Nat.add_sub_cancel,pow_succ]
    ring

namespace State
variable (ρ : State)

def F (c : ℝ) := ∑' i, Probe.f c (ρ.p i)
def D (s : ℝ) := ∑' i, ENNReal.ofReal (signal (ρ.p i) s/s^3)
def moment (s : ℝ) (n : ℕ) := ∑' i, signal (ρ.p i) s ^ n
def purity := ∑' i, ρ.p i ^ 2

lemma le_one (i : ℕ) : ρ.p i ≤ 1 := by
  rw [← ρ.trace.tsum_eq]
  exact ρ.trace.summable.le_tsum _ (fun j _ => ρ.nn j)

lemma sq_le (i : ℕ) : ρ.p i^2 ≤ ρ.p i :=
  pow_le_of_le_one (ρ.nn _) (ρ.le_one _) (by decide)

lemma square_sum : Summable (fun i => ρ.p i^2) :=
  .of_nonneg_of_le (fun _ => sq_nonneg _) ρ.sq_le ρ.trace.summable

lemma probe_bound {c : ℝ} (hc : 0 ≤ c) (i : ℕ) :
    0 ≤ Probe.f c (ρ.p i) ∧ Probe.f c (ρ.p i) ≤ ρ.p i ^ 2 :=
  ⟨by unfold Probe.f; positivity,div_le_self (sq_nonneg _)
    (le_add_of_nonneg_right (mul_nonneg hc (sq_nonneg _)))⟩

lemma summable_f {c : ℝ} (hc : 0 ≤ c) : Summable (fun i => Probe.f c (ρ.p i)) :=
  .of_nonneg_of_le (fun i => (ρ.probe_bound hc i).1) (fun i => (ρ.probe_bound hc i).2)
    ρ.square_sum

theorem eq2 {c : ℝ} (hc : 0 ≤ c) :
    (∑' i, response c (ρ.p i) ^ 2) = ρ.F c ∧ ρ.F c ≤ ρ.purity ∧ ρ.purity ≤ 1 := by
  refine ⟨by simp_rw [response_sq hc]; rfl,?_,?_⟩
  · exact (ρ.summable_f hc).tsum_le_tsum (fun i => (ρ.probe_bound hc i).2) ρ.square_sum
  · exact (ρ.square_sum.tsum_le_tsum ρ.sq_le ρ.trace.summable).trans_eq ρ.trace.tsum_eq

theorem reindex (σ : State) (e : ℕ ≃ ℕ) (h : ∀ j, σ.p j = ρ.p (e j)) (c : ℝ) :
    σ.F c = ρ.F c := by
  unfold F
  simp_rw [h]
  exact e.tsum_eq (fun i => Probe.f c (ρ.p i))

theorem density {s : ℝ} (hs : 0 < s) : ρ.D s = ENNReal.ofReal (s*ρ.F (s^4)) := by
  rw [F,← tsum_mul_left,ENNReal.ofReal_tsum_of_nonneg
    (fun i => mul_nonneg hs.le (ρ.probe_bound (by positivity : 0 ≤ s^4) i).1)
    ((ρ.summable_f (by positivity : 0 ≤ s^4)).mul_left s)]
  apply tsum_congr
  intro i
  unfold signal phi Probe.f
  congr 1
  field_simp

lemma weight_bound (i : ℕ) : ρ.p i*√(ρ.p i) ≤ ρ.p i :=
  mul_le_of_le_one_right (ρ.nn _) (by simpa using Real.sqrt_le_sqrt (ρ.le_one i))

theorem eq4 : logIntegral ρ.D = ENNReal.ofReal (kappa*∑' i, ρ.p i*√(ρ.p i)) ∧
    logIntegral ρ.D ≤ ENNReal.ofReal kappa := by
  have hk : 0 ≤ kappa := by unfold kappa; positivity
  have nn (i : ℕ) := mul_nonneg (ρ.nn i) (Real.sqrt_nonneg (ρ.p i))
  have hm : Summable (fun i => ρ.p i*√(ρ.p i)) :=
    .of_nonneg_of_le nn ρ.weight_bound ρ.trace.summable
  suffices h : logIntegral ρ.D = ENNReal.ofReal (kappa*∑' i, ρ.p i*√(ρ.p i)) by
    exact ⟨h,h.trans_le (ENNReal.ofReal_le_ofReal (mul_le_of_le_one_right hk
      ((hm.tsum_le_tsum ρ.weight_bound ρ.trace.summable).trans_eq ρ.trace.tsum_eq)))⟩
  have h1 (s : ℝ) (hs : 0 < s) :
      ρ.D s / ENNReal.ofReal s = ∑' i, ENNReal.ofReal (phi (s^2*ρ.p i)/s^4) := by
    rw [D,div_eq_mul_inv,← ENNReal.tsum_mul_right]
    apply tsum_congr
    intro i
    rw [← div_eq_mul_inv,← ENNReal.ofReal_div_of_pos hs,signal]
    congr 1
    ring
  have hme (i : ℕ) : AEMeasurable (fun s : ℝ => ENNReal.ofReal (phi (s^2*ρ.p i)/s^4))
      (volume.restrict (Ioi 0)) :=
    ((phi_cont.measurable.comp ((measurable_id.pow_const (2:ℕ)).mul_const (ρ.p i))).div
      (measurable_id.pow_const (4:ℕ))).ennreal_ofReal.aemeasurable
  rw [logIntegral,lintegral_congr_ae ((ae_restrict_mem measurableSet_Ioi).mono h1),
    lintegral_tsum hme,← tsum_mul_left,
    ENNReal.ofReal_tsum_of_nonneg (fun i => mul_nonneg hk (nn i)) (hm.mul_left kappa)]
  exact tsum_congr (fun i => scale_log (ρ.nn i))

lemma pow_bound (s : ℝ) {n : ℕ} (hn : n ≠ 0) (j : ℕ) :
    signal (ρ.p j) s ^ n ≤ s^4 * ρ.p j^2 := by
  have h := pow_le_of_le_one (signal_nn (ρ.p j) s) (signal_le _ _) hn
  exact (h.trans (phi_le_sq _)).trans_eq (by ring)

lemma terms (s : ℝ) {n : ℕ} (hn : n ≠ 0) (k : ℕ) :
    Summable (fun i => signal (ρ.p i) s^n * (1-signal (ρ.p i) s)^k) := by
  apply Summable.of_nonneg_of_le _ _ (ρ.square_sum.mul_left (s^4))
  · exact fun i => mul_nonneg (pow_nonneg (signal_nn _ _) _)
      (pow_nonneg (sub_nonneg.mpr (signal_le _ _)) _)
  · intro i
    exact (mul_le_of_le_one_right (pow_nonneg (signal_nn _ _) _)
      (pow_le_one₀ (sub_nonneg.mpr (signal_le _ _)) (sub_le_self _ (signal_nn _ _)))).trans
        (ρ.pow_bound _ hn _)

def diff (k : ℕ) (f : ℕ → ℝ) : ℕ → ℝ :=
  Nat.rec (motive := fun _ => ℕ → ℝ) f (fun _ g n => g (n+1) - g n) k

lemma diff_next (k : ℕ) (f : ℕ → ℝ) (n : ℕ) :
    diff (k+1) f n = diff k f (n+1)-diff k f n := rfl

theorem alternating (s : ℝ) (k : ℕ) {n : ℕ} (hn : n ≠ 0) :
    (-1:ℝ)^k * diff k (ρ.moment s) n =
      ∑' i, signal (ρ.p i) s^n*(1-signal (ρ.p i) s)^k := by
  induction k generalizing n with
  | zero => simp [diff,moment]
  | succ k ih =>
    rw [diff_next]
    rw [show (-1:ℝ)^(k+1) = -((-1:ℝ)^k) by rw [pow_succ];ring,
      neg_mul,mul_sub,neg_sub,ih hn,ih (Nat.succ_ne_zero n),
      ← (ρ.terms _ hn k).tsum_sub (ρ.terms _ (Nat.succ_ne_zero n) k)]
    apply tsum_congr
    intro i
    simp only [pow_succ]
    ring

theorem nonnegative (s : ℝ) (k : ℕ) {n : ℕ} (hn : n ≠ 0) :
    0 ≤ (-1:ℝ)^k * diff k (ρ.moment s) n := by
  rw [ρ.alternating s k hn]
  exact tsum_nonneg (fun _ => mul_nonneg (pow_nonneg (signal_nn _ _) _)
    (pow_nonneg (sub_nonneg.mpr (signal_le _ _)) _))

end State

end Levels

end SymmetryOrder

end
