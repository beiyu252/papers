import Unified.WindowEquivalence

/-! Two boundaries of the local statement: the prediction reading
cannot replace entropy, and analytic periodicity cannot replace the
fixed-generator assumption. -/
noncomputable section
namespace Unified.Window

open Set Filter Topology Matrix SymmetryOrderLaw Contact
open scoped Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I] {A B : ℝ → Mat I}
  {L M : Mat I →ₗ[ℝ] Mat I} {J S : Set ℝ} {s b c : ℝ}

open scoped ContDiff ComplexOrder

def short := Icc (0:ℝ) (Real.pi/2)

theorem short_points : (0:ℝ) ∈ short ∧ Real.pi/2 ∈ short ∧ short.Nontrivial := by
  have lt := half_pos Real.pi_pos
  have a := left_mem_Icc.mpr lt.le
  have b := right_mem_Icc.mpr lt.le
  exact ⟨a,b,⟨_,a,_,b,lt.ne⟩⟩

theorem prediction_only :
    let v := fun (t : ℝ) (_ : t ∈ short) => Orbit.osc_state t
    Solves Orbit.generator Orbit.osc short ∧ POn Orbit.osc short v ∧
      ¬ EOn Orbit.osc short v := by
  obtain ⟨_,d,_,g,z⟩ := Paper.T18
  exact ⟨Solves.of_global d ordConnected_Icc,fun s _ t _ => (g s).trans (g t).symm,
    fun e => z.ne (e _ short_points.2.1 _ short_points.1)⟩

theorem analytic_only [Nonempty I] (hd : 3 ≤ Fintype.card I) :
    ∃ (A : ℝ → Mat I) (v : ∀ t, State (A t)),
      (∀ t, (A t).PosDef) ∧ ContDiff ℝ ω A ∧ Function.Periodic A (2*Real.pi) ∧
      (∀ u w, entropyRead _ (v u) = entropyRead _ (v w)) ∧
      ¬ POn A short (fun t _ => v t) ∧ ¬ IsoOn A short (fun t _ => v t) ∧
      ¬ ∃ L, Solves L A short := by
  obtain ⟨ε,p,h⟩ := Chart.analytic_paths hd
  obtain ⟨B,v,pd,an,per,c⟩ := h false
  have e (u w : ℝ) : entropyRead _ (v u) = entropyRead _ (v w) :=
    (c u).1.trans (c w).1.symm
  have np : ¬ POn B short (fun t _ => v t) := by
    intro g
    have eq := g 0 short_points.1 (Real.pi/2) short_points.2.1
    rw [(c 0).2,(c _).2] at eq
    have rel := mul_left_cancel₀ (Chart.factor_pos I).ne' eq
    simp only [Chart.traceCurve,Bool.false_eq_true,↓reduceIte,Real.sin_zero,mul_zero,
      add_zero,Real.sin_pi_div_two,mul_one] at rel
    exact p.ne (add_left_cancel (show (Chart.read Chart.center).2 + 0 =
      (Chart.read Chart.center).2 + ε by rw [add_zero]; exact rel))
  refine ⟨B,v,pd,an,per,e,np,fun sp => np (readings _ sp).2,?_⟩
  rintro ⟨M,d⟩
  exact np ((equivalences d short_points.2.2 (fun t _ => v t)).2.2 (fun u _ w _ => e u w))

end Unified.Window
