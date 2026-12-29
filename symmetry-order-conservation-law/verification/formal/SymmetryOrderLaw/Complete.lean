import SymmetryOrderLaw.Evolution

/-!
Use all differentiable whole-state histories satisfying the matrix equation
for every real offset. The signal trajectory is in this larger family and
a one-delay test applies to every member. No separability condition is imposed.
-/

namespace SymmetryOrderLaw.Device

open Matrix Finset Real Ellipse
open scoped ComplexOrder Matrix.Norms.Operator

noncomputable section

variable {e : Type} [Fintype e] [DecidableEq e]
variable (W : Wiring (Fin 2) e)

theorem cells_linear (a b : ℝ) (R T : Mat (Fin 2 × e)) (i j : Fin 2) :
    cells W (a • R + b • T) i j = a • cells W R i j + b • cells W T i j := by
  ext x y
  simp only [cells, undo, Matrix.mul_add, Matrix.add_mul, mul_smul_comm, smul_mul_assoc,
    of_apply, add_apply, smul_apply]

theorem turn_linear (a b t : ℝ) (R T : Mat (Fin 2 × e)) (i j : Fin 2) :
    turn t (cells W (a • R + b • T)) i j =
      a • turn t (cells W R) i j + b • turn t (cells W T) i j := by
  ext x y
  fin_cases i <;> fin_cases j <;>
    simp only [turn, phaseX, phaseZ, cells_linear] <;>
    simp [Complex.real_smul] <;> ring

theorem advance_linear (V : unitaryGroup e ℂ) (a b t : ℝ) (R T : Mat (Fin 2 × e)) :
    advance W V t (a • R + b • T) = a • advance W V t R + b • advance W V t T := by
  apply cells_injective W
  funext i j
  rw [cells_linear, cells_advance, cells_advance, cells_advance, turn_linear]
  simp only [spin, Matrix.mul_add, Matrix.add_mul, mul_smul_comm, smul_mul_assoc]

variable (V : ℝ → unitaryGroup e ℂ)

def complete : Set (ℝ → Mat (Fin 2 × e)) :=
  {γ | Differentiable ℝ γ ∧ (∀ s, State (γ s)) ∧
    ∀ t s, advance W (V t) t (γ s) = γ (t+s)}

def actual : Set (Mat (Fin 2 × e)) := (fun γ => γ 0) '' complete W V

theorem shift_complete {γ} (h : γ ∈ complete W V) (r : ℝ) :
    (fun t => γ (t+r)) ∈ complete W V := by
  refine ⟨h.1.comp (differentiable_fun_id.add_const r),fun s => h.2.1 _,?_⟩
  intro t s
  rw [h.2.2, ← add_assoc]

omit [DecidableEq e] in
theorem shift_speed {γ : ℝ → Mat (Fin 2 × e)} (hγ : Differentiable ℝ γ) (s : ℝ) :
    deriv (fun t => γ (t+s)) 0 = deriv γ s := by
  have h : HasDerivAt (fun t : ℝ => t+s) 1 0 := (hasDerivAt_id' 0).add_const s
  have ht := ((hγ (0+s)).hasDerivAt.scomp 0 h).deriv
  simpa only [Function.comp_def, zero_add, one_smul] using ht

theorem complete_mixing : Convex ℝ (complete W V) := by
  intro γ hγ η hη a b ha hb hab
  refine ⟨?_,?_,?_⟩
  · intro t
    exact (((hγ.1 t).hasDerivAt.const_smul a).add
      ((hη.1 t).hasDerivAt.const_smul b)).differentiableAt
  · intro t
    have h := hγ.2.1 t
    have k := hη.2.1 t
    refine ⟨(h.1.smul ha).add (k.1.smul hb),?_⟩
    simp only [Pi.add_apply, Pi.smul_apply, trace_add, trace_smul, Complex.add_re,
      Complex.smul_re, smul_eq_mul, h.2, k.2, mul_one, hab]
  · intro t s
    simp only [Pi.add_apply, Pi.smul_apply, advance_linear, hγ.2.2, hη.2.2]

theorem complete_data : HistoryData (complete W V) (actual W V) := by
  refine ⟨fun _ h => h.1,?_,?_,?_,complete_mixing W V,?_⟩
  · rintro _ ⟨γ,hγ,rfl⟩
    exact hγ.2.1 0
  · intro γ hγ t
    exact ⟨_,shift_complete W V hγ t,by simp⟩
  · rintro _ ⟨γ,hγ,rfl⟩
    exact ⟨γ,hγ,rfl⟩
  · intro γ hγ η hη t s hs
    have h : (fun u => γ (u+t)) = fun u => η (u+s) := by
      funext u
      rw [← hγ.2.2, ← hη.2.2, hs]
    rw [← shift_speed hγ.1 t, ← shift_speed hη.1 s, h]

theorem actual_bound {R} (h : R ∈ actual W V) :
    (2 * reading (upper W) R - 1)^2 ≤ 41/45 ∧
      0 < reading (upper W) R ∧ reading (upper W) R < 1 := by
  obtain ⟨γ,hγ,rfl⟩ := h
  apply correlated_bound W (V sampleTime) (hγ.2.1 0)
  rw [hγ.2.2]
  exact hγ.2.1 _

theorem plane_subset [Nonempty e] :
    together W (blank e) paths ⊆ complete W V := by
  intro γ hg
  have h := include_device W plane_history (blank_state (e := e))
  refine ⟨h.regular γ hg, fun s => h.valid _ (h.inside _ hg s),?_⟩
  obtain ⟨_,⟨u,_,rfl⟩,rfl⟩ := hg
  exact fun t s => through_signal W (V t) u t s

end

end SymmetryOrderLaw.Device
