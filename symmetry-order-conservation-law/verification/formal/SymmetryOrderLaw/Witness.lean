import SymmetryOrderLaw.Qubit
import SymmetryOrderLaw.Density

/-!
The elliptical orbit defeats the lowest-layer hypothesis and violates
conservation of the actual two information terms. The strict conclusion
holds for any pair of averages with the indicated moment matching. A
two-conjugation twirl is supplied as a nonvacuous instance.
-/

namespace SymmetryOrderLaw.Ellipse

open Matrix Real
open scoped ComplexOrder

noncomputable section

def actualPlane : Set (Mat (Fin 2)) :=
  {X | ∃ u : Point, energy u ≤ 1 ∧ X = qubit u}

theorem orbit_mem (t : ℝ) : qubit (orbit t) ∈ actualPlane := by
  refine ⟨orbit t, ?_, rfl⟩
  rw [orbit, energy_fixed]
  norm_num [energy]

theorem signal_state (t : ℝ) : State (qubit (orbit t)) :=
  ⟨(physical_matrix t).posSemidef, by rw [trace_one, Complex.one_re]⟩

theorem minimum_unavailable : ¬ LowTrials actualPlane actualPlane := by
  intro h
  let v : Point := (0,-1)
  have hs : State (qubit v) := by
    refine ⟨?_, by rw [trace_one, Complex.one_re]⟩
    have e := posSemidef_conjTranspose_mul_self (qubit v)
    rw [show (qubit v)ᴴ = qubit v from hermitian v,
      frozen_projector v (by norm_num [v, radiusSq])] at e
    exact e
  obtain ⟨_, ⟨u,hu,rfl⟩, e⟩ := h _ (orbit_mem 0) _ hs
  rw [orbit, step_zero, bloch_reading, bloch_reading] at e
  norm_num [v] at e
  unfold energy at hu
  nlinarith [sq_nonneg u.1, sq_nonneg (u.2 + 1)]

def mixed : Mat (Fin 2) := qubit (0,0)
theorem mixed_herm : mixed.IsHermitian := hermitian _

def invert : Mat (Fin 2) := !![0,-1;1,0]

theorem invert_unitary : star invert * invert = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [star_eq_conjTranspose, Matrix.mul_apply, Fin.sum_univ_two, invert]

theorem mixed_commutes : Commute mixed invert := by
  change mixed * invert = invert * mixed
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [mixed, qubit, invert, Matrix.mul_apply, Fin.sum_univ_two]

theorem invert_signal (u : Point) :
    invert * qubit u * star invert = qubit (-u.1, -u.2) := by
  ext i j
  simp only [star_eq_conjTranspose, Matrix.mul_apply, Fin.sum_univ_two,
    Matrix.conjTranspose_apply]
  fin_cases i <;> fin_cases j <;> simp [qubit, invert] <;> ring

theorem mean_signals (u : Point) :
    (((1/2:ℝ):ℂ)) • qubit u + (((1/2:ℝ):ℂ)) • qubit (-u.1,-u.2) = mixed := by
  ext i j
  simp only [Matrix.add_apply, Matrix.smul_apply, smul_eq_mul]
  fin_cases i <;> fin_cases j <;> simp [qubit, mixed] <;> ring

theorem signal_twirl (u : Point) : MomentMatch (qubit u) mixed := by
  let U : Fin 2 → Mat (Fin 2) := ![1,invert]
  apply finite_twirl U (fun _ => 1/2)
  · intro i
    fin_cases i
    · simp [U]
    · exact invert_unitary
  · norm_num [Fin.sum_univ_two]
  · intro i
    fin_cases i
    · exact Commute.one_right _
    · exact mixed_commutes
  · rw [Fin.sum_univ_two]
    change ((1/2:ℝ):ℂ) • (1 * qubit u * star (1 : Mat (Fin 2))) +
      ((1/2:ℝ):ℂ) • (invert * qubit u * star invert) = mixed
    rw [star_one, one_mul, mul_one, invert_signal, mean_signals]

theorem strict_gain {A B : Mat (Fin 2)} (ha : A.IsHermitian) (hb : B.IsHermitian)
    (avg0 : MomentMatch (qubit (orbit 0)) A) (avg1 : MomentMatch (qubit (orbit 1)) B) :
    symmetricInfo ha + orderedInfo (hermitian (orbit 0)) ha <
      symmetricInfo hb + orderedInfo (hermitian (orbit 1)) hb := by
  rw [twirl_sum _ _ avg0, twirl_sum _ _ avg1]
  exact sub_lt_sub_left actual_entropy_drop _

theorem strict_twirl_gain :
    symmetricInfo mixed_herm + orderedInfo (hermitian (orbit 0)) mixed_herm <
    symmetricInfo mixed_herm + orderedInfo (hermitian (orbit 1)) mixed_herm :=
  strict_gain mixed_herm mixed_herm (signal_twirl _) (signal_twirl _)

end

end SymmetryOrderLaw.Ellipse
