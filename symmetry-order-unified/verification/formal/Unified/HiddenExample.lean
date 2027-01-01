import Unified.QubitLoop

/-! Local rank is strictly more permissive than an autonomous
linear equation on the observed matrix itself, even on a compact interval. -/
noncomputable section
namespace Unified.ShortExamples

open Set Filter Topology Matrix SymmetryOrderLaw Contact Window Realization
open scoped Matrix.Norms.Operator ComplexOrder

open Real

theorem returns : loop 0 = loop π := by
  simp [loop,Real.cos_two_pi,Real.sin_two_pi]

theorem diverges : loop (π/4) ≠ loop (π/4 + π) := by
  intro e
  have h := congrArg (fun A : Two => (A 0 1).re) e
  rw [loop,loop] at h
  simp only [show 2 * (π / 4 + π) = 2 * (π / 4) + 2 * π by ring,
    Real.sin_add_two_pi,Real.cos_add_two_pi,Real.cos_add_pi,Real.sin_add_pi,
    show 2 * (π / 4) = π / 2 by ring,Real.sin_pi_div_two,Real.cos_pi_div_two] at h
  norm_num [qubit,Real.cos_pi_div_four] at h
  linarith [Real.sqrt_pos_of_pos (by norm_num : (0:ℝ) < 2)]

def periodWindow := Icc (0:ℝ) (2*π)

theorem strict :
    Rigid loop ∧ LocalRank loop periodWindow ∧
      ¬ ∃ L, Solves L loop periodWindow := by
  have ne : periodWindow.Nontrivial :=
    ⟨0,left_mem_Icc.mpr (by positivity),2*π,right_mem_Icc.mpr (by positivity),
      by linarith [Real.pi_pos]⟩
  have m : Model loop := by
    obtain ⟨C,⟨h,e⟩,_⟩ := (criterion ordConnected_univ
      (show (univ : Set ℝ).Nontrivial from Set.nontrivial_univ)).mp loop_small.local_rank
    rwa [show loop = C from funext fun t => e (mem_univ t)]
  have rank : LocalRank loop periodWindow :=
    (criterion ordConnected_Icc ne).mpr ⟨loop,⟨m,fun _ _ => rfl⟩,fun _ h =>
      same_model h.1 m h.2.symm (interval_samples ordConnected_Icc ne)⟩
  refine ⟨loop_rigid,rank,?_⟩
  rintro ⟨L,sol⟩
  have z : (0:ℝ) ∈ periodWindow := left_mem_Icc.mpr (by positivity)
  obtain ⟨B,⟨d,e⟩,_⟩ := sol.unique ⟨0,z⟩
  have sh : Follows L (fun t => B (t+π)) := fun t => (d (t+π)).comp_add_const t π
  have start : B 0 = B (0+π) := by
    rw [zero_add,← e z,← e (show π ∈ periodWindow from ⟨pi_pos.le,by linarith [pi_pos]⟩)]
    exact returns
  have u : π/4 ∈ periodWindow := ⟨by positivity,by linarith [pi_pos]⟩
  have v : π/4 + π ∈ periodWindow := ⟨by positivity,by linarith [pi_pos]⟩
  exact diverges ((e u).trans ((congrFun (unique_at d sh start) (π/4)).trans (e v).symm))

end Unified.ShortExamples
