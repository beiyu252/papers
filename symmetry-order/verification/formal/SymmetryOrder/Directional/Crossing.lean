import SymmetryOrder.Directional.Cusp
import SymmetryOrder.Directional.TaubJet

noncomputable section

open Real Filter Set Topology

namespace SymmetryOrder.Directional.Taub

open Berger Hopf

/-!
# A regular vacuum zero with nonzero spacetime curvature

L=μ=1. The interval [0,2] is strictly inside the vacuum region.
The unscaled, signed curvature is positive at 0 and negative at 2.
-/

theorem window {s : ℝ} (h : s ∈ Icc (0:ℝ) 2) : 0 < f 1 s := by
  unfold f
  exact div_pos (by nlinarith [mul_nonneg h.1 (sub_nonneg.mpr h.2)]) (positive s)

theorem along {s : ℝ} (h : s ∈ Icc (0:ℝ) 2) :
    mixed (a 1) (b 1 1) (U 1 1) (V 1 1) s =
      4*(1-s)*(1+4*s+s^2)/(1+s^2)^3 := by
  have hp := window h
  have hq : 0 < q 1 s := sqrt_pos.mpr hp
  have hg := positive s
  rw [mixed,psi,twist_eq one_pos,U,V]
  rw [div_pow,mul_pow,show q 1 s ^ 2 = f 1 s by rw [q,sq_sqrt hp.le]]
  unfold df f g
  unfold g at hg
  field_simp
  ring

theorem values :
    N 1 1 1 = 1/2 ∧ U 1 1 1 = 1 ∧ V 1 1 1 = -1 ∧ Y (a 1) (b 1 1) 1 = 1 := by
  norm_num [twist_eq one_pos,N,U,V,df,q,f,g]

def cross (s : ℝ) :=
  let lapse := N 1 1 s
  curvature (U 1 1 s) (V 1 1 s) (Y (a 1) (b 1 1) s) (H (b 1 1) s)
    (D lapse (U 1 1) s) (D lapse (V 1 1) s)
    (D lapse (Y (a 1) (b 1 1)) s) (D lapse (H (b 1 1)) s) .T .X .Y .Z

theorem magnetic : cross 1 = -2 := by
  have h := vacuum one_pos (window (by constructor <;> norm_num : (1:ℝ) ∈ Icc 0 2))
  have e := h.proper.2.2.2.1
  rw [cross,e,transverse,values.2.1,values.2.2.1,values.2.2.2]
  norm_num

theorem crossing {G : ℝ} (hg : 0 < G) :
    (∀ s ∈ Icc (0:ℝ) 2, At (a 1) (b 1 1) (U 1 1) (V 1 1) (N 1 1 s) 0 s) ∧
    cross 1 = -2 ∧ deriv (mixed (a 1) (b 1 1) (U 1 1) (V 1 1)) 1 = -3 ∧
    energy G (a 1 1) (b 1 1 1) (U 1 1 1) (V 1 1 1) = 0 ∧
    ¬ DifferentiableAt ℝ
      (fun u => energy G (a 1 u) (b 1 1 u) (U 1 1 u) (V 1 1 u)) 1 := by
  have hi : (1:ℝ) ∈ Icc 0 2 := by constructor <;> norm_num
  have h := vacuum one_pos (window hi)
  have he : mixed (a 1) (b 1 1) (U 1 1) (V 1 1) 1 = 0 := by rw [along hi]; norm_num
  refine ⟨fun s hs => vacuum one_pos (window hs),magnetic,?_,
    turning (N := N 1 1) hg h he (by rw [values.2.1,values.2.2.1]; norm_num)⟩
  rw [(Berger.rate (N := N 1 1) h).deriv,he,values.1,values.2.1,values.2.2.1,values.2.2.2]
  norm_num

end SymmetryOrder.Directional.Taub
