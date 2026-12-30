import Unified.Integral
import Mathlib.Analysis.Matrix
import Mathlib.LinearAlgebra.Matrix.Hermitian

/-! Work in an eigenbasis of the prepared state. Scores need not be diagonal.
The quadratic term is the diagonal of the matrix square, not the square
of the diagonal. -/
noncomputable section
namespace Unified
open Matrix Finset

def response (a t x : ℝ) := Real.sqrt (t*(1-t)) * (x-a)
def optimal (a t x : ℝ) := response a t x / (t*x+(1-t)*a)

theorem complete_square {a t x : ℝ} (ha : 0 < a) (ht : t ∈ Set.Ioo (0:ℝ) 1)
    (hx : 0 ≤ x) (y : ℝ) :
    atom a t x - (2 * response a t x * y - (t*x+(1-t)*a) * y^2) =
      (t*x+(1-t)*a) * (y - optimal a t x)^2 := by
  have hm := mix_pos ha hx ht
  have he : atom a t x = (response a t x)^2 / (t*x+(1-t)*a) := by
    rw [response, mul_pow, Real.sq_sqrt (mul_nonneg ht.1.le (sub_nonneg.mpr ht.2.le))]
    rfl
  rw [he, optimal]
  field_simp
  ring

variable {ι : Type} [Fintype ι]

def experiment (p : ι → ℝ) (t : ℝ) (Y : Matrix ι ι ℂ) : ℝ :=
  ∑ i, (2 * response (weight ι) t (p i) * (Y i i).re -
    (t*p i+(1-t)*weight ι) * ((Y*Y) i i).re)

theorem diagonal_bound {Y : Matrix ι ι ℂ} (h : Y.IsHermitian) (i : ι) :
    (Y i i).re ^ 2 ≤ ((Y*Y) i i).re := by
  have e (j : ι) : (Y i j * Y j i).re = (Y i j).re^2 + (Y i j).im^2 := by
    conv_lhs => rw [← h.apply j i]
    simp only [Complex.star_def, Complex.mul_re, Complex.conj_re, Complex.conj_im]
    ring
  rw [Matrix.mul_apply, Complex.re_sum]
  simp_rw [e]
  exact le_trans (le_add_of_nonneg_right (sq_nonneg (Y i i).im))
    (Finset.single_le_sum (f := fun j => (Y i j).re^2 + (Y i j).im^2)
      (fun _ _ => by positivity) (mem_univ i))

variable [Nonempty ι]

theorem experiment_le {p : ι → ℝ} (hp : ∀ i, 0 ≤ p i) {t : ℝ}
    (ht : t ∈ Set.Ioo (0:ℝ) 1) {Y : Matrix ι ι ℂ} (hy : Y.IsHermitian) :
    experiment p t Y ≤ gain p t := by
  apply sum_le_sum
  intro i _
  have hm := mix_pos (weight_pos ι) (hp i) ht
  have e := complete_square (weight_pos ι) ht (hp i) (Y i i).re
  have sq := mul_nonneg hm.le (sq_nonneg ((Y i i).re - optimal (weight ι) t (p i)))
  exact le_trans (sub_le_sub_left (mul_le_mul_of_nonneg_left (diagonal_bound hy i) hm.le) _)
    (sub_nonneg.mp (e.symm ▸ sq : 0 ≤ atom (weight ι) t (p i) -
      (2 * response (weight ι) t (p i) * (Y i i).re -
        (t*p i+(1-t)*weight ι) * (Y i i).re^2)))

theorem measurement_optimum {p : ι → ℝ} (hp : ∀ i, 0 ≤ p i) {t : ℝ}
    (ht : t ∈ Set.Ioo (0:ℝ) 1) :
    IsGreatest {z : ℝ | ∃ Y : Matrix ι ι ℂ, Y.IsHermitian ∧ experiment p t Y = z}
      (gain p t) := by
  classical
  let b := fun i => optimal (weight ι) t (p i)
  let Y := diagonal (fun i => (b i : ℂ))
  refine ⟨⟨Y, ?_, ?_⟩, ?_⟩
  · exact isHermitian_diagonal_iff.mpr (fun i => by simp [IsSelfAdjoint])
  · unfold experiment gain
    refine sum_congr rfl (fun i _ => ?_)
    have e := complete_square (weight_pos ι) ht (hp i) (b i)
    have eq : b i = optimal (weight ι) t (p i) := rfl
    rw [← eq, sub_self, zero_pow (by decide : 2 ≠ 0), mul_zero] at e
    simpa [Y, Matrix.diagonal_mul_diagonal, pow_two] using (sub_eq_zero.mp e).symm
  · rintro _ ⟨Y',hY',rfl⟩
    exact experiment_le hp ht hY'

end Unified
