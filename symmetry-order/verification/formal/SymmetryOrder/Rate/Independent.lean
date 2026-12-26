import SymmetryOrder.Rate.Inversion
import Mathlib.Data.Real.Sqrt
import Mathlib.MeasureTheory.Integral.Bochner.Basic

noncomputable section

open Real MeasureTheory

namespace SymmetryOrder.Rate

/-!
# An independently sampled multiplier

The coefficient in the control cost comes from an actual expectation
of squared scores. In particular it is generally not the square of
the mean rate. This protocol differs from an operator acting on the
same score in the same preparation.
-/

variable {A : Type*} [AddCommGroup A] [Module ℝ A] (P : Experiment A)

/-- For independent response and control arm the conditional control
cost is Q(v • b). Integrate over a separate rate sample. -/
theorem factor {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) (v : Ω → ℝ)
    (h : Integrable (fun x => v x^2) μ) (b : A) :
    Integrable (fun x => P.trial.cost (v x • b)) μ ∧
    (∫ x, P.trial.cost (v x • b) ∂μ) = (∫ x, v x^2 ∂μ)*P.trial.cost b := by
  simp_rw [P.quadratic]
  exact ⟨h.mul_const _,integral_mul_const _ _⟩

def coupled (m : ℝ) (hm : 0 ≤ m) : Prediction.Trial (A × A) where
  signal := P.pair.signal
  cost x := (P.trial.cost x.1+m*P.trial.cost x.2)/2
  cross x y := (P.trial.cross x.1 y.1+m*P.trial.cross x.2 y.2)/2
  zero := by simp [P.trial.zero]
  sum x y := by simp only [Prod.fst_add,Prod.snd_add,P.trial.sum]; ring
  risk x := by
    change 2*(P.trial.signal x.1/2) - _ ≤ _
    linarith [P.trial.risk x.1,mul_nonneg hm (P.positive x.2)]

variable {m : ℝ} (hm : 0 ≤ m)

def evenMean (l : ℝ) := (coupled P m hm).sym (Experiment.line A 1 l)
def oddMean (l : ℝ) := (coupled P m hm).ord (Experiment.line A 1 l)

theorem effective (x y : A) :
    (coupled P m hm).gain (x,y) = P.pair.gain (x,√m • y) := by
  change 2*(P.trial.signal x/2) - (P.trial.cost x + m*P.trial.cost y)/2 = _
  rw [P.pooled,Prediction.Trial.gain,P.quadratic,Real.sq_sqrt hm]
  ring

theorem weighted_total : (coupled P m hm).total = P.I := by
  apply le_antisymm
  · apply Prediction.Trial.sym_le
    rintro ⟨a,b⟩ _
    rw [effective P hm]
    exact (P.pair.universal _).trans_eq P.all_scores
  · unfold Experiment.I
    rw [div_le_iff₀ (by norm_num : (0:ℝ)<2)]
    apply Prediction.Trial.sym_le
    intro a _
    have h := (coupled P m hm).universal (a,0)
    rw [effective P hm,smul_zero,P.pooled,P.trial.zero] at h
    linarith

theorem match_scores (l : ℝ) : evenMean P hm l = P.even (√m*l) := by
  apply le_antisymm
  · apply Prediction.Trial.sym_le
    rintro _ ⟨a,rfl⟩
    rw [effective P hm,smul_smul]
    exact P.pair.test _ (show _ ∈ Experiment.line A 1 (√m*l) from ⟨a,rfl⟩)
  · apply Prediction.Trial.sym_le
    rintro _ ⟨a,rfl⟩
    rw [← smul_smul,← effective P hm]
    exact (coupled P m hm).test _ (show _ ∈ Experiment.line A 1 l from ⟨a,rfl⟩)

theorem pair_mean (l : ℝ) :
    evenMean P hm l = P.I/(1+l^2*m) ∧
    oddMean P hm l = l^2*m*P.I/(1+l^2*m) ∧
    evenMean P hm l+oddMean P hm l = P.I := by
  have hs : evenMean P hm l+oddMean P hm l = P.I :=
    ((coupled P m hm).decompose _).trans (weighted_total P hm)
  have he : evenMean P hm l = P.I/(1+l^2*m) := by
    rw [match_scores,(P.readings _).1,mul_pow,Real.sq_sqrt hm,mul_comm m]
  refine ⟨he,?_,hs⟩
  have h : 0 < 1+l^2*m := by positivity
  have eq : P.I/(1+l^2*m) + l^2*m*P.I/(1+l^2*m) = P.I := by
    field_simp
  linarith

theorem mean_square {B C : Type*} [AddCommGroup B] [AddCommGroup C]
    [Module ℝ B] [Module ℝ C] {Q : Experiment B} {U : Experiment C} {z l : ℝ}
    (L : Link Q U P) (hp : 0 < reference U z) (hl : l ≠ 0) :
    0 < evenMean P hm l ∧ squared (reference U z) (evenMean P hm l)/l^2 = m := by
  rw [match_scores]
  have e := L.decode hp (√m*l)
  rw [e.2.2,mul_pow,Real.sq_sqrt hm,mul_div_cancel_right₀ _ (pow_ne_zero _ hl)]
  exact ⟨e.1,rfl⟩

end SymmetryOrder.Rate
