import Unified.RankRigidity

/-! A linear orbit that is physical exactly on the closed unit
interval. Its endpoints have the same spectrum. -/
noncomputable section
namespace Unified.ShortExamples

open Set Filter Topology Matrix SymmetryOrderLaw Contact Window Realization
open scoped Matrix.Norms.Operator ComplexOrder

abbrev Two := Mat (Fin 2)

def line (t : ℝ) : Two := diagonal ![(t : ℂ),1-t]

def slope : Two := diagonal ![(1 : ℂ),-1]

def linear : Two →ₗ[ℝ] Two := (realTrace (Fin 2)).smulRight slope

theorem normalized (t : ℝ) : (line t).trace.re = 1 := by
  simp [line,trace_diagonal,Fin.sum_univ_succ]

theorem legal (t : ℝ) : State (line t) ↔ t ∈ Icc (0:ℝ) 1 := by
  change (PosSemidef (line t) ∧ (line t).trace.re = 1) ↔ _
  rw [and_iff_left (normalized t),line,posSemidef_diagonal_iff]
  simp [Fin.forall_fin_two,Complex.nonneg_iff,sub_nonneg]

theorem expansion (t : ℝ) : line t = line 0 + t • slope := by
  apply Matrix.ext
  intro i j
  fin_cases i <;> fin_cases j <;>
    simp [line,slope,Complex.real_smul,sub_eq_add_neg]

theorem dynamics : Follows linear line := by
  intro t
  have e : linear (line t) = slope := by
    change (line t).trace.re • slope = slope
    rw [normalized,one_smul]
  rw [e]
  have d : HasDerivAt (fun s : ℝ => line 0 + s • slope) slope t := by
    simpa only [one_smul] using (((hasDerivAt_id' t).smul_const slope).const_add (line 0))
  exact d.congr_of_eventuallyEq (Eventually.of_forall expansion)

theorem finite_lifetime : ¬ Rigid line := by
  intro h
  have := (legal 2).mp (h.choose 2)
  norm_num at this

theorem level_finite (c : ℝ) : (Fiber line c).Finite := by
  have b := Contact.finite_hits dynamics finite_lifetime c (isCompact_Icc (a := (0:ℝ)) (b := 1))
  exact b.subset fun t ht => ⟨(legal t).mp ht.choose,ht⟩

theorem endpoints :
    let u := (legal 0).mpr (left_mem_Icc.mpr zero_le_one)
    let v := (legal 1).mpr (right_mem_Icc.mpr zero_le_one)
    sameSpectrum (⟨_,u⟩ : Snapshot (Fin 2)) ⟨_,v⟩ := by
  intro u v
  apply same_multiplicity
  intro k
  change ∑ i, u.1.1.eigenvalues i ^ k = ∑ i, v.1.1.eigenvalues i ^ k
  rw [← trace_moment u.1.1,← trace_moment v.1.1]
  simp [line,diagonal_pow,trace_diagonal,Fin.sum_univ_succ,add_comm]

end Unified.ShortExamples
