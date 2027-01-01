import Unified.SamplingDirections

/-!
Local inversion with the sampling times held as parameters. The kernel test uses real directional derivatives of the simultaneous observation equations.
-/
noncomputable section
namespace Unified.SharpSamples

open Set Filter Topology Matrix SymmetryOrderLaw Contact Module Incidence
open SymmetryOrder.Kraus (mixed)
open scoped Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I] [Nonempty I]

section
open scoped ContDiff

variable {T X Y : Type} [NormedAddCommGroup T] [NormedSpace ℝ T]
  [NormedAddCommGroup X] [NormedSpace ℝ X] [NormedAddCommGroup Y] [NormedSpace ℝ Y]

theorem line_test {f : T × X → Y} {t : T} {x : X} (h : AnalyticAt ℝ f (t,x))
    (d : ∀ v : X, HasDerivAt (fun r : ℝ => f (t,x + r • v)) 0 0 → v = 0) :
    Function.Injective (fderiv ℝ (fun p => (p.1,f p)) (t,x)) := by
  let g (p : T × X) := (p.1,f p)
  have a : AnalyticAt ℝ g (t,x) := analyticAt_fst.prod h
  apply (injective_iff_map_eq_zero _).mpr
  rintro ⟨u,v⟩ e
  let r (s : ℝ) : T × X := (t,x) + s • (u,v)
  have h0 : r 0 = (t,x) := by simp [r]
  have b : HasDerivAt r (u,v) 0 := by
    simpa [r] using (((hasDerivAt_id' (0:ℝ)).smul_const (u,v)).const_add (t,x))
  have a0 : AnalyticAt ℝ g (r 0) := by rwa [h0]
  have c := a0.differentiableAt.hasFDerivAt.comp_hasDerivAt _ b
  change fderiv ℝ g (t,x) (u,v) = 0 at e
  rw [h0,e] at c
  have fst : HasDerivAt (fun w : ℝ => t + w • u) 0 0 := c.fst
  have l : u = 0 := by
    simpa using ((((hasDerivAt_id' (0:ℝ)).smul_const u).const_add t).unique fst)
  subst u
  refine Prod.ext rfl (d v ?_)
  simpa [g,r,Function.comp_def] using c.snd

theorem vary [FiniteDimensional ℝ T] [FiniteDimensional ℝ X] [FiniteDimensional ℝ Y]
    (eq : finrank ℝ X = finrank ℝ Y)
    {f : T × X → Y} {t : T} {x : X} (h : AnalyticAt ℝ f (t,x))
    (z : f (t,x) = 0)
    (d : ∀ v : X, HasDerivAt (fun r : ℝ => f (t,x + r • v)) 0 0 → v = 0)
    {good : T × X → Prop} (ok : ∀ᶠ p in 𝓝 (t,x), good p) :
    ∀ᶠ w in 𝓝 t, ∃ y, good (w,y) ∧ f (w,y) = 0 := by
  letI := FiniteDimensional.complete ℝ T
  letI := FiniteDimensional.complete ℝ X
  let g (p : T × X) := (p.1,f p)
  let A := fderiv ℝ g (t,x)
  have an : AnalyticAt ℝ g (t,x) := analyticAt_fst.prod h
  have hk : LinearMap.ker A = ⊥ := LinearMap.ker_eq_bot.mpr (line_test h d)
  have dim : finrank ℝ (T × X) = finrank ℝ (T × Y) := by rw [finrank_prod,finrank_prod,eq]
  have hr : LinearMap.range A = ⊤ := LinearMap.range_eq_top.mpr
    ((LinearMap.injective_iff_surjective_of_finrank_eq_finrank dim).mp (line_test h d))
  let B := ContinuousLinearEquiv.ofBijective A hk hr
  have dv : HasFDerivAt g (B : T × X →L[ℝ] T × Y) (t,x) :=
    an.differentiableAt.hasFDerivAt
  have k : (1 : WithTop ℕ∞) ≤ ω := le_top
  have e := (an.contDiffAt.hasStrictFDerivAt' dv k).map_nhds_eq_of_equiv
  have m : g '' {p | good p} ∈ 𝓝 (g (t,x)) := by
    rw [← e]
    exact image_mem_map ok
  have t0 : Tendsto (fun w : T => (w,(0:Y))) (𝓝 t) (𝓝 (g (t,x))) := by
    simp only [g,z]
    exact tendsto_id.prodMk_nhds tendsto_const_nhds
  filter_upwards [t0.eventually m] with w hw
  obtain ⟨⟨s,y⟩,hg,hs⟩ := hw
  have hs' : s = w := congrArg Prod.fst hs
  subst s
  exact ⟨y,hg,congrArg Prod.snd hs⟩

end

section
variable {n : ℕ} (W : System I n)

abbrev Parameters (n : ℕ) := (Events n → ℝ) × (Coord n × ℝ)

def observation (p : Parameters n) (j : Events n) := follow W.D W.C p.2.1 (p.1 j)

def constraints (p : Parameters n) (j : Events n) :=
  W.H (observation W p j) - p.2.2

def centre : Parameters n := (timesOf n,origin n,W.c)

theorem observe_analytic (p : Parameters n) (j : Events n) :
    AnalyticAt ℝ (fun q => observation W q j) p := by
  have a : AnalyticAt ℝ (fun y => y) p := analyticAt_id
  exact follow_analytic (at_index (first a) j) (first (second a))

theorem residual_analytic : AnalyticAt ℝ (constraints W) (centre W) := by
  have a : AnalyticAt ℝ (fun y => y) (centre W) := analyticAt_id
  apply AnalyticAt.pi
  intro j
  have q : AnalyticAt ℝ W.H (observation W (centre W) j) :=
    (base_hits W j).1.self_of_nhds.1
  exact (q.comp_of_eq (observe_analytic W (centre W) j) rfl).fun_sub (second (second a))

theorem zero_error : constraints W (centre W) = 0 :=
  funext fun j => sub_eq_zero.mpr (base_hits W j).2

theorem direction (z : Coord n) (u : ℝ) (j : Events n) :
    HasDerivAt (fun s : ℝ =>
      constraints W (timesOf n,(origin n,W.c) + s • (z,u)) j) (row W j z-u) 0 := by
  let t := timesOf n j
  let A (s : ℝ) := follow W.D W.C (origin n + s • z) t
  have a : HasDerivAt A (W.D (march t z)) 0 := by
    let B := W.D.comp (marchMap t n)
    have d : HasDerivAt (fun s : ℝ => origin n + s • z) z 0 := by
      simpa using (((hasDerivAt_id' (0:ℝ)).smul_const z).const_add (origin n))
    exact (B.toContinuousLinearMap.hasFDerivAt.comp_hasDerivAt _ d).const_add W.C
  have eq : A 0 = samplePoint W j := by simp [A,t,samplePoint]
  have b : Fits W.H (A 0) := by rw [eq]; exact (base_hits W j).1.self_of_nhds
  have e := b.1.differentiableAt.hasFDerivAt.comp_hasDerivAt _ a
  rw [eq] at e
  have g : HasDerivAt (fun s : ℝ => W.c + s*u) u 0 := by
    simpa using (((hasDerivAt_id' (0:ℝ)).mul_const u).const_add W.c)
  exact e.sub g

theorem nonsingular (v : Coord n × ℝ)
    (h : HasDerivAt (fun r : ℝ => constraints W (timesOf n,(origin n,W.c) + r • v)) 0 0) :
    v = 0 := by
  obtain ⟨z,u⟩ := v
  have e (j : Events n) : row W j z = u := by
    have q := hasDerivAt_pi.mp h j
    exact sub_eq_zero.mp ((direction W z u j).unique q)
  exact Prod.ext (rows_separate W e).1 (rows_separate W e).2

end

end Unified.SharpSamples
