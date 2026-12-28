import SymmetryOrder.Reaction.Limit
import SymmetryOrder.Prediction.MatrixStates

noncomputable section

open Matrix Finset
open scoped ComplexOrder

namespace SymmetryOrder.Reaction.Copies

/-!
# From the Born rule to the score bound for collective measurements
-/

abbrev Mat (N : ℕ) := Kraus.Mat (Word N)

def matrix (N : ℕ) (z : ℝ) : Mat N := diagonal fun x => ((weight z x/2^N:ℝ):ℂ)

theorem trace (N : ℕ) (z : ℝ) : Matrix.trace (matrix N z) = 1 := by
  rw [matrix,trace_diagonal,← Complex.ofReal_sum,← sum_div,normalized,div_self (by positivity),
    Complex.ofReal_one]

theorem psd (N : ℕ) {z : ℝ} (h : |z| ≤ 1) : (matrix N z).PosSemidef := by
  apply PosSemidef.diagonal
  intro x
  exact Complex.nonneg_iff.mpr ⟨div_nonneg (positive h x) (by positivity),rfl⟩

theorem factors {N : ℕ} (z : ℝ) (x : Word N) :
    matrix N z x x = ∏ i, matrix 1 z (fun _ => x i) (fun _ => x i) := by
  simp only [matrix,diagonal_apply_eq,weight,Fin.prod_univ_one,pow_one,← Complex.ofReal_prod,
    prod_div_distrib,prod_const,card_univ,Fintype.card_fin]

structure Instrument (N : ℕ) (Y : Type*) [Fintype Y] where
  effect : Y → Mat N
  positive : ∀ y, (effect y).PosSemidef
  sum : ∑ y, effect y = 1
  output : Y → ℝ

namespace Instrument

variable {N : ℕ} {Y : Type*} [Fintype Y] (M : Instrument N Y)

def conditional (x : Word N) (y : Y) := (M.effect y x x).re

def born (z : ℝ) (y : Y) := (Matrix.trace (matrix N z*M.effect y)).re

def f (x : Word N) := ∑ y, M.conditional x y * M.output y
def v (x : Word N) := ∑ y, M.conditional x y * (M.output y - M.f x)^2

def mean (z : ℝ) := ∑ y, M.born z y * M.output y
def noise (z : ℝ) := ∑ y, M.born z y * (M.output y - M.mean z)^2

theorem positiveEntry (x : Word N) (y : Y) : 0 ≤ M.conditional x y := by
  have h := ((M.positive y).submatrix (fun _ : Unit => x)).trace_nonneg
  simpa [Matrix.trace,conditional] using (Complex.nonneg_iff.mp h).1

theorem probability (x : Word N) : ∑ y, M.conditional x y = 1 := by
  simp only [conditional,← Complex.re_sum,← Matrix.sum_apply,M.sum,one_apply_eq,Complex.one_re]

theorem nonnegative (x : Word N) : 0 ≤ M.v x :=
  sum_nonneg (fun y _ => mul_nonneg (M.positiveEntry x y) (sq_nonneg _))

theorem average (z : ℝ) (Y' : Y → ℝ) :
    ∑ y, M.born z y * Y' y = avg z (fun x => ∑ y, M.conditional x y * Y' y) := by
  simp only [born,Matrix.trace,diag_apply,matrix,diagonal_mul,Complex.re_sum,
    Complex.mul_re,Complex.ofReal_re,Complex.ofReal_im,zero_mul,sub_zero,sum_mul,
    avg,conditional,mul_sum,sum_div]
  rw [sum_comm]
  apply sum_congr rfl
  intro x _
  apply sum_congr rfl
  intro y _
  ring

theorem expectation (z : ℝ) : M.mean z = avg z M.f := M.average z _

theorem cond (x : Word N) (a : ℝ) :
    (∑ y, M.conditional x y * (M.output y - a)^2) = M.v x + (M.f x-a)^2 := by
  have e (y : Y) : M.conditional x y * (M.output y - a)^2 =
      M.conditional x y * (M.output y - M.f x)^2 +
        (M.conditional x y*M.output y)*(2*M.f x-2*a) + M.conditional x y*(a^2-M.f x^2) := by
    ring
  simp_rw [e]
  rw [sum_add_distrib,sum_add_distrib,← sum_mul,← sum_mul,M.probability,← f,← v]
  ring

theorem exact (z : ℝ) : M.noise z = variance z M.f M.v := by
  rw [noise,average,expectation]
  simp_rw [M.cond]
  rfl

theorem limit {z g : ℝ} (n : 0 < N) (h : |z| ≤ 1) (d : HasDerivAt M.mean g z) :
    g^2*(1-z^2)/N ≤ M.noise z := by
  have w : M.mean = fun t => avg t M.f := funext M.expectation
  rw [w] at d
  rw [M.exact]
  exact bound n d h M.nonnegative

end Instrument
end SymmetryOrder.Reaction.Copies
