import SymmetryOrderLaw.Recovery

/-!
Pass to the closure without assuming the lowest overlap is attained.
The flow is continuous in the initial slice and solves a common equation.
No positivity assumption is imposed outside the closure.
-/

namespace SymmetryOrderLaw

open Matrix Finset
open scoped Matrix.Norms.Operator ComplexOrder InnerProductSpace

noncomputable section

variable {d : Type} [Fintype d] [DecidableEq d]
variable {A B : Mat d}

variable {K D : Set (Mat d)} {L : Mat d →ₗ[ℝ] Mat d}

/-- The preparation in K can depend arbitrarily on the trial, comparison
state and error tolerance. -/
def ApproxTrials (K D : Set (Mat d)) : Prop :=
  ∀ U ∈ D, ∀ Y, State Y → ∀ ε : ℝ, 0 < ε →
    ∃ W ∈ K, reading U W ≤ reading U Y + ε

omit [DecidableEq d] in
theorem closure_trials (hk : IsCompact (closure K)) (lo : ApproxTrials K D) :
    LowTrials (closure K) D := by
  classical
  intro U hu Y hy
  obtain ⟨W,hw,_⟩ := lo U hu Y hy 1 one_pos
  have ct : Continuous (fun X : Mat d => reading U X) :=
    (realTrace d).continuous.comp (continuous_const.mul continuous_id)
  obtain ⟨Z,hz,hm⟩ := hk.exists_isMinOn ⟨W,subset_closure hw⟩ ct.continuousOn
  refine ⟨Z,hz,?_⟩
  by_contra! he
  have hp : 0 < (reading U Z - reading U Y)/2 := half_pos (sub_pos.mpr he)
  obtain ⟨B,hb,eb⟩ := lo U hu Y hy _ hp
  have hzb : reading U Z ≤ reading U B := hm (subset_closure hb)
  linarith

/-- Evolution with elapsed time t from an input X. -/
def EvolvesOn (T : ℝ → Mat d → Mat d) (L : Mat d →ₗ[ℝ] Mat d)
    (K : Set (Mat d)) : Prop :=
  (∀ X, T 0 X = X) ∧
  (∀ t, Continuous (T t)) ∧
  (∀ t, Set.MapsTo (T t) K K) ∧
  (∀ X, Follows L (fun t => T t X))

omit [DecidableEq d] in
theorem closure_complete {T : ℝ → Mat d → Mat d} (h : EvolvesOn T L K) :
    CompleteOn L (closure K) := by
  obtain ⟨zero,ct,into,ode⟩ := h
  intro X hx t
  refine ⟨fun s => T (s-t) X, by change T (t-t) X = X; rw [sub_self, zero], fun s => ?_, fun s => ?_⟩
  · exact (into (s-t)).closure (ct (s-t)) hx
  · have hs : HasDerivAt (fun u : ℝ => u-t) 1 s :=
      (hasDerivAt_id' s).sub_const t
    have e := (ode X (s-t)).scomp s hs
    simpa only [Function.comp_def, one_smul] using e

/-- Arbitrarily accurate trials on a dense subfamily are enough. The final
claim concerns actual slices, never the physical exact availability of
conditional states on the boundary of K. -/
theorem law_from_approximation {ρ σ : ℝ → Mat d} {T : ℝ → Mat d → Mat d}
    (hk : IsCompact (closure K)) (hv : Convex ℝ K)
    (states : ∀ X ∈ closure K, State X)
    (sub : D ⊆ K) (dense : K ⊆ closure D)
    (low : ApproxTrials K D) (flow : EvolvesOn T L K)
    (hh : ∀ t, (ρ t).IsHermitian) (hs : ∀ t, (σ t).IsHermitian)
    (mem : ∀ s, ρ s ∈ K) (hρ : Follows L ρ)
    (avg : ∀ t, MomentMatch (ρ t) (σ t)) (u v : ℝ) :
    (∀ a : ℝ, (univ.filter (fun i => (hh u).eigenvalues i = a)).card =
      (univ.filter (fun i => (hh v).eigenvalues i = a)).card) ∧
    symmetricInfo (hs u) + orderedInfo (hh u) (hs u) =
      symmetricInfo (hs v) + orderedInfo (hh v) (hs v) :=
  law_from_minimum hk hv.closure states (sub.trans subset_closure)
    (closure_minimal dense isClosed_closure) (closure_trials hk low) (closure_complete flow)
    hh hs (fun s => subset_closure (mem s)) hρ avg u v

end

end SymmetryOrderLaw
