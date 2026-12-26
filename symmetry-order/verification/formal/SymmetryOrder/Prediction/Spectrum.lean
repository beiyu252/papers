import SymmetryOrder.Prediction.MatrixStates
import SymmetryOrder.Prediction.Optimum
import SymmetryOrder.Quantum.Exact

noncomputable section

open Matrix

namespace SymmetryOrder.Prediction.MatrixStates

open Kraus Probe

/-!
# Closed form of the optimum against a normalized trace

The measured statistic is the optimum over *all* self-adjoint tests.
The diagonal optimizer is proved optimal even against off-diagonal
scores. No measurement in a known eigenbasis is assumed by the definition.
-/

def contrast (a x : ℝ) := (x-a)/(x+a)
def term (a x : ℝ) := (x-a)^2/(2*(x+a))

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

def prepare {X : Mat ι} (h : Kraus.State X) := state X h.1 h.2

theorem expect_diag (p : ι → ℝ) (x : Mat ι) :
    expect (Kraus.diag p) x = ∑ i, p i * (x i i).re := by
  change (trace (Kraus.diag p*x)).re = _
  simp [Kraus.diag,Matrix.trace,Complex.re_sum]

def test (b : ι → ℝ) : selfAdjoint (Mat ι) := ⟨Kraus.diag b,diag_adj b⟩

theorem diag_cross (b : ι → ℝ) (x : Mat ι) (i : ι) :
    (Kraus.diag b*x + x*Kraus.diag b) i i =
      (b i:ℂ) * x i i + x i i * (b i:ℂ) := by
  simp [Kraus.diag]

variable [Nonempty ι]

def flatWeight (ι : Type*) [Fintype ι] := (Fintype.card ι : ℝ)⁻¹
def statistic {X : Mat ι} (h : Kraus.State X) := (single (prepare h)).total

omit [DecidableEq ι] in
theorem weight_pos (ι : Type*) [Fintype ι] [Nonempty ι] : 0 < flatWeight ι := by
  unfold flatWeight
  positivity

theorem white_diag (x : Mat ι) :
    (white ι).ev x = ∑ i, flatWeight ι * (x i i).re := by
  change (trace x).re / Fintype.card ι = _
  rw [← Finset.mul_sum,div_eq_inv_mul]
  simp [Matrix.trace,Complex.re_sum,flatWeight]

theorem stationarity {p : ι → ℝ} (h : Prob p) (x : selfAdjoint (Mat ι)) :
    let P := single (prepare (spectrum_diagonal h).state)
    P.signal x = P.cross (test (fun i => contrast (flatWeight ι) (p i))) x := by
  let a := flatWeight ι
  let b := fun i => contrast a (p i)
  let y := Kraus.diag b * x.val + x.val * Kraus.diag b
  change (expect (Kraus.diag p) x.val - (white ι).ev x.val)/2 =
    (expect (Kraus.diag p) y + (white ι).ev y)/4
  rw [expect_diag,white_diag,expect_diag,white_diag,← Finset.sum_sub_distrib,
    ← Finset.sum_add_distrib,Finset.sum_div,Finset.sum_div]
  apply Finset.sum_congr rfl
  intro i _
  have hp := h.1 i
  have ha := weight_pos ι
  unfold y b a
  rw [diag_cross]
  simp only [Complex.add_re,Complex.mul_re,Complex.ofReal_re,
    Complex.ofReal_im,mul_zero,sub_zero,contrast]
  field_simp
  ring

theorem diagonal_value {p : ι → ℝ} (h : Prob p) :
    statistic (spectrum_diagonal h).state = ∑ i, term (flatWeight ι) (p i) := by
  let b := fun i => contrast (flatWeight ι) (p i)
  unfold statistic single
  rw [State.optimum _ _ (test b) (stationarity h)]
  change (expect (Kraus.diag p) (Kraus.diag b) - (white ι).ev (Kraus.diag b))/2 = _
  rw [expect_diag,white_diag,← Finset.sum_sub_distrib,Finset.sum_div]
  apply Finset.sum_congr rfl
  intro i _
  simp only [Kraus.diag,Matrix.diagonal_apply_eq,Complex.ofReal_re,b,contrast,term]
  have hp := h.1 i
  have ha := weight_pos ι
  field_simp

theorem rotate_value {X Y : Mat ι} (hx : Kraus.State X) (hy : Kraus.State Y)
    (U : Mat ι) (hU : Uᴴ * U = 1) (hU' : U * Uᴴ = 1) (he : Y = U*X*Uᴴ) :
    statistic hy = statistic hx := by
  let u : unitary (Mat ι) := ⟨U,hU,hU'⟩
  have h : (prepare hx).along (State.conjugate u) = prepare hy := by
    apply MatrixStates.ext
    intro x
    rw [prepare,evolve]
    change (trace (U*X*Uᴴ*x)).re = (trace (Y*x)).re
    rw [he]
  have hp := one_preparation (prepare hx) u ⊤ ⊤
  rw [h,amount,amount,Trial.decompose,Trial.decompose] at hp
  exact hp.symm

theorem spectrum_value {X : Mat ι} {p : ι → ℝ} (hx : Kraus.State X) (h : Spectrum X p) :
    statistic hx = ∑ i, term (flatWeight ι) (p i) := by
  obtain ⟨hp,U,hU,hU',he⟩ := h
  rw [rotate_value (spectrum_diagonal hp).state hx U hU hU' he,diagonal_value hp]

end SymmetryOrder.Prediction.MatrixStates
