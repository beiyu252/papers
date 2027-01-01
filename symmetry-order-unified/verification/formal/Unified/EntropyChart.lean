import Unified.PaperNearby
import Unified.PaperPeriods
import Mathlib.Analysis.Normed.Algebra.MatrixExponential

/-!
Real-analytic entropy near the mixed state, including multiplicities. The local inverse of the exponential is taken in the real algebra of all complex matrices. Its restriction to Hermitian inputs is Hermitian.
-/
noncomputable section
namespace Unified.SharpSamples

open Set Filter Topology Matrix SymmetryOrderLaw Contact Module Incidence
open SymmetryOrder.Kraus (mixed)
open scoped Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I] [Nonempty I]

section
open scoped ContDiff
open NormedSpace

theorem local_log (I : Type) [Fintype I] [DecidableEq I] :
    ∃ g : Mat I → Mat I, ∀ᶠ X in 𝓝 (1 : Mat I),
      AnalyticAt ℝ g X ∧ exp ℝ (g X) = X ∧ (X.IsHermitian → (g X).IsHermitian) := by
  let A := ContinuousLinearEquiv.refl ℝ (Mat I)
  have h : ContDiffAt ℝ ω (exp ℝ) (0 : Mat I) :=
    (exp_analytic _).contDiffAt
  have d : HasFDerivAt (exp ℝ) (A : Mat I →L[ℝ] Mat I) 0 := hasFDerivAt_exp_zero
  have one : (1 : WithTop ℕ∞) ≤ ω := le_top
  let g := h.localInverse d one
  have inv := h.hasStrictFDerivAt' d one
  have near : ∀ᶠ X in 𝓝 (1 : Mat I), AnalyticAt ℝ g X ∧ exp ℝ (g X) = X := by
    rw [← exp_zero (𝕂 := ℝ) (𝔸 := Mat I)]
    exact (h.to_localInverse d one).analyticAt.eventually_analyticAt.and
      inv.eventually_right_inverse
  have go : g 1 = 0 := by rw [← exp_zero (𝕂 := ℝ) (𝔸 := Mat I)]; exact h.localInverse_apply_image d one
  have adj : Tendsto (fun X => (g X)ᴴ) (𝓝 1) (𝓝 0) := by
    have ct : ContinuousAt (fun X => star (g X)) 1 :=
      near.self_of_nhds.1.continuousAt.star
    simpa only [go,star_zero] using ct.tendsto
  refine ⟨g,?_⟩
  filter_upwards [near,adj.eventually inv.eventually_left_inverse] with X hx e
  refine ⟨hx.1,hx.2,fun hX => ?_⟩
  change g (exp ℝ (g X)ᴴ) = (g X)ᴴ at e
  rw [Matrix.exp_conjTranspose,hx.2,hX.eq] at e
  exact e.symm

end

section
open NormedSpace
variable {U Y : Mat I}

omit [Nonempty I] in
theorem trace_rot (u : Uᴴ * U = 1) (A : Mat I) :
    (rot U A).trace = A.trace := by
  rw [rot,Matrix.trace_mul_cycle,u,one_mul]

omit [Nonempty I] in
theorem trace_list (p : I → ℝ) : (SymmetryOrder.Kraus.diag p).trace.re = ∑ i, p i := by
  simp [SymmetryOrder.Kraus.diag,trace,Complex.re_sum]

omit [Nonempty I] in
theorem exp_list (p : I → ℝ) :
    exp ℝ (SymmetryOrder.Kraus.diag p) = SymmetryOrder.Kraus.diag (fun i => Real.exp (p i)) := by
  rw [SymmetryOrder.Kraus.diag,Matrix.exp_diagonal]
  unfold SymmetryOrder.Kraus.diag
  congr 1
  funext i
  have h := map_exp ℝ (Pi.evalRingHom (fun _ : I => ℂ) i) (continuous_apply i)
    (fun j => (p j : ℂ))
  exact h.trans (by rw [exp_eq_exp ℝ ℂ ℂ, ← Complex.exp_eq_exp_ℂ,Complex.ofReal_exp];rfl)

omit [Nonempty I] in
theorem exp_rot (u : Uᴴ * U = 1) (p : I → ℝ) :
    exp ℝ (rot U (SymmetryOrder.Kraus.diag p)) = rot U (SymmetryOrder.Kraus.diag (fun i => Real.exp (p i))) := by
  have h := Matrix.exp_conj ℝ U (SymmetryOrder.Kraus.diag p) (Matrix.isUnit_of_left_inverse u)
  rw [Matrix.inv_eq_left_inv u,exp_list] at h
  exact h

omit [Nonempty I] in
theorem trace_pair (u : Uᴴ * U = 1) (p q : I → ℝ) :
    ((rot U (SymmetryOrder.Kraus.diag p)) * rot U (SymmetryOrder.Kraus.diag q)).trace.re = ∑ i, p i * q i := by
  rw [rot_prod u,trace_rot u]
  simp [SymmetryOrder.Kraus.diag,diagonal_mul_diagonal,trace,Complex.re_sum]

end

section
open NormedSpace
open SymmetryOrder.Kraus (Spectrum)
variable {U X Y : Mat I}

omit [Nonempty I] in
theorem scale_list (p : I → ℝ) (c : ℝ) :
    c • rot U (SymmetryOrder.Kraus.diag p) =
      rot U (SymmetryOrder.Kraus.diag (fun i => c * p i)) := by
  have e : c • (fun i => (p i : ℂ)) = fun i => (↑(c * p i) : ℂ) := by
    funext i
    simp [Complex.real_smul]
  unfold rot SymmetryOrder.Kraus.diag
  rw [← smul_mul_assoc,← mul_smul_comm,← Matrix.diagonal_smul,e]

omit [DecidableEq I] in
theorem normalized_sum (p q : I → ℝ)
    (e : ∀ i, p i = (Fintype.card I : ℝ)⁻¹ * Real.exp (q i)) (s : ∑ i, p i = 1) :
    deficit p = (∑ i, p i * q i) / Real.log 2 := by
  have h (i : I) : Real.log (p i) = -Real.log (Fintype.card I) + q i := by
    rw [e i,Real.log_mul (by positivity) (Real.exp_pos _).ne',Real.log_inv,Real.log_exp]
  unfold deficit entropyBits
  rw [← Finset.sum_div,Finset.sum_neg_distrib]
  simp only [h,mul_add,mul_neg,Finset.sum_neg_distrib,
    Finset.sum_add_distrib,← Finset.sum_mul,s]
  ring

theorem normalized (h : Y.IsHermitian) (t : X.trace.re = 1)
    (e : exp ℝ Y = (Fintype.card I : ℝ) • X) :
    Reading X ((X * Y).trace.re / Real.log 2) := by
  let U := (h.eigenvectorUnitary : Mat I)
  let q := h.eigenvalues
  have u : Uᴴ * U = 1 := h.eigenvectorUnitary.property.1
  have v : U * Uᴴ = 1 := h.eigenvectorUnitary.property.2
  have de : Y = rot U (SymmetryOrder.Kraus.diag q) := h.spectral_theorem
  let p (i : I) := (Fintype.card I : ℝ)⁻¹ * Real.exp (q i)
  have ex : X = rot U (SymmetryOrder.Kraus.diag p) := by
    have g := congrArg (fun A : Mat I => (Fintype.card I : ℝ)⁻¹ • A) e
    dsimp only at g
    rw [inv_smul_smul₀ (by positivity),de,exp_rot u,scale_list] at g
    exact g.symm
  have s : ∑ i, p i = 1 := by rw [ex,trace_rot u,trace_list] at t; exact t
  have sp : Spectrum X p := ⟨⟨fun i => by unfold p; positivity,s⟩,U,u,v,ex⟩
  have hx : State X := ⟨sp.state.1,t⟩
  refine ⟨hx,(spectrum_deficit hx sp).trans ?_⟩
  rw [de,ex,trace_pair u]
  exact normalized_sum p q (fun _ => rfl) s

end

section
open NormedSpace

def point (x : Outputs I) := mixed I + outputMap I x

theorem in_slice (x : Outputs I) :
    (point x).IsHermitian ∧ (point x).trace.re = 1 := by
  have h : (outputMap I x).IsHermitian := ((zBasis I).symm x).val.property
  have t : (outputMap I x).trace.re = 0 := ((zBasis I).symm x).property
  exact ⟨(white_state I).1.1.add h, by rw [point,trace_add,Complex.add_re,t,add_zero]
                                       exact (white_state I).2⟩

omit [Nonempty I] in
theorem output_inj : Function.Injective (outputMap I) := by
  intro x y e
  exact (zBasis I).symm.injective (Subtype.ext (Subtype.ext e))

theorem coordinate (x : Outputs I) : encode (point x) = x := by
  apply output_inj
  rw [recover,centered (in_slice x).1 (in_slice x).2,point,add_sub_cancel_left]

theorem mixed_id (I : Type) [Fintype I] [DecidableEq I] [Nonempty I] :
    (Fintype.card I : ℝ) • mixed I = (1 : Mat I) := by
  have n : (Fintype.card I : ℂ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  rw [mixed,← Complex.coe_smul,Complex.ofReal_natCast,smul_inv_smul₀ n]

def Fits (H : Outputs I → ℝ) (x : Outputs I) : Prop :=
  AnalyticAt ℝ H x ∧ Reading (point x) (H x)

theorem chart (I : Type) [Fintype I] [DecidableEq I] [Nonempty I] :
    ∃ H : Outputs I → ℝ, ∀ᶠ x in 𝓝 0, Fits H x := by
  obtain ⟨g,h⟩ := local_log I
  let d := (Fintype.card I : ℝ)
  let Y (x : Outputs I) := d • point x
  have a (x : Outputs I) : AnalyticAt ℝ point x :=
    analyticAt_const.fun_add ((outputMap I).toContinuousLinearMap.analyticAt _)
  have b (x : Outputs I) : AnalyticAt ℝ Y x := (a x).const_smul
  have e : Y 0 = 1 := by simp [Y,d,point,mixed_id]
  have near : Tendsto Y (𝓝 0) (𝓝 1) := e ▸ (b 0).continuousAt.tendsto
  refine ⟨fun x => (point x * g (Y x)).trace.re / Real.log 2,?_⟩
  filter_upwards [near.eventually h] with x hx
  have hg : AnalyticAt ℝ (fun z => g (Y z)) x := hx.1.comp (b x)
  have hX := in_slice x
  refine ⟨?_,normalized (hx.2.2 (by
    change star (d • point x) = d • point x
    rw [star_smul,star_trivial,show star (point x) = point x from hX.1])) hX.2 hx.2.1⟩
  simp only [div_eq_mul_inv]
  exact (((realTrace I).analyticAt _).comp ((a x).fun_mul hg)).fun_mul analyticAt_const

end

end Unified.SharpSamples
