import Unified.Padding
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Deriv

/-! Positive definite analytic periodic counterexamples in every
dimension at least three. The observable traces are prescribed exactly. -/
noncomputable section
namespace Unified.Chart
open Matrix SymmetryOrderLaw
open scoped ComplexOrder Matrix.Norms.Operator ContDiff

def traceCurve (varyEntropy : Bool) (ε s : ℝ) : Plane :=
  if varyEntropy then ((read center).1 + ε * Real.sin s, (read center).2)
  else ((read center).1, (read center).2 + ε * Real.sin s)

theorem trace_bound (b : Bool) {r : ℝ} (hr : 0 < r) (s : ℝ) :
    dist (traceCurve b (r/2) s) (read center) < r := by
  have h : |r/2 * Real.sin s| < r := by
    rw [abs_mul, abs_of_pos (half_pos hr)]
    nlinarith [Real.abs_sin_le_one s]
  rw [abs_mul,abs_of_pos (half_pos hr)] at h
  cases b <;> simp [traceCurve, Prod.dist_eq,hr,abs_of_pos hr,h]

theorem trace_smooth (b : Bool) (ε : ℝ) : ContDiff ℝ ω (traceCurve b ε) := by
  unfold traceCurve
  cases b <;> simp <;> fun_prop

theorem trace_periodic (b : Bool) (ε : ℝ) :
    Function.Periodic (traceCurve b ε) (2*Real.pi) := by
  intro s
  simp [traceCurve]

variable {ι : Type} [Fintype ι] [Nonempty ι] [DecidableEq ι]

/-- Both families use the same positive amplitude. No closure properties
are imposed on the allowed set of histories. -/
theorem analytic_paths (h : 3 ≤ Fintype.card ι) :
    ∃ ε : ℝ, 0 < ε ∧ ∀ b : Bool, ∃ (ρ : ℝ → Mat ι) (valid : ∀ s, State (ρ s)),
      (∀ s, (ρ s).PosDef) ∧ ContDiff ℝ ω ρ ∧ Function.Periodic ρ (2*Real.pi) ∧
      ∀ s, entropyRead _ (valid s) = factor ι * (traceCurve b ε s).1 ∧
        predictionRead _ (valid s) = factor ι * (traceCurve b ε s).2 := by
  let n := Fintype.card ι - 3
  have card : Fintype.card ι = Fintype.card (Fin 3 ⊕ Fin n) := by
    rw [Fintype.card_sum,Fintype.card_fin,Fintype.card_fin]
    unfold n
    omega
  let e := Fintype.equivOfCardEq card
  obtain ⟨r,ψ,hr,_,inv⟩ := independent
  refine ⟨r/2, half_pos hr, fun b => ?_⟩
  let f := traceCurve b (r/2)
  let u := ψ ∘ f
  have ok (s : ℝ) : interior (u s) ∧ ContDiffAt ℝ ω ψ (f s) ∧ read (u s) = f s :=
    inv _ (trace_bound b hr s)
  have cd : ContDiff ℝ ω u := contDiff_iff_contDiffAt.mpr fun s =>
    (ok s).2.1.comp s ((trace_smooth b (r/2)).contDiffAt)
  refine ⟨matrix e ∘ u, fun s => matrix_state e (ok s).1,
    (fun s => matrix_positive e (ok s).1), (matrix_analytic e).comp cd, ?_, ?_⟩
  · intro s
    exact congrArg (matrix e ∘ ψ) (trace_periodic b (r/2) s)
  · intro s
    have a := matrix_reads e (ok s).1
    exact ⟨a.1.trans (congrArg (fun w : Plane => factor ι * w.1) (ok s).2.2),
      a.2.trans (congrArg (fun w : Plane => factor ι * w.2) (ok s).2.2)⟩

end Unified.Chart
