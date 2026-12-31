import Unified.SpectralCoordinates

/-!
Analytic representatives at a recurrent collision pattern. Equality with
a chosen labelling is needed only on an accumulating set. Each subsequent
identity is extended as an identity of analytic functions.
-/
noncomputable section
namespace Unified.SpectralChart

open Finset Polynomial Filter Topology
open scoped ContDiff

variable {I : Type} [Fintype I] {p : ℝ → I → ℝ}

def MomentAnalytic (p : ℝ → I → ℝ) : Prop :=
  ∀ a : ℝ, ∀ n : ℕ, AnalyticAt ℝ (fun t => ∑ i, p t i ^ n) a

theorem statistic (hp : MomentAnalytic p) (P : ℝ[X]) (a : ℝ) :
    AnalyticAt ℝ (fun t => ∑ j, P.eval (p t j)) a := by
  induction P using Polynomial.induction_on' with
  | add P Q h k =>
    simp only [eval_add,sum_add_distrib]
    exact h.fun_add k
  | monomial n c =>
    simp only [eval_monomial, ← mul_sum]
    exact analyticAt_const.fun_mul (hp a n)

theorem chart_inverse (x : I → ℝ) (P : I → ℝ[X]) :
    ∃ ψ : (I → ℝ) → I → ℝ, AnalyticAt ℝ ψ (chart x P x) ∧
      ∀ᶠ y in 𝓝 x, ψ (chart x P y) = y := by
  have ho : (1 : WithTop ℕ∞) ≤ ω := le_top
  have hr := regular x P
  have hd := identity_jacobian x P
  exact ⟨hr.localInverse hd ho,(hr.to_localInverse hd ho).analyticAt,
    (hr.hasStrictFDerivAt' hd ho).eventually_left_inverse⟩

theorem select {s : Set ℝ} (hs : ¬ s.Countable) (hp : MomentAnalytic p) :
    ∃ a ∈ s, ∃ f : I → ℝ → ℝ,
      (∀ i, AnalyticAt ℝ (f i) a) ∧ (∀ i, f i a = p a i) ∧
      ∃ᶠ t in 𝓝[≠] a, t ∈ s ∧ Recurring.pattern (p t) = Recurring.pattern (p a) ∧
        ∀ i, f i t = p t i := by
  obtain ⟨a,ha,near⟩ := Recurring.recurring hs p
  obtain ⟨P,hP⟩ := polynomials (p a)
  obtain ⟨ψ,an,left⟩ := chart_inverse (p a) P
  let m (t : ℝ) (i : I) := ∑ j, (P i).eval (p t j)
  have am : AnalyticAt ℝ m a := AnalyticAt.pi (fun i => statistic hp (P i) a)
  have cm (t : ℝ) (ht : Recurring.pattern (p t) = Recurring.pattern (p a)) :
      m t = chart (p a) P (p t) := by
    ext i
    unfold chart correction m
    rw [sum_sub_distrib,hP (p t) ht i]
    ring
  have af := an.comp_of_eq am (cm a rfl)
  let f (i : I) (t : ℝ) := ψ (m t) i
  refine ⟨a,ha,f,?_,?_,?_⟩
  · intro i
    exact ((ContinuousLinearMap.proj i : (I → ℝ) →L[ℝ] ℝ).analyticAt _).comp af
  · intro i
    exact congrFun ((congrArg ψ (cm a rfl)).trans left.self_of_nhds) i
  · apply (near (fun y => ψ (chart (p a) P y) = y) left).mono
    rintro t ⟨ht,hk,eq⟩
    exact ⟨ht,hk,fun i => congrFun ((congrArg ψ (cm t hk)).trans eq) i⟩

end Unified.SpectralChart
