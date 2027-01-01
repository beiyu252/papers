import Unified.BoundedPart

/-! Entropy rigidity of a linear observation with arbitrary hidden
coordinates. No density-matrix structure is required of the input. -/
noncomputable section
namespace Unified.Realization

open Set Filter Topology Module SymmetryOrderLaw Contact
open scoped Matrix.Norms.Operator

variable {V : Type} [NormedAddCommGroup V] [NormedSpace ℝ V] [FiniteDimensional ℝ V]

open Observations BoundedChain Germs IntermediateField

variable {M : V →ₗ[ℝ] V} {v : V}

theorem time_operator (M : V →ₗ[ℝ] V) (v : V) :
    ∃ T : Module.End ℂ (part M v),
      ∀ (f : part M v) t, HasDerivAt f.val ((T f).val t) t := by
  choose g hg using derivative (M := M) (v := v)
  exact ⟨{ toFun := g
           map_add' := fun f h => Subtype.ext (funext fun t =>
             (hg (f+h) t).unique ((hg f t).add (hg h t)))
           map_smul' := fun c f => Subtype.ext (funext fun t =>
             (hg (c • f) t).unique ((hg f t).const_smul c)) }, hg⟩

variable {I : Type} [Fintype I] [DecidableEq I] {b : V →ₗ[ℝ] Mat I}

theorem entries (hv : ∀ t, State (output M v b t)) (i j : I) :
    (fun t => output M v b t i j) ∈ part M v :=
  ⟨⟨(Matrix.entryLinearMap ℝ ℂ i j).comp b,rfl⟩,
    bounded state_compact hv ⟨_,Matrix.entryLinearMap ℝ ℂ i j,rfl⟩⟩

theorem fields (hv : ∀ t, State (output M v b t)) (a : ℝ) :
    ∃ s : Finset (G a), (∀ z ∈ s, Directions.Mode ℂ (time a) z) ∧
      ∀ i j, Germs.analytic (entry (analytic M v b a) i j) ∈ adjoin ℂ (s : Set (G a)) := by
  obtain ⟨T,dt⟩ := time_operator M v
  obtain ⟨s,ms,hs⟩ := generated T (fun f => f.2.2) dt a
    (fun f => analytic_observation (regular M v) ⟨_,f.2.1⟩ a)
  exact ⟨s,ms,fun i j => hs ⟨_,entries hv i j⟩⟩

theorem rigidity {S : Set ℝ} {c : ℝ} (hs : Accumulates S)
    (h : ∀ s ∈ S, Reading (output M v b s) c) :
    (∀ t, Reading (output M v b t) c) ∧ Rigid (output M v b) := by
  obtain ⟨a,ha⟩ := hs
  have z := level (analytic M v b) (a := a) (ha.mono h)
  have hv t := (z t).choose
  refine ⟨z,hv,TimeContinuation.via_criterion hv (analytic M v b) ?_
    Set.not_countable_univ (c := natural I c) (fun t _ => (read_iff (hv t) _).mp (z t))⟩
  intro u
  obtain ⟨m,mm,hm⟩ := fields hv u
  exact ⟨_,fun _ hf hp alg _ e => Germs.rigidity hf hp m mm alg e,hm⟩

end Unified.Realization
