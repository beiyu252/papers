import Unified.RegularFiber
import Mathlib.Analysis.Calculus.Deriv.Prod
import Mathlib.Analysis.Calculus.Deriv.Polynomial
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.ContDiff
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv

/-!
At a simple nonzero root use (z,L) ↦ (z,P(z,exp L)). The second coordinate
therefore solves for the logarithm itself, including any prescribed initial
choice of its period. Its vertical derivative is P_w(z,exp L) exp L.
-/
noncomputable section
namespace Unified.BranchModel

open Polynomial Filter Topology
open scoped ContDiff

def system (p : Curve) (q : ℂ × ℂ) : ℂ × ℂ := (q.1,atPoint p q.1 (Complex.exp q.2))

theorem polynomial_regular (p : ℂ[X]) (a : ℂ) : AnalyticAt ℂ (fun z => eval z p) a := by
  induction p using Polynomial.induction_on' with
  | add p q hp hq => simp only [eval_add]; exact hp.fun_add hq
  | monomial n c => simp only [eval_monomial]; exact analyticAt_const.fun_mul (analyticAt_id.pow n)

theorem system_analytic (p : Curve) (a : ℂ × ℂ) : AnalyticAt ℂ (system p) a := by
  refine analyticAt_fst.prod ?_
  change AnalyticAt ℂ (fun z : ℂ × ℂ => atPoint p z.1 (Complex.exp z.2)) a
  simp only [atPoint_eval]
  induction p using Polynomial.induction_on' with
  | add p q hp hq => simp only [eval₂_add]; exact hp.fun_add hq
  | monomial n c =>
    simp only [eval₂_monomial]
    exact ((polynomial_regular c a.1).comp_of_eq analyticAt_fst rfl).fun_mul
      (analyticAt_snd.cexp.pow n)

variable {p : Curve} {z L : ℂ}

theorem invertible (hr : Regular p z) (hw : atPoint p z (Complex.exp L) = 0) :
    ∃ e : (ℂ × ℂ) ≃L[ℂ] (ℂ × ℂ), HasFDerivAt (system p) (e : _ →L[ℂ] _) (z,L) := by
  let A := fderiv ℂ (system p) (z,L)
  have hd : HasFDerivAt (system p) A (z,L) := (system_analytic _ _).differentiableAt.hasFDerivAt
  have fst (u : ℂ × ℂ) : (A u).1 = u.1 :=
    DFunLike.congr_fun (hd.fst.unique hasFDerivAt_fst) u
  have hv := hd.comp_hasDerivAt (f := fun l : ℂ => (z,l)) L
    ((hasDerivAt_const L z).prodMk (hasDerivAt_id' L))
  have dc := ((fiber p z).hasDerivAt (Complex.exp L)).comp L (Complex.hasDerivAt_exp L)
  have vert : A (0,1) = (0,(derivative (fiber p z)).eval (Complex.exp L) * Complex.exp L) :=
    hv.unique ((hasDerivAt_const L z).prodMk dc)
  have nz : A (0,1) ≠ 0 := by
    rw [vert]
    exact fun e => mul_ne_zero (simple hr hw) (Complex.exp_ne_zero L) (congrArg Prod.snd e)
  have inj : Function.Injective A := by
    apply (injective_iff_map_eq_zero A).mpr
    intro u hu
    have u0 : u.1 = 0 := (fst u).symm.trans (congrArg Prod.fst hu)
    have ue : u = u.2 • ((0,1) : ℂ × ℂ) := by ext <;> simp [u0]
    have e := (map_smul A u.2 ((0,1) : ℂ × ℂ)).symm.trans ((congrArg A ue.symm).trans hu)
    have t := (smul_eq_zero.mp e).resolve_right nz
    exact Prod.ext u0 t
  have sur : Function.Surjective A := LinearMap.injective_iff_surjective (f := A.toLinearMap) |>.mp inj
  exact ⟨ContinuousLinearEquiv.ofBijective A (LinearMap.ker_eq_bot.mpr inj)
    (LinearMap.range_eq_top.mpr sur),hd⟩

theorem log_chart (hr : Regular p z) (hw : atPoint p z (Complex.exp L) = 0) :
    ∃ g : ℂ → ℂ, AnalyticAt ℂ g z ∧ g z = L ∧
      (∀ᶠ u in 𝓝 z, atPoint p u (Complex.exp (g u)) = 0) ∧
      ∀ᶠ q in 𝓝 (z,L), atPoint p q.1 (Complex.exp q.2) = 0 → g q.1 = q.2 := by
  obtain ⟨e,hd⟩ := invertible hr hw
  have hc : ContDiffAt ℂ ω (system p) (z,L) := (system_analytic _ _).contDiffAt
  have ho : (1 : WithTop ℕ∞) ≤ ω := le_top
  let ψ := hc.localInverse hd ho
  let k (u : ℂ) := (u,(0:ℂ))
  have hk : AnalyticAt ℂ k z := analyticAt_id.prod analyticAt_const
  have ez : k z = system p (z,L) := Prod.ext rfl hw.symm
  have ap : AnalyticAt ℂ ψ (system p (z,L)) := (hc.to_localInverse hd ho).analyticAt
  have back : ∀ᶠ q in 𝓝 (z,L), ψ (system p q) = q :=
    (hc.hasStrictFDerivAt' hd ho).eventually_left_inverse
  have front : ∀ᶠ q in 𝓝 (system p (z,L)), system p (ψ q) = q :=
    (hc.hasStrictFDerivAt' hd ho).eventually_right_inverse
  refine ⟨fun u => (ψ (k u)).2,analyticAt_snd.comp (ap.comp_of_eq hk ez),?_,?_,?_⟩
  · change (ψ (k z)).2 = L
    rw [ez,back.self_of_nhds]
  · rw [← ez] at front
    filter_upwards [hk.continuousAt.eventually front] with u hu
    have e1 : (ψ (k u)).1 = u := congrArg Prod.fst hu
    have e2 : atPoint p (ψ (k u)).1 (Complex.exp (ψ (k u)).2) = 0 := congrArg Prod.snd hu
    rwa [e1] at e2
  · filter_upwards [back] with q hq h
    rw [show k q.1 = system p q from Prod.ext rfl h.symm,hq]

end Unified.BranchModel
