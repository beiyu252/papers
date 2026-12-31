import Unified.HeightTransport

/-!
The closed-loop obstruction. Lift arbitrary connected paths in the log
plane. A vertical line above a regular circle would force infinitely many
distinct heights over a single point, contrary to the finite root tuples.
-/
noncomputable section
namespace Unified.LogPeriods

open Filter Topology BranchModel

variable {I : Type} [Fintype I] {P : I → Curve} {k : I → ℤ}
  {c z v : ℂ}

theorem path {T : Type} [TopologicalSpace T] [PreconnectedSpace T] {s : T → ℂ}
    (hc : Continuous s) (hr : ∀ t i, Regular (P i) (Complex.exp (s t)))
    {a : T} (ha : Lift P k c (Complex.exp (s a)) (s a)) :
    ∀ t, Lift P k c (Complex.exp (s t)) (s t) := by
  let f (t : T) := Lift P k c (Complex.exp (s t)) (s t)
  have hl : IsLocallyConstant f := by
    apply (IsLocallyConstant.iff_eventually_eq _).mpr
    intro t
    filter_upwards [hc.continuousAt.eventually (local_transport (hr t) k c)] with u hu
    exact propext (hu (hr u))
  exact fun t => (hl.apply_eq_of_preconnectedSpace a t).mp ha

def RegularCircle (P : I → Curve) (r : ℝ) : Prop :=
  ∀ w : ℂ, ‖w‖ = r → ∀ i, Regular (P i) w

theorem circles (hp : ∀ i, ClearBranches.Certificate (P i)) :
    ∀ᶠ r in cofinite, RegularCircle P r := by
  have h : ∀ᶠ z : ℂ in cofinite, ∀ i, Regular (P i) z :=
    eventually_all.mpr fun i => regular_cofinite (hp i)
  apply eventually_cofinite.mpr
  apply ((eventually_cofinite.mp h).image (fun w => ‖w‖)).subset
  intro r hr
  change ¬ RegularCircle P r at hr
  unfold RegularCircle at hr
  push Not at hr
  obtain ⟨w,hw,i,hi⟩ := hr
  exact ⟨w,fun e => hi (e i),hw⟩

theorem loop (reg : RegularCircle P ‖z‖) (l : Lift P k c z v) : False := by
  have ev : Complex.exp v = z := by
    obtain ⟨L,hl,hL⟩ := l
    rw [← hL]
    exact hl.product.self_of_nhds
  let s (t : ℝ) := v + t * period
  have cs : Continuous s := continuous_const.add (Complex.continuous_ofReal.mul continuous_const)
  have hs (t : ℝ) : ‖Complex.exp (s t)‖ = ‖z‖ := by
    unfold s
    rw [← ev,Complex.norm_exp,Complex.norm_exp,Complex.add_re,Complex.re_ofReal_mul]
    simp [period]
  have ho : Lift P k c (Complex.exp (s 0)) (s 0) := by simpa [s,ev] using l
  have ht := path cs (fun t => reg _ (hs t)) ho
  let g (n : ℤ) := v + n * period
  have inj : Function.Injective g := by
    intro m n e
    exact Int.cast_injective (α := ℂ) (mul_right_cancel₀ period_ne (add_left_cancel e))
  apply (Set.infinite_range_of_injective inj)
  apply (finite_heights (reg z rfl) k c).subset
  rintro _ ⟨n,rfl⟩
  have e := ht n
  rw [show s n = g n by simp [s,g],show Complex.exp (g n) = z from (exp_shift _ _).trans ev] at e
  exact e

end Unified.LogPeriods
