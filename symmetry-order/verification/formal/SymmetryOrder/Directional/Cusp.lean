import SymmetryOrder.Directional.Transport
import Mathlib.Analysis.Calculus.LocalExtr.Basic

noncomputable section

open Real Filter Set Topology

namespace SymmetryOrder.Directional.Berger

open Hopf

/-!
# Nonzero curvature when the entire torus profile vanishes

Use a mixed spacetime component outside the tangent sectional
curvature. The variation total can have a cusp under smooth evolution.
-/

theorem transverse (U V y h u v j : ℝ) :
    curvature U V y h u v ((V-2*U)*y) j .T .X .Y .Z = (V-U)*y := by
  simp [curvature,directional,sum,gamma,bracket]
  ring

theorem cusp {f : ℝ → ℝ} {s v : ℝ} (zero : f s = 0) (d : HasDerivAt f v s)
    (nz : v ≠ 0) : ¬ DifferentiableAt ℝ (fun u => |f u|) s := by
  intro h
  have a : IsLocalMin (fun u => |f u|) s :=
    Eventually.of_forall fun u => by simp only [zero,abs_zero,abs_nonneg]
  have b : IsLocalMin (fun u => |f u|-f u) s :=
    Eventually.of_forall fun u => by simp only [zero,abs_zero,sub_zero,sub_nonneg,le_abs_self]
  have he := b.hasDerivAt_eq_zero (h.hasDerivAt.fun_sub d)
  rw [a.hasDerivAt_eq_zero h.hasDerivAt,zero_sub,neg_eq_zero] at he
  exact nz he

theorem turning {a b U V N : ℝ → ℝ} {G s : ℝ} (hg : 0 < G)
    (h : At a b U V (N s) 0 s) (hz : mixed a b U V s = 0) (ne : V s ≠ U s) :
    energy G (a s) (b s) (U s) (V s) = 0 ∧
    ¬ DifferentiableAt ℝ (fun u => energy G (a u) (b u) (U u) (V u)) s := by
  have ha := h.horizontal
  have hb := h.vertical
  have hn := h.lapse
  have hy : 0 < Y a b s := by unfold Y twist; positivity
  let g := fun u => peak (a u) (b u)^3 / G
  have hp : 0 < g s := by unfold g peak; positivity
  have hd : DifferentiableAt ℝ g s := by
    have hd := (((h.ha.const_mul π).fun_mul h.hb).div_const 2).sqrt
      (by positivity : π*a s*b s/2 ≠ 0)
    exact (hd.differentiableAt.pow 3).div_const G
  have e : (fun u => energy G (a u) (b u) (U u) (V u)) =
      fun u => |g u * mixed a b U V u| := by
    funext u
    rw [abs_mul,abs_of_nonneg (by unfold g peak; positivity : 0 ≤ g u)]
    rfl
  refine ⟨?_,?_⟩
  · change g s*|mixed a b U V s| = 0
    rw [hz,abs_zero,mul_zero]
  rw [e]
  apply cusp (by simp [hz]) (hd.hasDerivAt.fun_mul (rate h))
  rw [hz,mul_zero,zero_add,mul_zero,sub_zero,mul_zero,zero_add]
  exact mul_ne_zero hp.ne' (mul_ne_zero hn.ne' (mul_ne_zero
    (mul_ne_zero (by norm_num) (sub_ne_zero.mpr ne)) (pow_ne_zero _ hy.ne')))

end SymmetryOrder.Directional.Berger
