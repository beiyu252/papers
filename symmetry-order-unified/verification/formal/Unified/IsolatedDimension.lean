import Unified.DimensionDrop

/-! Analytic incidence sets whose vertical sections have isolated
zeros have Hausdorff dimension at most the parameter dimension. -/
noncomputable section
namespace Unified.Incidence

open Set Filter Topology Metric MeasureTheory Module
open scoped ENNReal ContDiff

variable {P E : Type} [NormedAddCommGroup P] [NormedSpace ℝ P]
  [NormedAddCommGroup E] [NormedSpace ℝ E]

variable {s : Set (P × E)} {f g : P × E → ℝ} {u : E}

variable [FiniteDimensional ℝ P] [FiniteDimensional ℝ E]

theorem analytic_image {D : Set P} {χ : P → E} (h : ∀ z ∈ D, AnalyticAt ℝ χ z) :
    dimH (χ '' D) ≤ dimH D := by
  apply dimH_image_le_of_locally_lipschitzOn
  intro z hz
  have c : ContDiffAt ℝ 1 χ z := (h _ hz).contDiffAt
  obtain ⟨C,T,ht,hc⟩ := c.exists_lipschitzOnWith
  exact ⟨C,T,mem_nhdsWithin_of_mem_nhds ht,hc⟩

theorem isolated_bound (n : ℕ) (r : finrank ℝ E ≤ n) (h : Isolated f s) :
    dimH s ≤ finrank ℝ P := by
  induction n generalizing E with
  | zero =>
    refine (dimH_mono (subset_univ s)).trans ?_
    rw [Real.dimH_univ_eq_finrank,finrank_prod,Nat.eq_zero_of_le_zero r,add_zero]
  | succ n ih =>
    by_cases hn : finrank ℝ E ≤ n
    · exact ih hn h
    haveI : Nontrivial E := (Module.finrank_pos_iff (R := ℝ)).mp (by omega)
    obtain ⟨u,hu⟩ := exists_ne (0 : E)
    let v : P × E := (0,u)
    let g := along f v
    let D (k : ℕ) := {x ∈ s | g k x = 0 ∧ fderiv ℝ (g k) x v ≠ 0}
    have cover : s ⊆ ⋃ k, D k := by
      intro x hx
      obtain ⟨k,e,z⟩ := regular (h.analytic x hx) (h.zero x hx) (h.line hx hu)
      exact mem_iUnion.mpr ⟨k,hx,e,z⟩
    refine (dimH_mono cover).trans ?_
    rw [dimH_iUnion]
    apply iSup_le
    intro k
    by_contra! hi
    obtain ⟨x,hx,local_dim⟩ := exists_mem_nhdsWithin_lt_dimH_of_lt_dimH hi
    have sub : D k ⊆ s := fun _ h' => h'.1
    obtain ⟨K,T,χ,lt,near,an,isolated⟩ :=
      reduction (h.mono sub) hu (along_analytic (h.analytic x hx.1) v k)
        hx.2.2 (fun _ z => z.2.1)
    have small := ih (E := K) (by omega) isolated
    exact (local_dim (χ '' T) near).not_ge ((analytic_image an).trans small)

theorem Isolated.dimension (h : Isolated f s) : dimH s ≤ finrank ℝ P :=
  isolated_bound _ le_rfl h

end Unified.Incidence
