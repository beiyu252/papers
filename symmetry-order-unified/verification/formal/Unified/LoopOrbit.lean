import Unified.EntropyCircles
import Unified.LoopFisher
import Unified.MonodromyRigidity

/-!
Two closed-loop proofs with the same public hypotheses. The first
uses the original coordinate and meromorphic extension on power covers.
The second reparametrizes by a candidate nonconstant product.
-/
noncomputable section
namespace Unified.Phases

open SymmetryOrderLaw
open scoped Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I] {M : Mat I →ₗ[ℝ] Mat I} {A : ℝ → Mat I}

theorem monodromy_rigidity (hv : ∀ t, State (A t)) (ode : Follows M A)
    (he : ∀ u v, entropyRead _ (hv u) = entropyRead _ (hv v)) :
    SpectrallyConstant A (fun t => (hv t).1.1) :=
  from_criterion (fun _ _ hf hp alg _ e => Monodromy.rigidity hf hp alg e) hv ode he

theorem loop_rigidity (hv : ∀ t, State (A t)) (ode : Follows M A)
    (he : ∀ u v, entropyRead _ (hv u) = entropyRead _ (hv v)) :
    SpectrallyConstant A (fun t => (hv t).1.1) :=
  from_criterion (fun _ _ hf hp alg _ e => ProductParameter.rigidity hf hp alg e) hv ode he

end Unified.Phases
