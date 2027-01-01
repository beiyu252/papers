import Unified.SamplingParameters

/-! For a nonrigid orbit the hit times are locally finite. Once a
time is fixed, each auxiliary coordinate has only finitely many
choices, including at a collision. -/
noncomputable section
namespace Unified.Incidence

open Set Filter Topology Metric MeasureTheory Module
open scoped ENNReal ContDiff

variable {P E : Type} [NormedAddCommGroup P] [NormedSpace ℝ P]
  [NormedAddCommGroup E] [NormedSpace ℝ E]

open Matrix SymmetryOrderLaw Contact
open scoped Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I]

variable {J : Type} [Fintype J]

theorem separated {s : Set ℝ} (hs : s.Finite) (x : ℝ) :
    ∀ᶠ y in 𝓝 x, y ∈ s → y = x := by
  have h : x ∉ s \ {x} := by simp
  filter_upwards [hs.diff.isClosed.compl_mem_nhds h] with t ht hm
  by_contra hn
  exact ht ⟨hm,hn⟩

variable [Nonempty I]

theorem time_isolated (p : Model I) (hn : ¬ Rigid (curve p)) (t : ℝ) :
    ∀ᶠ u in 𝓝 t, Reading (curve p u) p.2.2 → u = t := by
  have f := finite_hits (ode p) hn p.2.2 (isCompact_closedBall t 1)
  filter_upwards [separated f t,closedBall_mem_nhds t zero_lt_one] with u hu h r
  exact hu ⟨h,r⟩

def fits (p : Model I) (y : Observation I) :=
  residual (curve p y.1) p.2.2 y.2.1 y.2.2 = 0

theorem isolated_fit {p : Model I} (hn : ¬ Rigid (curve p)) {y : Observation I}
    (hy : fits p y) : ∀ᶠ z in 𝓝 y, fits p z → z = y := by
  have h := sound hy
  let a := h.1.choose.1.1
  have ct : ContinuousAt (fun z : Observation I => z.1) y := continuous_fst.continuousAt
  have active : ∀ᶠ z in 𝓝 y, ∀ i : I, z.2.1 i ∈ range a.eigenvalues → z.2.1 i = y.2.1 i := by
    apply Filter.eventually_all.mpr
    intro i
    have c : Continuous (fun z : Observation I => z.2.1 i) := by fun_prop
    exact c.continuousAt.eventually (separated (finite_range _) _)
  filter_upwards [ct.eventually (time_isolated p hn y.1),active] with z ht ha hz
  obtain ⟨t,x,w⟩ := z
  have eq : t = y.1 := ht (sound hz).1
  subst t
  obtain ⟨_,logs,values⟩ := sound hz
  have ex : x = y.2.1 := by
    funext i
    obtain ⟨j,hj⟩ := values a i
    exact ha i ⟨j,hj.symm⟩
  have ew : w = y.2.2 := by
    funext i
    exact (logs i).trans ((congrArg Real.log (congrFun ex i)).trans (h.2.1 i).symm)
  exact Prod.ext rfl (Prod.ext ex ew)

def incidence (I J : Type) [Fintype I] [DecidableEq I] [Fintype J] : Set (Joint I J) :=
  {z | ¬ Rigid (curve z.1) ∧ equation z = 0}

omit [Nonempty I] in
theorem fits_iff {z : Joint I J} : equation z = 0 ↔ ∀ j, fits z.1 (z.2 j) :=
  combine_zero

theorem isolated_incidence :
    Isolated equation (incidence I J) := by
  refine ⟨fun _ _ => analytic_equation _,fun _ h => h.2,?_⟩
  intro z hz
  have near : ∀ᶠ w in 𝓝 z, ∀ j, fits z.1 (w.2 j) → w.2 j = z.2 j := by
    apply Filter.eventually_all.mpr
    intro j
    have c : Continuous (fun w : Joint I J => w.2 j) := by fun_prop
    exact c.continuousAt.eventually (isolated_fit hz.1 (fits_iff.mp hz.2 j))
  filter_upwards [near] with w hw first eq
  refine Prod.ext first (funext fun j => hw j ?_)
  rw [← first]
  exact fits_iff.mp eq j

end Unified.Incidence
