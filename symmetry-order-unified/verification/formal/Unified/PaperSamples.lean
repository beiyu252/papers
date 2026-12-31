import Unified.PaperOrbit
import Unified.OrbitLevelSets

/-!
The sampling refinement and the distinction between an accumulating
set of entropy times and a merely infinite one.
-/
noncomputable section
namespace Unified.Paper

open Filter Topology Finset SymmetryOrderLaw
open scoped Matrix.Norms.Operator

variable {I : Type} [Fintype I]

theorem T34 {p : ℝ → I → ℝ} (m : SpectralChart.MomentAnalytic p) (a : ℝ) :
    ∃ f : I → ℝ → ℝ, (∀ i, AnalyticAt ℝ (f i) a) ∧
      ∀ᶠ t in 𝓝 a, ∀ y : ℝ, (univ.filter (fun i => f i t = y)).card =
        (univ.filter (fun i => p t i = y)).card := Splitting.local_spectrum m a

theorem T35 [DecidableEq I] {M : Mat I →ₗ[ℝ] Mat I} {A : ℝ → Mat I}
    (hv : ∀ t, State (A t)) (ode : Follows M A) :
    (∀ a c : ℝ, (∃ᶠ t in 𝓝[≠] a, entropyRead _ (hv t) = c) →
      SpectrallyConstant A (fun t => (hv t).1.1)) ∧
    (¬ SpectrallyConstant A (fun t => (hv t).1.1) →
      ∀ c : ℝ, ∀ K : Set ℝ, IsCompact K → {t ∈ K | entropyRead _ (hv t) = c}.Finite) :=
  ⟨fun _ _ => EntropyOrbit.accumulating hv ode,
    fun n c _ => EntropyOrbit.finite_on_compact hv ode n c⟩

open Orbit in
theorem T36 :
    Follows generator osc ∧ ¬ SpectrallyConstant osc (fun t => (osc_state t).1.1) ∧
      ¬ BddAbove {t | entropyRead _ (osc_state t) = entropyRead _ (osc_state 0)} := by
  refine ⟨autonomous,?_,?_⟩
  · intro h
    have eq := (EntropyOrbit.equivalence osc_state autonomous).1.mpr h (Real.pi/2) 0
    exact T18.2.2.2.2.ne eq
  · rintro ⟨b,hb⟩
    have per : 0 < 2*Real.pi := by positivity
    obtain ⟨n,hn⟩ := exists_nat_gt (b / (2*Real.pi))
    have e : ∀ (A B : Q) (_ : State A) (_ : State B), A = B →
        ∀ ha hb, entropyRead A ha = entropyRead B hb := by
      rintro A B _ _ rfl ha hb
      rfl
    exact ((div_lt_iff₀ per).mp hn).not_ge (hb (show (n:ℝ)*(2*Real.pi) ∈
      {t | entropyRead _ (osc_state t) = entropyRead _ (osc_state 0)} from
      e _ _ (osc_state _) (osc_state 0) (periodic.nat_mul_eq n) _ _))

end Unified.Paper
