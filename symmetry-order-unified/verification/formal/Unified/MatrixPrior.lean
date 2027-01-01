import Unified.SquareGap
import Unified.Information

/-! Literal embedding of the previous finite-state optimum into the
two-sided variational problem. The new decision variable may be any complex
matrix. A commuting self-adjoint decision attains the infimum. -/
noncomputable section
namespace Unified.Cosmos
open Matrix Finset MeasureTheory SymmetryOrderLaw
open SymmetryOrder.Kraus (diag mixed)
open scoped ComplexOrder ENNReal

variable {I : Type} [Fintype I] [DecidableEq I] {A : Mat I} {t : ℝ}

def matrixInput (h : State A) : Input (Mat I) where
  read := {
    toFun X := reading A X
    map_add' X Y := by simp only [reading,mul_add,trace_add,Complex.add_re]
    map_smul' r X := by
      simp only [reading, mul_smul_comm, trace_smul,Complex.smul_re,RingHom.id_apply] }
  unit := by
    change (A * 1).trace.re = 1
    rw [Matrix.mul_one,h.2]
  realStar X := by
    change (A * Xᴴ).trace.re = (A*X).trace.re
    rw [trace_mul_comm A,← show (A * X)ᴴ = Xᴴ * A by rw [conjTranspose_mul,h.1.isHermitian.eq],
      trace_conjTranspose]
    rfl
  positive X := by
    change 0 ≤ (A * (Xᴴ * X)).trace.re
    have hp := (Complex.nonneg_iff.mp (h.1.mul_mul_conjTranspose_same X).trace_nonneg).1
    rwa [trace_mul_cycle,trace_mul_cycle,Matrix.mul_assoc] at hp

variable [Nonempty I]

def whiteErrors (h : State A) : Errors (Mat I) :=
  quantum (matrixInput h) (matrixInput (white_state I))

theorem white_calibrated (h : State A) :
    Calibrated (whiteErrors h) Set.univ :=
  normalized _ _ all_scalars

def decision (a t x : ℝ) := t*x / (t*x+(1-t)*a)

theorem diagonal_equation {p : I → ℝ} (hp : ∀ i, 0 ≤ p i)
    (ht : t ∈ Set.Ioo (0:ℝ) 1) :
    let Z := diag (decision (weight I) t ∘ p)
    t • (diag p * Z) + ((1-t)*weight I) • Z = t • diag p := by
  dsimp only [SymmetryOrder.Kraus.diag,Function.comp_apply]
  rw [Matrix.diagonal_mul_diagonal]
  ext i j
  by_cases h : i=j
  · subst j
    simp only [Matrix.add_apply,Matrix.smul_apply,Matrix.diagonal_apply_eq,Complex.real_smul,
      ← Complex.ofReal_mul,← Complex.ofReal_add,Complex.ofReal_inj]
    have hm := mix_pos (weight_pos I) (hp i) ht
    unfold decision
    field_simp
  · simp [Matrix.diagonal_apply_ne _ h]

theorem stationarity (h : State A) {Z : Mat I} (hz : Z.IsHermitian)
    (eq : t • (A*Z) + ((1-t)*weight I) • Z = t • A) (Y : Mat I) :
    defect (matrixInput h) (matrixInput (white_state I)) t Z Y = 0 := by
  have e := congrArg (fun M => reading M Y) eq
  change t*reading A Y - (t*reading A (Zᴴ*Y) +
    (1-t)*reading (mixed I) (Y*Zᴴ)) = 0
  rw [hz.eq,white_reading,trace_mul_comm Y,← mul_assoc]
  simp only [reading,add_mul,smul_mul_assoc,trace_add,trace_smul,Complex.add_re,Complex.smul_re,
    smul_eq_mul,Matrix.mul_assoc] at e ⊢
  exact sub_eq_zero.mpr e.symm

theorem decision_identity {a x : ℝ} (ha : 0 < a) (hx : 0 ≤ x)
    (ht : t ∈ Set.Ioo (0:ℝ) 1) :
    t*x - t*(x*decision a t x) = t*(1-t) * ((1-t)*x+t*a-atom a t x) := by
  have hm := mix_pos ha hx ht
  unfold decision atom
  field_simp
  ring

theorem risk_scalar {p : I → ℝ} (hp : ∀ i, 0 ≤ p i) (norm : ∑ i, p i = 1)
    (ht : t ∈ Set.Ioo (0:ℝ) 1) :
    t - t*reading (diag p) (diag (decision (weight I) t ∘ p)) =
      t*(1-t)*(1-gain p t) := by
  have uni : ∑ _ : I, weight I = 1 := by
    simp [weight,Fintype.card_ne_zero]
  have h := sum_congr (s₁ := univ) rfl
    (fun i _ => decision_identity (weight_pos I) (hp i) ht)
  simp only [sum_sub_distrib, sum_add_distrib,← mul_sum,norm,uni,mul_one] at h
  rw [diagonal_read]
  simp only [SymmetryOrder.Kraus.diag,diagonal_apply_eq,Complex.ofReal_re,Function.comp_apply,gain]
  linear_combination h

theorem matrix_minimizer (h : State A) (ht : t ∈ Set.Ioo (0:ℝ) 1) :
    ∃ Z : Mat I, Z.IsHermitian ∧ (∀ W, Commute A W → Commute Z W) ∧
      risk (whiteErrors h) t Z = bayes (whiteErrors h) Set.univ t ∧
      bayes (whiteErrors h) Set.univ t = t*(1-t)*(1-gain h.1.isHermitian.eigenvalues t) := by
  let p := h.1.isHermitian.eigenvalues
  let d := decision (weight I) t
  obtain ⟨hp,V,hv,hw,repr⟩ := spectral_witness h
  have rep : A = rot V (diag p) := repr
  let Z := rot V (diag (d ∘ p))
  have hz : Z.IsHermitian := rot_hermitian V (SymmetryOrder.Kraus.diag_adj _)
  have eq : t • (A*Z) + ((1-t)*weight I) • Z = t • A := by
    rw [rep,show Z = rot V (diag (d ∘ p)) from rfl,rot_prod hv]
    have he := congrArg (rot V) (diagonal_equation hp.1 ht)
    simpa only [rot,mul_add,add_mul,mul_smul_comm,smul_mul_assoc] using he
  have sol := stationarity h hz eq
  have opt := exact_solution _ _ ht sol
  have bound : risk (whiteErrors h) t Z ≤ bayes (whiteErrors h) Set.univ t := by
    have close := (certificate _ _ ht le_rfl Z).mpr (fun y => by rw [sol y];simp)
    simpa only [add_zero] using close
  refine ⟨Z,hz,fun W e => spectral_comm hv hw d (rep ▸ e),
    le_antisymm bound (bayes_le _ ht (Set.mem_univ _)),?_⟩
  change bayes (quantum (matrixInput h) (matrixInput (white_state I))) Set.univ t = _
  rw [opt]
  change t - t*reading A Z = _
  have read : reading A Z = reading (diag p) (diag (d ∘ p)) := by
    rw [rep,show Z = rot V (diag (d ∘ p)) from rfl,reading,rot_prod hv,rot,
      SymmetryOrder.Kraus.trace_rotate V hv]
    rfl
  rw [read]
  exact risk_scalar hp.1 hp.2 ht

theorem matrix_profile (h : State A) (ht : t ∈ Set.Ioo (0:ℝ) 1) :
    profile (whiteErrors h) Set.univ t = gain h.1.isHermitian.eigenvalues t := by
  obtain ⟨_,_,_,_,e⟩ := matrix_minimizer h ht
  rw [profile,e,mul_div_cancel_left₀ _ (normalizer ht).ne',sub_sub_cancel]

end Unified.Cosmos
