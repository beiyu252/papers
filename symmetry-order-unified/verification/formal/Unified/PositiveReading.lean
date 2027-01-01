import Unified.ExactContact

/-! Analyticity along a positive definite local arc gives a single
linear error estimate in bits. No global legality of that arc is used. -/
noncomputable section
namespace Unified.Tolerance

open Set Filter Topology Matrix SymmetryOrderLaw Contact
open scoped Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I]
  {L : Mat I →ₗ[ℝ] Mat I} {A : ℝ → Mat I}
  {a c : ℝ} {f g ε : ℝ → ℝ} {J S : Set ℝ}


open Splitting
open scoped ComplexOrder

theorem proxy (ha : ∀ t, AnalyticAt ℝ A t) (v : ∀ᶠ t in 𝓝 0, State (A t))
    (pd : (A 0).PosDef) :
    ∃ g : ℝ → ℝ, AnalyticAt ℝ g 0 ∧ ∀ᶠ t in 𝓝 0, Reading (A t) (g t) := by
  have hh := hermitian_global ha (a := 0)
    (((v.filter_mono nhdsWithin_le_nhds).mono fun _ h => h.1.1).frequently)
  obtain ⟨u,hu,p⟩ := analytic_splitting (TimeContinuation.moments hh ha) 0
  have ps (i : I) : 0 < u i 0 := by
    obtain ⟨j,h⟩ := locate p.self_of_nhds i
    rw [h]
    exact pd.eigenvalues_pos j
  have an : AnalyticAt ℝ (fun t => ∑ i, u i t * Real.log (u i t)) 0 :=
    Finset.univ.analyticAt_fun_sum fun i _ =>
      (hu i).fun_mul (Germs.log_analytic (hu i) (ps i).ne')
  refine ⟨fun t => bits (fun i => u i t),?_,?_⟩
  · exact (analyticAt_const.fun_add an).fun_div analyticAt_const
      (Real.log_pos (by norm_num : (1:ℝ) < 2)).ne'
  filter_upwards [v,p] with t vt pt
  have e : ∑ i, u i t * Real.log (u i t) =
      ∑ i, (hh t).eigenvalues i * Real.log ((hh t).eigenvalues i) :=
    all_statistics pt (fun z => z * Real.log z)
  refine ⟨vt,?_⟩
  change deficit (hh t).eigenvalues = _
  rw [← bits_deficit]
  unfold bits
  rw [e]

theorem attenuate {r K : ℝ} (pr : 0 < r) (pk : 0 < K) :
    ∃ δ : ℝ, 0 < δ ∧ δ ≤ 1 ∧ δ < r ∧ K*δ ≤ 1 := by
  let δ := min (r/2) (min 1 K⁻¹)
  refine ⟨δ,by unfold δ; positivity,(min_le_right _ _).trans (min_le_left _ _),
    (min_le_left _ _).trans_lt (half_lt_self pr),?_⟩
  exact (mul_le_mul_of_nonneg_left (show δ ≤ K⁻¹ from
    (min_le_right _ _).trans (min_le_right _ _)) pk.le).trans_eq (mul_inv_cancel₀ pk.ne')

theorem small_reading (ha : ∀ t, AnalyticAt ℝ A t) (v : ∀ᶠ t in 𝓝 0, State (A t))
    (pd : (A 0).PosDef) :
    ∃ c δ : ℝ, 0 < δ ∧ δ ≤ 1 ∧ ∀ y : ℝ, 0 ≤ y → y ≤ 1 → Close (A (δ*y)) c y := by
  obtain ⟨g,hg,e⟩ := proxy ha v pd
  obtain ⟨K,pk,b⟩ := hg.differentiableAt.isBigO_sub.exists_pos
  obtain ⟨r,pr,fit⟩ := Metric.eventually_nhds_iff.mp (e.and b.bound)
  obtain ⟨δ,pδ,one,lt,m⟩ := attenuate pr pk
  refine ⟨g 0,δ,pδ,one,fun y py oy => ?_⟩
  have nn := mul_nonneg pδ.le py
  have d : dist (δ*y) 0 < r := by
    rw [Real.dist_eq,sub_zero,abs_of_nonneg nn]
    exact (mul_le_of_le_one_right pδ.le oy).trans_lt lt
  obtain ⟨⟨ok,w⟩,bd⟩ := fit d
  refine ⟨ok,?_⟩
  simp only [Real.norm_eq_abs,sub_zero,abs_of_nonneg nn] at bd
  rw [w]
  exact bd.trans (by rw [← mul_assoc];exact mul_le_of_le_one_left py m)

end Unified.Tolerance
