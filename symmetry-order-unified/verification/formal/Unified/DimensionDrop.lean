import Unified.FiberChart

/-! Chart of a regular equation along one vertical direction. It
reduces the dimension of the fiber, leaving all parameters intact. -/
noncomputable section
namespace Unified.Incidence

open Set Filter Topology Metric MeasureTheory Module
open scoped ENNReal ContDiff

variable {P E : Type} [NormedAddCommGroup P] [NormedSpace ℝ P]
  [NormedAddCommGroup E] [NormedSpace ℝ E]

variable {s : Set (P × E)} {f g : P × E → ℝ} {u : E}

variable [FiniteDimensional ℝ P] [FiniteDimensional ℝ E]

theorem reduction (h : Isolated f s) {x : P × E}
    (hu : u ≠ 0) (ha : AnalyticAt ℝ g x)
    (nz : fderiv ℝ g x (0,u) ≠ 0) (hg : ∀ y ∈ s, g y = 0) :
    ∃ (K : Submodule ℝ E) (T : Set (P × K)) (χ : P × K → P × E),
      finrank ℝ K < finrank ℝ E ∧ χ '' T ∈ 𝓝[s] x ∧
        (∀ w ∈ T, AnalyticAt ℝ χ w) ∧ Isolated (f ∘ χ) T := by
  obtain ⟨b,hb⟩ := dual hu
  let K := LinearMap.ker b
  have lt : finrank ℝ K < finrank ℝ E := by
    apply Submodule.finrank_lt
    intro e
    have nu : u ∈ K := e.symm ▸ Submodule.mem_top
    exact one_ne_zero (hb.symm.trans nu)
  let q := b.comp (ContinuousLinearMap.snd ℝ P E)
  let v : P × E := (0,u)
  let F := changeCoord v q g
  have fst (z : P × E) : (F z).1 = z.1 := by simp [F,changeCoord,v]
  obtain ⟨G,left,right⟩ := change_inverse (show q v = 1 from hb) ha nz
  let χ := G ∘ incl P K
  let T := {w : P × K | χ w ∈ s ∧
    ∀ᶠ z in 𝓝 (incl P K w), F (G z) = z ∧ AnalyticAt ℝ G z}
  have an (w) (hw : w ∈ T) : AnalyticAt ℝ χ w :=
    hw.2.self_of_nhds.2.comp ((incl P K).analyticAt _)
  refine ⟨K,T,χ,lt,?_,an,pullback fst h (fun _ hw => hw.1) an ?_⟩
  · rw [mem_nhdsWithin_iff_eventually]
    have ct := (change_analytic v q ha).continuousAt
    filter_upwards [left,ct.eventually right.eventually_nhds] with y hy ey ys
    have ky : (F y).2 ∈ K :=
      (new_value (show q v = 1 from hb) g y).trans (hg y ys)
    let w : P × K := ((F y).1,⟨(F y).2,ky⟩)
    have e : χ w = y := hy
    exact ⟨w,⟨e.symm ▸ ys,ey⟩,e⟩
  · intro z hz
    exact (((incl P K).continuous.continuousAt).eventually hz.2).mono (fun _ hw => hw.1)

end Unified.Incidence
