import Unified.AccumulationSets
import Unified.OrbitLevelSets

/-!
Propagate affine matrix constraints from a set with a finite cluster
point. No positivity is used outside the sample times.
-/
noncomputable section
namespace Unified.Contact

open Set Filter Topology Matrix SymmetryOrderLaw
open scoped Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I] {A : ℝ → Mat I} {a : ℝ}

def Reading (X : Mat I) (c : ℝ) : Prop := ∃ h : State X, entropyRead X h = c

def natural (I : Type) [Fintype I] (c : ℝ) := c * Real.log 2 - Real.log (Fintype.card I)

theorem read_iff {X : Mat I} (h : State X) (c : ℝ) :
    Reading X c ↔ ∑ i, h.1.1.eigenvalues i * Real.log (h.1.1.eigenvalues i) = natural I c := by
  have eq : Reading X c ↔ bits h.1.1.eigenvalues = c := by
    rw [bits_deficit]
    exact ⟨fun ⟨_,e⟩ => e,fun e => ⟨h,e⟩⟩
  rw [eq]
  unfold bits natural
  rw [div_eq_iff (Real.log_pos (by norm_num : (1:ℝ) < 2)).ne',eq_sub_iff_add_eq,add_comm]

omit [DecidableEq I] in
theorem hermitian_global (ha : ∀ t, AnalyticAt ℝ A t)
    (hv : ∃ᶠ t in 𝓝[≠] a, (A t).IsHermitian) : ∀ t, (A t).IsHermitian := by
  let adj : Mat I →ₗ[ℝ] Mat I :=
    { toFun := star
      map_add' := star_add
      map_smul' := by intro r X; simp only [RingHom.id_apply,star_smul,star_trivial] }
  have g : AnalyticOnNhd ℝ (adj ∘ A) univ :=
    fun t _ => (adj.toContinuousLinearMap.analyticAt _).comp (ha t)
  have e := g.eqOn_of_preconnected_of_frequently_eq (fun t _ => ha t)
    isPreconnected_univ (mem_univ a) (show ∃ᶠ t in 𝓝[≠] a, adj (A t) = A t from hv)
  exact fun t => e (mem_univ t)

theorem trace_global (ha : ∀ t, AnalyticAt ℝ A t)
    (hv : ∃ᶠ t in 𝓝[≠] a, (A t).trace.re = 1) : ∀ t, (A t).trace.re = 1 := by
  have h : AnalyticOnNhd ℝ (realTrace I ∘ A) univ :=
    fun t _ => ((realTrace I).analyticAt _).comp (ha t)
  have e := h.eqOn_of_preconnected_of_frequently_eq (analyticOnNhd_const (v := 1))
    isPreconnected_univ (mem_univ a) hv
  exact fun t => e (mem_univ t)

omit [DecidableEq I] in
theorem natural_analytic {c : ℝ → ℝ} (hc : AnalyticAt ℝ c a) :
    AnalyticAt ℝ (fun t => natural I (c t)) a :=
  (hc.fun_mul analyticAt_const).fun_sub analyticAt_const

end Unified.Contact
