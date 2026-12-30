import SymmetryOrderLaw.Mixing
import SymmetryOrderLaw.StateSpace
import SymmetryOrderLaw.Equivalence
import Mathlib.Analysis.SpecialFunctions.Exponential
import Mathlib.Analysis.ODE.Gronwall

/-!
From a family of full histories to isospectrality and the information sum.
The exponential solves the equation derived from the histories. Its action
outside their span is auxiliary. No positivity there is used.
-/

namespace SymmetryOrderLaw

open Matrix Finset
open scoped Matrix.Norms.Operator ComplexOrder

noncomputable section

variable {d : Type} [Fintype d] [DecidableEq d]
variable {Γ : Set (ℝ → Mat d)} {K D : Set (Mat d)}
variable {L : Mat d →ₗ[ℝ] Mat d} {ρ σ : ℝ → Mat d}

/-- Initial-value evolution obtained from the observed generator. -/
def linearFlow (L : Mat d →ₗ[ℝ] Mat d) (t : ℝ) (X : Mat d) :=
  NormedSpace.exp ℝ (t • L.toContinuousLinearMap) X

omit [DecidableEq d] in
theorem linearFlow_zero (X : Mat d) : linearFlow L 0 X = X := by
  have h0 : (0 : ℝ) • L.toContinuousLinearMap = (0 : Mat d →L[ℝ] Mat d) := by
    apply ContinuousLinearMap.ext
    intro Y
    change (0 : ℝ) • L Y = (0 : Mat d)
    exact zero_smul ℝ (L Y)
  have e : NormedSpace.exp ℝ ((0 : ℝ) • L.toContinuousLinearMap) =
      (1 : Mat d →L[ℝ] Mat d) := (congrArg (NormedSpace.exp ℝ) h0).trans (NormedSpace.exp_zero)
  exact DFunLike.congr_fun e X

theorem linearFlow_follows (X : Mat d) : Follows L (fun t => linearFlow L t X) := by
  intro t
  have h := (hasDerivAt_exp_smul_const' L.toContinuousLinearMap t).clm_apply
    (hasDerivAt_const t X)
  rw [map_zero, add_zero] at h
  exact h

theorem solution_eq_linearFlow (h : Follows L ρ) :
    ρ = (fun t => linearFlow L t (ρ 0)) := by
  let v := fun _ : ℝ => (L : Mat d → Mat d)
  apply ODE_solution_unique_univ (v := v)
    (s := fun _ => Set.univ) (t₀ := 0)
    (fun _ => L.toContinuousLinearMap.lipschitz.lipschitzOnWith)
  · exact fun t => ⟨h t,Set.mem_univ _⟩
  · exact fun t => ⟨linearFlow_follows _ t,Set.mem_univ _⟩
  · exact (linearFlow_zero _).symm

theorem HistoryData.flow (h : HistoryData Γ K) (ne : Γ.Nonempty) :
    ∃ L : Mat d →ₗ[ℝ] Mat d, EvolvesOn (linearFlow L) L K ∧
      ∀ γ ∈ Γ, Follows L γ := by
  obtain ⟨B,hB⟩ := h.generator ne
  refine ⟨B,⟨linearFlow_zero,fun t => (NormedSpace.exp ℝ
    (t • B.toContinuousLinearMap)).continuous, ?_, linearFlow_follows⟩,hB⟩
  intro t X hx
  obtain ⟨γ,hγ,rfl⟩ := h.through X hx
  rw [← congrFun (solution_eq_linearFlow (hB _ hγ)) t]
  exact h.inside γ hγ t

/-- Derivative uniqueness and mixture closure suffice for the dynamical
part. The extra minimum-overlap trials are only required on a dense family. -/
theorem law_from_histories (h : HistoryData Γ K) (mem : ρ ∈ Γ)
    (sub : D ⊆ K) (dense : K ⊆ closure D) (low : ApproxTrials K D)
    (hs : ∀ t, (σ t).IsHermitian) (avg : ∀ t, MomentMatch (ρ t) (σ t)) :
    let hh := fun t => (h.valid _ (h.inside ρ mem t)).1.isHermitian
    SpectrallyConstant ρ hh ∧
    ∀ u v, symmetricInfo (hs u) + orderedInfo (hh u) (hs u) =
      symmetricInfo (hs v) + orderedInfo (hh v) (hs v) := by
  intro hh
  obtain ⟨L,flow,all⟩ := h.flow ⟨ρ,mem⟩
  obtain ⟨hk,states⟩ := compact_closure_of_states h.valid
  have result := law_from_approximation hk h.convex states sub dense low flow
    hh hs (h.inside ρ mem) (all ρ mem) avg
  exact ⟨fun u v => (result u v).1,fun u v => (result u v).2⟩

end

end SymmetryOrderLaw
