import Unified.Evaluation

/-! Choose a positive probability vector with nonsingular evaluations.
The last two coordinates are varied as t and c-t. -/
noncomputable section
namespace Unified.Settings
open Finset Matrix Filter Topology

variable {I : Type} [Fintype I] [DecidableEq I]

theorem sum_update (p : I → ℝ) (i : I) (x : ℝ) :
    ∑ j, Function.update p i x j = (∑ j, p j) - p i + x := by
  have h := Finset.sum_update_of_mem (mem_univ i) p (p i)
  rw [Function.update_eq_self] at h
  rw [Finset.sum_update_of_mem (mem_univ i), h]
  ring

theorem analytic_update {M : ℝ → Matrix I I ℝ} {e : I} {u : ℝ → I → ℝ} {x : ℝ}
    (h : ∀ i j, AnalyticAt ℝ (fun t => M t i j) x)
    (y : ∀ j, AnalyticAt ℝ (fun t => u t j) x) :
    AnalyticAt ℝ (fun t => ((M t).updateRow e (u t)).det) x := by
  apply det_analytic
  intro i j
  by_cases b : i = e
  · subst i
    simp only [updateRow_self]
    exact y j
  · simp only [updateRow_ne b]
    exact h i j

omit [Fintype I] in
theorem eval_update (p : I → ℝ) (e : I) (t : ℝ) (v : ℝ → I → ℝ) :
    evaluate v (Function.update p e t) = (evaluate v p).updateRow e (v t) := by
  apply Matrix.ext
  intro i j
  by_cases b : i = e
  · subst i
    simp [evaluate]
  · simp [evaluate,Function.update_of_ne b,updateRow_ne b]

/-- A zero on the physical interval (b,c) extends up to the first
log singularity, after clearing possible reciprocal poles. -/
theorem log_continuation {b c : ℝ} (hb : 0 ≤ b) (bc : b < c)
    {A B : ℝ → ℝ} (a : AnalyticOnNhd ℝ A (Set.Iio c))
    (d : ∀ t ∈ Set.Ico (0:ℝ) c, AnalyticAt ℝ B t)
    (nz : ¬∀ᶠ t in 𝓝 (0:ℝ), A t = 0)
    (eq : ∀ t ∈ Set.Ioo b c, A t * Real.log t + B t = 0) : False := by
  have h : 0 < c := hb.trans_lt bc
  have g : AnalyticOnNhd ℝ (fun t => A t * Real.log t + B t) (Set.Ioo (0:ℝ) c) := by
    intro t ht
    have l : AnalyticAt ℝ Real.log t := by
      apply ContDiffAt.analyticAt
      fun_prop (disch := exact ht.1.ne')
    exact ((a t ht.2).mul l).add (d _ ⟨ht.1.le,ht.2⟩)
  obtain ⟨u,hu,uh⟩ := exists_between bc
  have hz := g.eqOn_of_preconnected_of_eventuallyEq (g:=fun _ => 0)
    (fun _ _ => analyticAt_const) isPreconnected_Ioo
    (show u ∈ Set.Ioo (0:ℝ) c from ⟨hb.trans_lt hu,uh⟩)
    (Filter.eventually_of_mem (isOpen_Ioo.mem_nhds ⟨hu,uh⟩) eq)
  apply log_obstruction (a 0 h) (d 0 ⟨le_rfl,h⟩).neg nz
  have lt : ∀ᶠ t in 𝓝[>] (0:ℝ), t < c := (gt_mem_nhds h).filter_mono nhdsWithin_le_nhds
  have gt : ∀ᶠ t in 𝓝[>] (0:ℝ), 0 < t := self_mem_nhdsWithin
  filter_upwards [gt,lt] with t h₁ h₂
  exact eq_neg_of_add_eq_zero_left (hz ⟨h₁,h₂⟩)

theorem probability_nodes {e j : I} (different : e ≠ j)
    {v w : ℝ → I → ℝ} {b : ℝ} {g : ℝ → ℝ} (hb : 0 ≤ b)
    (span : spans e v)
    (regular : ∀ x : ℝ, 0 < x → ∀ k, AnalyticAt ℝ (fun t => v t k) x)
    (factor : ∀ x : ℝ, AnalyticAt ℝ g x) (pos : ∀ x, 0 < x → g x ≠ 0)
    (boundary : ∀ x, -b ≤ x → ∀ k, AnalyticAt ℝ (fun t => w t k) x)
    (split : ∀ x : ℝ, 0 < x → g x • v x = (g x * Real.log (x+b)) • unit e + w x) :
    ∃ p : I → ℝ, (∀ i, 0 < p i) ∧ (∑ i, p i) = 1 ∧ (evaluate v p).det ≠ 0 := by
  obtain ⟨p,hp,small,ok⟩ := small_nodes span
  let c := 1 - (∑ i, p i) + p j + p e + b
  have bc : b < c := by unfold c; linarith [hp j,hp e]
  let q (t : ℝ) := Function.update p j (c-t)
  let M (t : ℝ) := evaluate v (q t)
  let A (t : ℝ) := g (t-b) * ((M t).updateRow e (unit e)).det
  let B (t : ℝ) := ((M t).updateRow e (w (t-b))).det
  have entries (x : ℝ) (h : x < c) (i k : I) :
      AnalyticAt ℝ (fun t => M t i k) x := by
    by_cases u : i = j
    · subst i
      simp only [M,evaluate,Matrix.of_apply,q,Function.update_self]
      exact (regular (c-x) (sub_pos.mpr h) k).comp
        (f:=fun t : ℝ => c - t) (analyticAt_const.fun_sub analyticAt_id)
    · simp only [M,evaluate,Matrix.of_apply,q,Function.update_of_ne u]
      exact analyticAt_const
  have sub (t : ℝ) : AnalyticAt ℝ (fun x => x-b) t :=
    analyticAt_id.fun_sub analyticAt_const
  have a : AnalyticOnNhd ℝ A (Set.Iio c) := by
    intro x hx
    exact ((factor _).comp (sub x)).mul
      (analytic_update (M:=M) (u:=fun _ => unit e) (entries x hx) fun _ => analyticAt_const)
  have d (t : ℝ) (h : t ∈ Set.Ico (0:ℝ) c) : AnalyticAt ℝ B t :=
    analytic_update (M:=M) (u:=fun x => w (x-b)) (entries t h.2)
      fun k => (boundary _ (by linarith [h.1] : -b ≤ t-b) k).comp (f:=fun x => x-b) (sub t)
  have nz : ¬∀ᶠ t in 𝓝 (0:ℝ), A t = 0 := by
    intro h
    have full := a.eqOn_of_preconnected_of_eventuallyEq
      (g:=fun _ => 0) (fun _ _ => analyticAt_const) isPreconnected_Iio (hb.trans_lt bc) h
    have val : A (c-p j) = 0 := full (show c-p j ∈ Set.Iio c from sub_lt_self c (hp j))
    have hp' : 0 < c - p j - b := by unfold c; linarith [hp e]
    apply ok
    simpa only [M,q,sub_sub_cancel,Function.update_eq_self] using
      (mul_eq_zero.mp val).resolve_left (pos _ hp')
  by_contra! bad
  apply log_continuation hb bc a d nz
  rintro t ⟨bt,ht⟩
  let r := Function.update (q t) e (t-b)
  have pr (i : I) : 0 < r i := by
    by_cases a : i = e
    · simpa [a,r] using sub_pos.mpr bt
    rw [show r i = q t i from Function.update_of_ne a _ _]
    by_cases h : i = j
    · subst i
      simpa [q] using sub_pos.mpr ht
    simpa [q,Function.update_of_ne h] using hp i
  have mass : ∑ i, r i = 1 := by
    unfold r q
    rw [sum_update,sum_update,Function.update_of_ne different]
    unfold c
    ring
  have z := congrArg (fun x => g (t-b) * x) (bad r pr mass)
  change g (t-b) * (evaluate v (Function.update (q t) e (t-b))).det = g (t-b)*0 at z
  rw [eval_update,← det_updateRow_smul,split _ (sub_pos.mpr bt),sub_add_cancel,
    det_updateRow_add,det_updateRow_smul,mul_zero] at z
  unfold A B M
  convert z using 1
  ring

end Unified.Settings
