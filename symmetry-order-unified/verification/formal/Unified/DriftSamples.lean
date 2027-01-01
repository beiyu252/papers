import Unified.PartialOrbit

/-!
For the block-trace criterion it suffices to know validity once.
The accumulating tests require only Hermiticity at the test times.
-/
noncomputable section
namespace Unified.Contact

open Set Filter Topology Matrix SymmetryOrderLaw
open scoped Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I] {A : ℝ → Mat I}
  {L : Mat I →ₗ[ℝ] Mat I} {a b : ℝ}

def Stationary (L : Mat I →ₗ[ℝ] Mat I) (X : Mat I) : Prop :=
  ∃ h : X.IsHermitian, ∀ r ∈ levels h, (block h r * L X).trace = 0

theorem rigid_of_spectrum (hh : ∀ t, (A t).IsHermitian)
    (sp : SpectrallyConstant A hh) (hb : State (A b)) : Rigid A := by
  have state (t : ℝ) : State (A t) := by
    have eq := powers_of_multiplicity _ _ (sp t b)
    refine ⟨(hh t).posSemidef_iff_eigenvalues_nonneg.mpr ?_,?_⟩
    · intro i
      obtain ⟨j,hj⟩ := Splitting.locate eq i
      change 0 ≤ (hh t).eigenvalues i
      rw [hj]
      exact hb.1.eigenvalues_nonneg j
    · have e := eq 1
      rw [← trace_moment (hh t),← trace_moment (hh b),pow_one,pow_one] at e
      exact e.trans hb.2
  exact ⟨state,sp⟩

theorem stationary_at (ode : Follows L A) (sp : Rigid A) (t : ℝ) :
    Stationary L (A t) := by
  obtain ⟨hv,s⟩ := sp
  let h := fun v => (hv v).1.1
  have d : Differentiable ℝ A := fun v => (ode v).differentiableAt
  have st := (Paper.full_trace_iff h d).mp ((drift_iff_spectrum h d).mpr s)
  exact ⟨h t,fun r hr => by rw [← (ode t).deriv]; exact st t r hr⟩

theorem constant_moments (ode : Follows L A)
    (he : ∃ᶠ t in 𝓝[≠] a, Stationary L (A t)) (n : ℕ) (u v : ℝ) :
    ((A u)^n).trace.re = ((A v)^n).trace.re := by
  let g := fun t => ((A t)^n).trace.re
  have hg : AnalyticOnNhd ℝ g univ :=
    fun t _ => ((realTrace I).analyticAt _).comp ((Observations.orbit_analytic ode t).fun_pow n)
  have eq : ∃ᶠ t in 𝓝[≠] a, deriv g t = 0 := by
    apply he.mono
    rintro t ⟨ht,st⟩
    have z : ∀ r ∈ levels ht, reading (block ht r) (L (A t)) = 0 := by
      intro r hr
      simp only [reading,st r hr,Complex.zero_re]
    exact (stationary_trace_power (ode t) n (vanishing_power_pairing ht _ z _)).deriv
  have hz := hg.deriv.eqOn_of_preconnected_of_frequently_eq
    (analyticOnNhd_const (v := 0)) isPreconnected_univ (mem_univ a) eq
  exact is_const_of_deriv_eq_zero (f := g)
    (fun t => (hg t (mem_univ t)).differentiableAt) (fun t => hz (mem_univ t)) u v

theorem drift_limit (ode : Follows L A) (hb : State (A b))
    (he : ∃ᶠ t in 𝓝[≠] a, Stationary L (A t)) : Rigid A := by
  have hh := hermitian_global (Observations.orbit_analytic ode) (he.mono fun _ h => h.choose)
  refine rigid_of_spectrum hh ?_ hb
  intro u v
  apply same_multiplicity
  intro n
  rw [← trace_moment (hh u),← trace_moment (hh v)]
  exact constant_moments ode he n u v

theorem stationary_iff (ode : Follows L A) :
    Rigid A ↔ (∃ b, State (A b)) ∧ Accumulates {t | Stationary L (A t)} := by
  constructor
  · intro h
    exact ⟨⟨0,h.choose 0⟩,0,(Eventually.of_forall (stationary_at ode h)).frequently⟩
  · rintro ⟨⟨b,hb⟩,a,h⟩
    exact drift_limit ode hb (a := a) h

end Unified.Contact
