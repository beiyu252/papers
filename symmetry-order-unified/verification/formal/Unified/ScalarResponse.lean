import Unified.ScalarRecurrence

/-! Parameterization of scalar observables by two lists of the
order of the system, independent of the observation functional. -/
noncomputable section
namespace Unified.Incidence

open Set Filter Topology Metric MeasureTheory Module
open scoped ENNReal ContDiff

variable {P E : Type} [NormedAddCommGroup P] [NormedSpace ℝ P]
  [NormedAddCommGroup E] [NormedSpace ℝ E]

variable {n : ℕ}

abbrev Coeff (n : ℕ) := Fin n → ℝ

def matrixPart (n : ℕ) : Coeff n →ₗ[ℝ] End ℝ (Coeff n) where
  toFun c := companion c - companion 0
  map_add' c d := by
    apply LinearMap.ext
    intro v
    funext i
    simp only [LinearMap.sub_apply,LinearMap.add_apply,Pi.sub_apply,Pi.add_apply,companion,
      LinearMap.coe_mk,AddHom.coe_mk,Pi.zero_apply,zero_mul,Finset.sum_const_zero]
    split <;> simp [add_mul,Finset.sum_add_distrib]
  map_smul' r c := by
    apply LinearMap.ext
    intro v
    funext i
    simp only [LinearMap.sub_apply,LinearMap.smul_apply,Pi.sub_apply,Pi.smul_apply,companion,
      LinearMap.coe_mk,AddHom.coe_mk,Pi.zero_apply,zero_mul,Finset.sum_const_zero,
      RingHom.id_apply,smul_eq_mul]
    split <;> simp [Finset.mul_sum,mul_assoc]

def advance (c : Coeff n) := LinearMap.toContinuousLinearMap (companion c)

theorem advance_analytic (c : Coeff n) : AnalyticAt ℝ advance c := by
  let w : Coeff n →ₗ[ℝ] (Coeff n →L[ℝ] Coeff n) :=
    (LinearMap.toContinuousLinearMap : End ℝ (Coeff n) ≃ₗ[ℝ] _).toLinearMap.comp (matrixPart n)
  have e : (fun d => w d + advance 0) = advance := by
    funext d
    change LinearMap.toContinuousLinearMap (companion d - companion 0) +
      LinearMap.toContinuousLinearMap (companion 0) = _
    rw [map_sub,sub_add_cancel]
    rfl
  conv => arg 2; rw [← e]
  exact (w.toContinuousLinearMap.analyticAt c).fun_add analyticAt_const

def scalar (i : Fin n) (p : Coeff n × Coeff n) (t : ℝ) :=
  NormedSpace.exp ℝ (t • advance p.1) p.2 i

theorem scalar_analytic {z : P} {q : P → Coeff n × Coeff n} {s : P → ℝ}
    (i : Fin n) (hq : AnalyticAt ℝ q z) (hs : AnalyticAt ℝ s z) :
    AnalyticAt ℝ (fun y => scalar i (q y) (s y)) z := by
  have c := (advance_analytic _).comp (first hq)
  have a := (NormedSpace.exp_analytic (𝕂 := ℝ) _).comp (hs.fun_smul c)
  exact at_index (a.contDiffAt.clm_apply (second hq).contDiffAt).analyticAt i

theorem scalar_solution {y : ℝ → Coeff n} {c : Coeff n}
    (h : ∀ t, HasDerivAt y (companion c (y t)) t) :
    y = fun t => NormedSpace.exp ℝ (t • advance c) (y 0) := by
  apply ODE_solution_unique_univ (v := fun _ => (advance c : Coeff n → Coeff n))
    (s := fun _ => univ) (t₀ := 0) (fun _ => (advance c).lipschitz.lipschitzOnWith)
  · exact fun t => ⟨h t,mem_univ _⟩
  · intro t
    have d := (hasDerivAt_exp_smul_const' (advance c) t).clm_apply (hasDerivAt_const t (y 0))
    rw [map_zero,add_zero] at d
    exact ⟨d,mem_univ _⟩
  · simp

theorem scalar_representation [FiniteDimensional ℝ E] {L : End ℝ E} {A : ℝ → E}
    (d : finrank ℝ E = n) (hn : 0 < n) (h : ∀ t, HasDerivAt A (L (A t)) t)
    (u : E →ₗ[ℝ] ℝ) :
    ∃ p : Coeff n × Coeff n, ∀ t, u (A t) = scalar ⟨0,hn⟩ p t := by
  obtain ⟨c,rel⟩ := recurrence d L
  let V := scalarList n L u
  have q : ∀ t, HasDerivAt (V ∘ A) (companion c (V (A t))) t := by
    intro t
    rw [show companion c (V (A t)) = V (L (A t)) from (intertwine rel u _).symm]
    exact V.toContinuousLinearMap.hasFDerivAt.comp_hasDerivAt t (h t)
  refine ⟨(c,V (A 0)),fun t => ?_⟩
  have e := congrFun (congrFun (scalar_solution q) t) ⟨0,hn⟩
  change u ((L ^ 0) (A t)) = _ at e
  rw [pow_zero] at e
  exact e

end Unified.Incidence
