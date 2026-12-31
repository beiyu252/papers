import Unified.ConvexTubes
import Unified.LogPeriods

/-!
Single-valued continuation on a convex parameter domain. The union
is defined by agreeing germs, rather than assuming a global labelling
of the polynomial roots.
-/
noncomputable section
namespace Unified.Monodromy

open Filter Topology Set BranchModel LogPeriods

variable {p : Curve} {Z L M : ℂ → ℂ} {U V : Set ℂ} {a b : ℂ}

theorem lift_convex (ho : IsOpen U) (hc : Convex ℝ U) (ha : a ∈ U)
    (an : AnalyticOnNhd ℂ Z U) (hr : ∀ s ∈ U, Regular p (Z s))
    (hb : atPoint p (Z a) (Complex.exp b) = 0) :
    ∃ L, LogSection p Z U L ∧ L a = b := by
  choose! V g op cv sub init mem sec eq using radial ho hc ha an hr hb
  let L (x) := g x x
  have compat (x) (hx : x ∈ U) : EqOn L (g x) (V x) := by
    intro y hy
    have yu := sub x hx hy
    have e := ((sec y yu).shrink (inter_subset_left (t := V x))).common
      ((sec x hx).shrink inter_subset_right) ((op y yu).inter (op x hx))
      ((cv y yu).inter (cv x hx)).isPreconnected ⟨init y yu,init x hx⟩
      (hr _ ha) (an a ha).continuousAt ((eq y yu).trans (eq x hx).symm)
    exact e ⟨mem y yu,hy⟩
  refine ⟨L,⟨?_,fun x hx => (sec x hx).root _ (mem x hx)⟩,eq a ha⟩
  intro x hx
  exact ((sec x hx).hol x (mem x hx)).congr
    ((compat x hx).eventuallyEq_of_mem ((op x hx).mem_nhds (mem x hx))).symm

theorem LogSection.shift (l : LogSection p Z U L) (n : ℤ) :
    LogSection p Z U (fun s => L s + n * period) := by
  refine ⟨fun s hs => (l.hol s hs).fun_add analyticAt_const,?_⟩
  intro s hs
  rw [exp_shift]
  exact l.root _ hs

theorem LogSection.exp_common (l : LogSection p Z U L) (m : LogSection p Z U M)
    (ho : IsOpen U) (hc : IsPreconnected U) (ha : a ∈ U)
    (hr : Regular p (Z a)) (cz : ContinuousAt Z a)
    (eq : Complex.exp (L a) = Complex.exp (M a)) :
    ∀ s ∈ U, Complex.exp (L s) = Complex.exp (M s) := by
  obtain ⟨n,hn⟩ := Complex.exp_eq_exp_iff_exists_int.mp eq
  have e := l.common (m.shift n) ho hc ha hr cz hn
  intro s hs
  rw [e hs,exp_shift]

end Unified.Monodromy
