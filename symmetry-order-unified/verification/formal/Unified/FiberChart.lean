import Unified.RegularGraph

/-! A local analytic chart preserving the parameter. Isolated zeros
in the remaining variables are still isolated in the chart. -/
noncomputable section
namespace Unified.Incidence

open Set Filter Topology Metric MeasureTheory Module
open scoped ENNReal ContDiff

variable {P E : Type} [NormedAddCommGroup P] [NormedSpace ℝ P]
  [NormedAddCommGroup E] [NormedSpace ℝ E]

variable {s : Set (P × E)} {f g : P × E → ℝ} {u : E}

structure Isolated (f : P × E → ℝ) (s : Set (P × E)) : Prop where
  analytic : ∀ x ∈ s, AnalyticAt ℝ f x
  zero : ∀ x ∈ s, f x = 0
  single : ∀ x ∈ s, ∀ᶠ y in 𝓝 x, y.1 = x.1 → f y = 0 → y = x

theorem Isolated.mono {r : Set (P × E)} (h : Isolated f s) (i : r ⊆ s) : Isolated f r :=
  ⟨fun x hx => h.analytic x (i hx),fun x hx => h.zero x (i hx),
    fun x hx => h.single x (i hx)⟩

theorem Isolated.line (h : Isolated f s) {x : P × E} (hx : x ∈ s) (hu : u ≠ 0) :
    ∀ᶠ t : ℝ in 𝓝 0, f (x + t • ((0,u) : P × E)) = 0 → t = 0 := by
  have ct : Tendsto (fun t : ℝ => x + t • ((0,u) : P × E)) (𝓝 0) (𝓝 x) := by
    have c : Continuous (fun t : ℝ => x + t • ((0,u) : P × E)) := by fun_prop
    simpa using c.tendsto 0
  filter_upwards [ct.eventually (h.single x hx)] with t ht e
  have r := congrArg Prod.snd (ht (by simp) e)
  change x.2 + t • u = x.2 at r
  exact (smul_eq_zero.mp (add_eq_left.mp r)).resolve_right hu

def incl (P : Type) [NormedAddCommGroup P] [NormedSpace ℝ P] (K : Submodule ℝ E) :
    P × K →L[ℝ] P × E := (ContinuousLinearMap.id ℝ P).prodMap K.subtypeL

theorem pullback {K : Submodule ℝ E} {T : Set (P × K)} {F : P × E → P × E}
    (fst : ∀ z, (F z).1 = z.1) {χ : P × K → P × E}
    (h : Isolated f s) (mem : MapsTo χ T s)
    (an : ∀ z ∈ T, AnalyticAt ℝ χ z)
    (inv : ∀ z ∈ T, ∀ᶠ w in 𝓝 z, F (χ w) = incl P K w) :
    Isolated (f ∘ χ) T := by
  refine ⟨fun z hz => (h.analytic _ (mem hz)).comp (an z hz),
    fun z hz => h.zero _ (mem hz),?_⟩
  intro z hz
  have iz := (inv z hz).self_of_nhds
  have ez : (χ z).1 = z.1 := (fst _).symm.trans (congrArg Prod.fst iz)
  filter_upwards [inv z hz,(an z hz).continuousAt.eventually (h.single _ (mem hz))]
    with w iw sing first zero
  have ew : (χ w).1 = w.1 := (fst _).symm.trans (congrArg Prod.fst iw)
  have eq := sing (ew.trans (first.trans ez.symm)) zero
  have e := iw.symm.trans ((congrArg F eq).trans iz)
  exact Prod.ext first (Subtype.ext (congrArg Prod.snd e))

end Unified.Incidence
