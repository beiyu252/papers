import Mathlib.Tactic.LinearCombination
import Unified.PowerDescent
import Mathlib.Analysis.Meromorphic.Order

/-!
A single-valued logarithm after a power substitution forces the
meromorphic order to vanish. This compares a full turn of that
logarithm with the factorization v^n times a holomorphic unit.
-/
noncomputable section
namespace Unified.Monodromy

open Filter Topology Set Metric LogPeriods

theorem small_exp {p : ℂ → Prop} (hp : ∀ᶠ z in 𝓝[≠] (0:ℂ), p z) :
    ∃ r : ℝ, ∀ s ∈ half r, p (Complex.exp s) := by
  obtain ⟨ε,hε,h⟩ := Metric.mem_nhdsWithin_iff.mp hp
  refine ⟨Real.log ε,fun s hs => h ⟨?_,Complex.exp_ne_zero s⟩⟩
  rw [mem_ball,dist_zero_right,Complex.norm_exp,← Real.exp_log hε,Real.exp_lt_exp]
  exact hs

theorem exp_constant {U : Set ℂ} {d : ℂ → ℂ} (hc : IsPreconnected U)
    (cd : ∀ s ∈ U, ContinuousAt d s) (hd : ∀ s ∈ U, Complex.exp (d s) = 1)
    {s t : ℂ} (hs : s ∈ U) (ht : t ∈ U) : d s = d t := by
  refine hc.induction₂ (fun x y => d x = d y) ?_
    (fun _ _ _ _ _ _ h e => h.trans e) (fun _ _ _ _ h => h.symm) hs ht
  intro x hx
  have near : ∀ᶠ y in 𝓝 x, (d y - d x).im ∈ Ioo (-Real.pi) Real.pi := by
    have c' : ContinuousAt (fun y => (d y - d x).im) x :=
      Complex.continuous_im.continuousAt.comp ((cd x hx).sub continuousAt_const)
    exact c'.eventually (isOpen_Ioo.mem_nhds
      (by simp [Real.pi_pos,neg_lt_zero.mpr Real.pi_pos]))
  filter_upwards [near.filter_mono nhdsWithin_le_nhds,self_mem_nhdsWithin] with y hy h
  have e : Complex.exp (d y - d x) = 1 := by rw [Complex.exp_sub,hd _ h,hd _ hx,div_one]
  have l := Complex.log_exp hy.1 hy.2.le
  rw [e,Complex.log_one] at l
  exact (sub_eq_zero.mp l.symm).symm

theorem half_scale {r : ℝ} {q : ℕ} (hq : 0 < q) {s : ℂ} (hs : s ∈ half (r/q)) :
    (q:ℂ) * s ∈ half r := by
  have h := (lt_div_iff₀ (by exact_mod_cast hq : 0 < (q:ℝ))).mp
    (show s.re < r / q from hs)
  simpa [half,Complex.mul_re,mul_comm] using h

theorem unit_log {g : ℂ → ℂ} (hg : AnalyticAt ℂ g 0) (hn : g 0 ≠ 0) :
    ∃ l, AnalyticAt ℂ l 0 ∧ ∀ᶠ z in 𝓝 (0 : ℂ), Complex.exp (l z) = g z := by
  obtain ⟨u,hu,_,he⟩ := local_log hn
  exact ⟨u ∘ g,hu.comp hg,hg.continuousAt.eventually he⟩

theorem order_zero {q : ℕ} {r : ℝ} {H g : ℂ → ℂ} {n : ℤ} (hq : 0 < q)
    (hh : AnalyticOnNhd ℂ H (half r)) (rep : Repeats r q H)
    (hg : AnalyticAt ℂ g 0) (hn : g 0 ≠ 0)
    (eq : ∀ᶠ v in 𝓝[≠] (0:ℂ), descend q (Complex.exp ∘ H) v = v ^ n * g v) : n = 0 := by
  have reps : Repeats r q (Complex.exp ∘ H) := fun s h => congrArg Complex.exp (rep s h)
  obtain ⟨l,hl,el⟩ := unit_log hg hn
  obtain ⟨u,hu⟩ := small_exp (eq.and
    ((hl.eventually_analyticAt.and el).filter_mono nhdsWithin_le_nhds))
  let R := min (r/q) u
  have sc (s) (h : s ∈ half R) : (q:ℂ) * s ∈ half r :=
    half_scale (s := s) hq (show s.re < r/q from
      lt_of_lt_of_le (show s.re < R from h) (min_le_left _ _))
  have sub : half R ⊆ half u := fun s h => lt_of_lt_of_le (show s.re < R from h) (min_le_right _ _)
  let d (s : ℂ) := H (q * s) - ((n:ℂ) * s + l (Complex.exp s))
  have cd (s) (hs : s ∈ half R) : ContinuousAt d s := by
    have c₁ : ContinuousAt (fun z : ℂ => (q:ℂ) * z) s := continuousAt_const.mul continuousAt_id
    have c₂ := ((hu _ (sub hs)).2.1).continuousAt.comp Complex.continuous_exp.continuousAt
    exact ((hh _ (sc _ hs)).continuousAt.comp_of_eq c₁ rfl).sub
      ((continuousAt_const.mul continuousAt_id).add c₂)
  have ed (s) (hs : s ∈ half R) : Complex.exp (d s) = 1 := by
    obtain ⟨e,_,eg⟩ := hu s (sub hs)
    have e' : Complex.exp (H (q * s)) = Complex.exp s ^ n * g (Complex.exp s) :=
      (reps.on_exp _ (sc _ hs)).symm.trans e
    unfold d
    rw [Complex.exp_sub,Complex.exp_add,Complex.exp_int_mul,eg,← e',div_self
      (Complex.exp_ne_zero _)]
  let s : ℂ := ((R-1 : ℝ) : ℂ)
  have hs : s ∈ half R := half_point R
  have ht : s + period ∈ half R := by simpa using (turn_mem s 1).mpr hs
  have e := exp_constant (half_convex R).isPreconnected cd ed hs ht
  unfold d at e
  rw [mul_add (q : ℂ),rep _ (sc s hs),show Complex.exp (s + period) = Complex.exp s from
    Complex.exp_periodic s] at e
  have z : (n : ℂ) * period = 0 := by linear_combination e
  exact Int.cast_eq_zero.mp ((mul_eq_zero.mp z).resolve_right period_ne)

end Unified.Monodromy
