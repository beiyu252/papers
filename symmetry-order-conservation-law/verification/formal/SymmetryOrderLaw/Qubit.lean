import SymmetryOrderLaw.Ellipse
import SymmetryOrderLaw.Conservation
import Mathlib.LinearAlgebra.Matrix.PosDef
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination

/-! The counterexample as a complex density matrix. -/

namespace SymmetryOrderLaw.Ellipse

open Matrix Real
open scoped ComplexOrder

noncomputable section

def qubit (u : Point) : Mat (Fin 2) :=
  !![↑((1 + u.2)/2), ↑(u.1/2); ↑(u.1/2), ↑((1-u.2)/2)]

theorem hermitian (u : Point) : (qubit u).IsHermitian := by
  change (qubit u)ᴴ = qubit u
  ext i j
  fin_cases i <;> fin_cases j <;> simp [qubit]

theorem trace_one (u : Point) : (qubit u).trace = 1 := by
  simp [qubit, trace, Fin.sum_univ_two]
  ring

theorem bloch_reading (u v : Point) :
    reading (qubit u) (qubit v) = (1 + u.1 * v.1 + u.2 * v.2) / 2 := by
  simp [reading, trace, Fin.sum_univ_two, qubit, Complex.mul_re]
  ring

theorem first_two_moments (u : Point) :
    let e := (hermitian u).eigenvalues
    e 0 + e 1 = 1 ∧ e 0 ^ 2 + e 1 ^ 2 = (1 + radiusSq u)/2 := by
  have h := trace_moment (hermitian u) 1
  have k := trace_moment (hermitian u) 2
  rw [pow_one, trace_one, Fin.sum_univ_two, pow_one, pow_one, Complex.one_re] at h
  rw [pow_two, Fin.sum_univ_two] at k
  refine ⟨h.symm, ?_⟩
  rw [← k]
  change reading (qubit u) (qubit u) = _
  rw [bloch_reading]
  unfold radiusSq
  ring

theorem unordered_pair (u : Point) {r : ℝ} (hr : radiusSq u = r^2) :
    let e := (hermitian u).eigenvalues
    (e 0 = (1+r)/2 ∧ e 1 = (1-r)/2) ∨
    (e 1 = (1+r)/2 ∧ e 0 = (1-r)/2) := by
  obtain ⟨s, q⟩ := first_two_moments u
  let e := (hermitian u).eigenvalues
  have s' : e 0 + e 1 = 1 := s
  have q' : e 0^2 + e 1^2 = (1 + r^2)/2 := by rw [← hr]; exact q
  rw [show e 1 = 1 - e 0 by linarith] at q'
  have h : (e 0 - (1 + r)/2) * (e 0 - (1-r)/2) = 0 := by nlinarith
  rcases mul_eq_zero.mp h with h | h
  · exact .inl ⟨sub_eq_zero.mp h, show e 1 = (1-r)/2 by linarith⟩
  · exact .inr ⟨show e 1 = (1+r)/2 by linarith, sub_eq_zero.mp h⟩

theorem physical_matrix (t : ℝ) : (qubit (orbit t)).PosDef := by
  let r := √(radiusSq (orbit t))
  have hr : radiusSq (orbit t) = r^2 := (Real.sq_sqrt (by
    unfold radiusSq
    positivity)).symm
  have hr1 : r^2 < 1 := hr ▸ full_rank t
  have h1 : 0 < (1 + r)/2 := by unfold r; positivity
  have h2 : 0 < (1 - r)/2 := by nlinarith
  rw [(hermitian _).posDef_iff_eigenvalues_pos]
  intro i
  rcases unordered_pair _ hr with ⟨a,b⟩ | ⟨b,a⟩ <;> fin_cases i <;>
    simp [a, b, h1, h2]

theorem spectral_entropy (u : Point) {r : ℝ} (hr : radiusSq u = r^2) :
    entropyBits (hermitian u).eigenvalues = binaryBits ((1 - r)/2) := by
  unfold entropyBits binaryBits
  rw [Fin.sum_univ_two, show 1 - (1-r)/2 = (1+r)/2 by ring]
  rcases unordered_pair _ hr with ⟨a,b⟩ | ⟨a,b⟩ <;> rw [a,b] <;> ring

theorem actual_entropy_drop :
    entropyBits (hermitian (orbit 1)).eigenvalues <
      entropyBits (hermitian (orbit 0)).eigenvalues := by
  rw [spectral_entropy _ (r := 3/4) (by rw [final_radius]; norm_num),
    spectral_entropy _ (r := 1/4) (by rw [initial_radius]; norm_num)]
  convert entropy_drop using 1 <;> norm_num

def normal : Point := (3 / √10, 1 / √10)

theorem normal_unit : radiusSq normal = 1 := by
  have he : (√10)^2 = 10 := Real.sq_sqrt (by norm_num)
  simp only [radiusSq, normal, div_pow, he]
  norm_num

theorem frozen_projector (u : Point) (h : radiusSq u = 1) : qubit u * qubit u = qubit u := by
  have hC : (u.1 : ℂ)^2 + (u.2 : ℂ)^2 = 1 := by
    unfold radiusSq at h
    exact_mod_cast h
  ext i j
  fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, qubit, Fin.sum_univ_two] <;>
    ring_nf <;> linear_combination hC / 4

theorem frozen_reading (u : Point) :
    reading (qubit normal) (qubit u) = readPlus u := by
  rw [bloch_reading]
  simp only [normal, readPlus]
  ring

/-- The frozen rank-one projection is precisely the upper spectral block:
the state has the form a I + r P, where r is strictly positive. -/
theorem half_spectral :
    ∃ r : ℝ, 0 < r ∧ qubit (orbit (1/2)) =
      ((1-r)/2 : ℝ) • (1 : Mat (Fin 2)) + r • qubit normal := by
  let x := (orbit (1/2)).2
  obtain ⟨e, ep⟩ := half_direction
  have hx : 0 < x := ep
  refine ⟨x * √10, by positivity, ?_⟩
  have hs : (↑(√(10:ℝ)) : ℂ) ≠ 0 := by exact_mod_cast (by positivity : √(10:ℝ) ≠ 0)
  simp only [qubit, e]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [normal, x, Complex.real_smul] <;> field_simp <;> ring

theorem actual_rate :
    HasDerivAt (fun t => reading (qubit normal) (qubit (orbit t)))
      (π / (4 * √5)) (1/2) := by
  simpa only [frozen_reading] using half_rate

theorem actual_obstruction :
    ¬ BranchTest (fun t => reading (qubit normal) (qubit (orbit t))) (1/2) :=
  obstruction actual_rate (by positivity)

end

end SymmetryOrderLaw.Ellipse
