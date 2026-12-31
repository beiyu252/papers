import Unified.ClosedProducts
import Unified.RealSheet
import Unified.Waves

/-!
Specialize to the original circle coordinate z = exp(i t). Its germ
is transcendental over the constants. On a sufficiently small deleted
arc it avoids every exceptional point of the finite family.
-/
noncomputable section
namespace Unified.Monodromy

open Filter Topology Finset Germs BranchModel LogPeriods Phases ProductParameter

theorem angle_separate (a : ℝ) (z : ℂ) : ∀ᶠ t in 𝓝[≠] a, angle t ≠ z := by
  rcases (angle_analytic a).eventually_eq_or_eventually_ne
    (analyticAt_const (v := z)) with e|e
  · have d : HasDerivAt angle (angle a * Complex.I) a := by
      simpa using angle_deriv (hasDerivAt_id' a)
    exact (mul_ne_zero (Complex.exp_ne_zero _) Complex.I_ne_zero
      (d.unique ((hasDerivAt_const a z).congr_of_eventuallyEq e))).elim
  exact e

theorem angle_avoid (a : ℝ) {p : ℂ → Prop} (hp : ∀ᶠ z in cofinite, p z) :
    ∀ᶠ t in 𝓝[>] a, p (angle t) := by
  have h : ∀ᶠ t in 𝓝[≠] a, ∀ z ∈ {z | ¬p z}, angle t ≠ z :=
    (eventually_all_finite (eventually_cofinite.mp hp)).mpr fun _ _ => angle_separate _ _
  exact (h.filter_mono (nhdsGT_le_nhdsNE a)).mono fun t e => by_contra fun n => e (angle t) n rfl

theorem angle_trans (a : ℝ) : Transcendental ℂ (analytic (angle_analytic a)) := by
  rintro ⟨p,hn,hp⟩
  have eq := (rep_iff (BranchModel.evaluate p (analytic_rep (angle_analytic a))) (zero_rep _)).mp hp
  obtain ⟨_,h,e⟩ := ((angle_avoid a (outside_zeros hn)).and eq).exists
  exact h e

end Unified.Monodromy
