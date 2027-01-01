import Unified.SampleEvolution

/-!
The Jacobian for perturbations of the initial condition and common level has trivial kernel. The base trajectory crosses its entropy level with nonzero speed, so nonrigidity persists nearby.
-/
noncomputable section
namespace Unified.SharpSamples

open Set Filter Topology Matrix SymmetryOrderLaw Contact Module Incidence
open SymmetryOrder.Kraus (mixed)
open scoped Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I] [Nonempty I]

section
structure System (I : Type) [Fintype I] [DecidableEq I] [Nonempty I] (n : ℕ) where
  H : Outputs I → ℝ
  C : Outputs I
  P : Outputs I
  Q : Outputs I
  c : ℝ
  k : ℝ
  D : Coord n →ₗ[ℝ] Outputs I
  frame : Frame (I := I) H C P Q c k
  lift : Lift P Q n (fderiv ℝ H (C+P)).toLinearMap D

variable {n : ℕ}

variable (W : System I n)

def samplePoint (j : Events n) := follow W.D W.C (origin n) (timesOf n j)

theorem samples (j : Events n) : samplePoint W j = match j with
    | .inl _ => W.C + W.P
    | .inr false => W.C + W.Q
    | .inr true => W.C - W.P := by
  unfold samplePoint follow origin
  rw [returns]
  rcases j with i|(_|_) <;> simp [W.lift.pair,sub_eq_add_neg]

theorem base_hits (j : Events n) :
    Valid W.H (samplePoint W j) ∧ W.H (samplePoint W j) = W.c := by
  rw [samples]
  rcases j with i|(_|_)
  · exact ⟨W.frame.start.1,W.frame.start.2.1⟩
  · exact ⟨W.frame.peak.1,W.frame.peak.2.1⟩
  · exact ⟨W.frame.back.1,W.frame.back.2.1⟩

def row (j : Events n) (z : Coord n) :=
  fderiv ℝ W.H (samplePoint W j) (W.D (march (timesOf n j) z))

theorem row_return (z : Coord n) (m : Fin (n+1)) :
    row W (.inl m) z = W.k * (16*z.1.1 + 6*z.1.2) + ∑ i, z.2 i * growth i ^ m.val := by
  rw [row,samples,repeated]
  let f (i : Fin n) := z.2 i * growth i ^ m.val
  have e : (z.1,f) = ((z.1.1,z.1.2),0) + ((0:ℝ × ℝ),f) := by
    ext <;> simp
  rw [e,map_add,map_add,W.lift.pair,W.frame.start.2.2]
  exact congrArg (_ + ·) (W.lift.visible f)

end

section
variable {n : ℕ} (W : System I n)

theorem rows_separate {z : Coord n} {w : ℝ} (h : ∀ j, row W j z = w) :
    z = 0 ∧ w = 0 := by
  have r (m : Fin (n+1)) :
      (∑ i, z.2 i * growth i ^ m.val) = w - W.k * (16*z.1.1+6*z.1.2) := by
    have q := h (.inl m)
    rw [row_return] at q
    exact eq_sub_of_add_eq' q
  have zero := separate r
  rcases z with ⟨⟨x,y⟩,v⟩
  change v = 0 at zero
  subst v
  have a : W.k * (16*x+6*y) = w := by
    simpa [row_return] using h (.inl 0)
  have b := h (.inr false)
  have c := h (.inr true)
  rw [row,samples,returns,W.lift.pair,W.frame.peak.2.2] at b
  rw [row,samples,returns,W.lift.pair,W.frame.back.2.2] at c
  have r1 := mul_left_cancel₀ W.frame.nz (a.trans b.symm)
  have r2 := mul_left_cancel₀ W.frame.nz (a.trans c.symm)
  have hx : x = 0 := by linarith
  have hy : y = 0 := by linarith
  subst x
  subst y
  exact ⟨rfl,by simpa using a.symm⟩

theorem at_start : follow W.D W.C (origin n) 0 = W.C + W.P := by
  simpa [samplePoint,timesOf] using samples W (.inl 0)

theorem cross_velocity : HasDerivAt (follow W.D W.C (origin n)) W.Q 0 := by
  have e : velocity n (march 0 (origin n)) = ((0,1),0) := by
    simp [velocity,march,origin]
    rfl
  have d := W.D.toContinuousLinearMap.hasFDerivAt.comp_hasDerivAt 0 (march_ode (origin n) 0)
  rw [e,LinearMap.coe_toContinuousLinearMap',W.lift.pair,zero_smul,one_smul,zero_add] at d
  exact d.const_add W.C

theorem cross_reading : HasDerivAt (W.H ∘ follow W.D W.C (origin n)) (W.k*6) 0 := by
  have a : Fits W.H (follow W.D W.C (origin n) 0) := by
    rw [at_start]; exact W.frame.start.1.self_of_nhds
  have d := a.1.differentiableAt.hasFDerivAt.comp_hasDerivAt _ (cross_velocity W)
  have e := W.frame.start.2.2 0 1
  rw [zero_smul,one_smul,zero_add,mul_zero,mul_one,zero_add] at e
  rw [at_start,e] at d
  exact d

end

section
variable {n : ℕ} (W : System I n)

theorem another_reading :
    ∃ s, Valid W.H (follow W.D W.C (origin n) s) ∧ W.H (follow W.D W.C (origin n) s) ≠ W.c := by
  by_contra! no
  have a : Valid W.H (follow W.D W.C (origin n) 0) := by
    rw [at_start]; exact W.frame.start.1
  have h : W.H ∘ follow W.D W.C (origin n) =ᶠ[𝓝 0] (fun _ => W.c) :=
    ((cross_velocity W).continuousAt.eventually (Filter.Eventually.eventually_nhds a)).mono no
  have e := (cross_reading W).unique ((hasDerivAt_const 0 W.c).congr_of_eventuallyEq h)
  exact mul_ne_zero W.frame.nz (by norm_num) e

theorem open_failure : ∀ᶠ x in 𝓝 (origin n), ¬ Rigid (statePath W.D W.C x) := by
  obtain ⟨s,v,h⟩ := another_reading W
  let F (t : ℝ) (x : Coord n) := follow W.D W.C x t
  have c (t : ℝ) : ContinuousAt (F t) (origin n) :=
    (follow_analytic analyticAt_const analyticAt_id).continuousAt
  have a : Valid W.H (F 0 (origin n)) := by
    unfold F
    rw [at_start]; exact W.frame.start.1
  change Valid W.H (F s (origin n)) at v
  have b := a.self_of_nhds.1.continuousAt.comp (c 0)
  have d := v.self_of_nhds.1.continuousAt.comp (c s)
  have e : (W.H ∘ F s) (origin n) ≠ (W.H ∘ F 0) (origin n) := by
    simp only [Function.comp_apply,F,at_start,W.frame.start.2.1]
    exact h
  filter_upwards [(c s).eventually v,(c 0).eventually a,
    (d.sub b).eventually_ne (sub_ne_zero.mpr e)] with x hs h0 ne
  intro r
  obtain ⟨z,p⟩ := hs.2
  obtain ⟨y,q⟩ := h0.2
  exact ne (sub_eq_zero.mpr (p.symm.trans (((constant_of_rigid r 0 s).choose_spec).trans q)))

end

end Unified.SharpSamples
