import HybridWork

/-!
# Finite carrier content does not imply finite gravitational work

The count integral converges for every admitted motion. Any proposed
real total dominating the certified finite-window work fails, even
without imposing a particular global integration algorithm.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false
variable {A : Type*} [CStarAlgebra A]

namespace Moving
open Real Intrinsic Intrinsic.Spherical
open Cylinder (N)


namespace Population
open MeasureTheory
open scoped ENNReal

def primitive (x : ℝ) := (arctan x + Cylinder.slopeN x)/2

theorem derivative (x : ℝ) : HasDerivAt primitive (peak x) x := by
  convert ((hasDerivAt_arctan x).add (Cylinder.gradients x).2).div_const 2 using 1
  have : 0 < 1+x^2 := by positivity
  rw [peak,Cylinder.bend]
  field_simp
  ring

theorem finite : Integrable peak := by
  have a : Continuous peak := continuous_iff_continuousAt.mpr
    (fun x => (mark x).continuousAt)
  apply integrable_inv_one_add_sq.mono' a.aestronglyMeasurable
  refine Eventually.of_forall ?_
  intro x
  rw [norm_eq_abs,abs_of_pos (mark_pos _),peak,← one_div]
  have : 0 < 1+x^2 := by positivity
  exact one_div_le_one_div_of_le this (le_self_pow₀ (by linarith [sq_nonneg x]) (by decide))

theorem top : Tendsto Cylinder.slopeN atTop (𝓝 0) := by
  apply tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds
    tendsto_inv_atTop_zero
  · filter_upwards [eventually_gt_atTop (0:ℝ)] with x h
    unfold Cylinder.slopeN
    positivity
  · filter_upwards [eventually_gt_atTop (0:ℝ)] with x h
    unfold Cylinder.slopeN
    field_simp
    linarith

theorem bot : Tendsto Cylinder.slopeN atBot (𝓝 0) := by
  simpa only [Function.comp_def,Cylinder.slopeN,neg_sq,neg_div,neg_neg,neg_zero]
    using (top.comp tendsto_neg_atBot_atTop).neg

theorem exact_count : ∫ x, peak x = π/2 := by
  have h : Tendsto primitive atTop (𝓝 ((π/2+0)/2)) :=
    ((tendsto_arctan_atTop.mono_right nhdsWithin_le_nhds).add top).div_const 2
  have l : Tendsto primitive atBot (𝓝 ((-(π/2)+0)/2)) :=
    ((tendsto_arctan_atBot.mono_right nhdsWithin_le_nhds).add bot).div_const 2
  rw [integral_of_hasDerivAt_of_tendsto derivative finite l h]
  ring

theorem conserved (R : Path) (t : ℝ) :
    Integrable (R.density t) ∧ (∫ x, R.density t x) = π/2 :=
  ⟨finite.comp_sub_right (R.a t),(integral_sub_right_eq_self peak (R.a t)).trans exact_count⟩

theorem calibrated (L : LineField A) (t : ℝ) :
    Integrable (L.n t) ∧ (∫ x, L.n t x) = π/2 := by
  rw [show L.n t = _ from funext (L.count t)]
  exact ⟨finite.comp_sub_right _,(integral_sub_right_eq_self peak _).trans exact_count⟩

/-- No additivity or convergence convention for the global amount.
Even dominance of the bounded interval readings would be too strong
for a finite upper bound. -/
theorem no_upper {F : Force.Needle} (p : F.Test) {G : ℝ} (z : 0 < G)
    (R : Path) (t : ℝ) (c : ℝ → ℝ) (E : ℝ) :
    ∃ a : ℝ, 0 < a ∧ ∃ e, 0 < e ∧ E < e ∧
      Reading.reports F G R t c (Icc 0 a) (ENNReal.ofReal e) := by
  let m := Reading.rate F G 1
  have b : 0 < m := ENNReal.ofReal_pos.mp (Reading.positive F z)
  let a := (|E|+1)/m
  have h : 0 < a := by unfold a; positivity
  refine ⟨a,h,m*a,mul_pos b h,?_,?_⟩
  · rw [show m*a = |E|+1 from mul_div_cancel₀ _ b.ne']
    linarith [le_abs_self E]
  · rw [Reading.absolute p,Real.volume_Icc,sub_zero,ENNReal.ofReal_mul b.le]

theorem coexist {F : Force.Needle} (p : F.Test) {G : ℝ} (z : 0 < G)
    (R : Path) (t : ℝ) (c : ℝ → ℝ) :
    (∫ x, R.density t x) = π/2 ∧
      (∀ e, Reading.reports F G R t c univ e ↔ e = ⊤) ∧
      ¬∃ E : ℝ, ∀ a e : ℝ, 0 < a → Reading.reports F G R t c (Icc 0 a) (ENNReal.ofReal e) →
        e ≤ E := by
  refine ⟨(conserved R t).2,fun _ => Reading.unbounded p _ _ _ z,?_⟩
  rintro ⟨E,d⟩
  obtain ⟨a,h,e,_,u,b⟩ := no_upper p z R t c E
  exact u.not_ge (d a e h b)

end Population

end Moving
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Moving.Population.derivative
#print axioms SymmetryOrder.Controller.Moving.Population.finite
#print axioms SymmetryOrder.Controller.Moving.Population.top
#print axioms SymmetryOrder.Controller.Moving.Population.bot
#print axioms SymmetryOrder.Controller.Moving.Population.exact_count
#print axioms SymmetryOrder.Controller.Moving.Population.conserved
#print axioms SymmetryOrder.Controller.Moving.Population.calibrated
#print axioms SymmetryOrder.Controller.Moving.Population.no_upper
#print axioms SymmetryOrder.Controller.Moving.Population.coexist
