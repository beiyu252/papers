import Unified.Orbit

/-! A complete counterexample under a fixed real-linear generator.
No positivity of this generator's flow away from the specified orbit
is required or asserted. -/
noncomputable section
namespace Unified.Orbit
open Matrix SymmetryOrderLaw
open scoped Matrix.Norms.Operator ComplexOrder

def osc (s : ℝ) : Q := pencil (Real.cos s) (Real.sin s)
def axisX : Q := pencil 1 0 - pencil 0 0
def axisY : Q := pencil 0 1 - pencil 0 0

theorem circle (s : ℝ) : Real.cos s ^ 2 + Real.sin s ^ 2 = 1 :=
  (add_comm _ _).trans (Real.sin_sq_add_cos_sq s)

theorem osc_expansion (s : ℝ) :
    osc s = pencil 0 0 + Real.cos s • axisX + Real.sin s • axisY := by
  apply Matrix.ext
  intro i j
  fin_cases i <;> fin_cases j <;>
    simp [axisX,axisY,osc,pencil,Complex.real_smul] <;> ring

def generator : Q →ₗ[ℝ] Q where
  toFun A := (18 * (A 0 1).re / Real.sqrt 35) • axisY -
    (18 * (A 0 2).re / Real.sqrt 14) • axisX
  map_add' A B := by
    simp only [Matrix.add_apply,Complex.add_re,mul_add,add_div,add_smul]
    abel
  map_smul' c A := by
    simp only [RingHom.id_apply, Matrix.smul_apply, Complex.real_smul, Complex.re_ofReal_mul,
      smul_sub, smul_smul]
    congr 2 <;> ring

theorem generator_on (s : ℝ) :
    generator (osc s) = (-Real.sin s) • axisX + Real.cos s • axisY := by
  have a : Real.sqrt 35 ≠ 0 := (Real.sqrt_pos.mpr (by norm_num)).ne'
  have b : Real.sqrt 14 ≠ 0 := (Real.sqrt_pos.mpr (by norm_num)).ne'
  have x : 18 * (osc s 0 1).re / Real.sqrt 35 = Real.cos s := by
    change 18 * ((Real.sqrt 35 : ℂ) * ↑(Real.cos s) / 18).re / Real.sqrt 35 = _
    rw [show (18:ℂ) = ↑(18:ℝ) by norm_num,← Complex.ofReal_mul,← Complex.ofReal_div,Complex.ofReal_re]
    field_simp
  have y : 18 * (osc s 0 2).re / Real.sqrt 14 = Real.sin s := by
    change 18 * ((Real.sqrt 14 : ℂ) * ↑(Real.sin s) / 18).re / Real.sqrt 14 = _
    rw [show (18:ℂ) = ↑(18:ℝ) by norm_num,← Complex.ofReal_mul,← Complex.ofReal_div,Complex.ofReal_re]
    field_simp
  change (18 * (osc s 0 1).re / Real.sqrt 35) • axisY -
    (18 * (osc s 0 2).re / Real.sqrt 14) • axisX = _
  rw [x,y,neg_smul,sub_eq_add_neg,add_comm]

theorem autonomous (s : ℝ) : HasDerivAt osc (generator (osc s)) s := by
  rw [generator_on]
  have h := ((hasDerivAt_const s (pencil 0 0)).add
    ((Real.hasDerivAt_cos s).smul_const axisX)).add ((Real.hasDerivAt_sin s).smul_const axisY)
  rw [zero_add] at h
  convert h using 1
  exact funext osc_expansion

theorem periodic : Function.Periodic osc (2 * Real.pi) := by
  intro x
  simp [osc]

theorem osc_state (s : ℝ) : State (osc s) := state (circle s)

theorem exact_failure :
    (∀ s, State (osc s)) ∧ (∀ s, HasDerivAt osc (generator (osc s)) s) ∧
    Function.Periodic osc (2 * Real.pi) ∧
    (∀ s, predictionRead (osc s) (osc_state s) = 1/5) ∧
    entropyRead _ (osc_state (Real.pi / 2)) < entropyRead _ (osc_state 0) := by
  refine ⟨osc_state,autonomous,periodic,fun s => prediction (circle s),?_⟩
  have e : ∀ (A B : Q) (_ : State A) (_ : State B), A = B →
      ∀ ha hb, entropyRead A ha = entropyRead B hb := by
    rintro A B _ _ rfl ha hb
    rfl
  rw [e _ _ (osc_state (Real.pi/2)) (state (x:=0) (y:=1) (by norm_num))
    (by simp [osc]),e _ _ (osc_state 0) (state (x:=1) (y:=0) (by norm_num)) (by simp [osc])]
  exact entropy_endpoints

end Unified.Orbit
