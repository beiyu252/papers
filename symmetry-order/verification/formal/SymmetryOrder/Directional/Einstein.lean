import SymmetryOrder.Directional.Ricci
import SymmetryOrder.Directional.HopfMetric

noncomputable section

open Real Set

namespace SymmetryOrder.Directional.Berger

open Hopf

/-!
# A necessary and sufficient instantaneous system for vacuum with Λ

The lapse need not be constant. The constraint is the 00 component,
not a postulate about the value or constancy of a total energy.
-/

def D (N : ℝ) (f : ℝ → ℝ) (s : ℝ) := deriv f s/N
def Y (a b : ℝ → ℝ) (s : ℝ) := twist (a s) (b s)
def H (b : ℝ → ℝ) (s : ℝ) := 2/b s

structure At (a b U V : ℝ → ℝ) (N Λ s : ℝ) : Prop where
  lapse : 0 < N
  horizontal : 0 < a s
  vertical : 0 < b s
  ha : HasDerivAt a (N*U s*a s) s
  hb : HasDerivAt b (N*V s*b s) s
  constraint : residual (1/a s) (Y a b s) (U s) (V s) Λ = 0
  hu : HasDerivAt U (N*dU (1/a s) (Y a b s) (U s) (V s) Λ) s
  hv : HasDerivAt V (N*dV (Y a b s) (U s) (V s) Λ) s

variable {a b U V : ℝ → ℝ} {N Λ s : ℝ} (h : At a b U V N Λ s)

namespace At

include h

theorem dy : HasDerivAt (Y a b) (N*(V s-2*U s)*Y a b s) s := by
  have ha := h.horizontal
  convert h.hb.div (h.ha.pow 2) (pow_ne_zero _ ha.ne') using 1
  unfold Y twist
  norm_num
  field_simp

theorem dx : HasDerivAt (fun r => 1/a r) (N*(-U s)*(1/a s)) s := by
  have ha := h.horizontal
  convert (hasDerivAt_const s (1:ℝ)).div h.ha ha.ne' using 1
  field_simp
  ring

theorem dh : HasDerivAt (H b) (N*(-V s)*H b s) s := by
  have hb := h.vertical
  convert (hasDerivAt_const s (2:ℝ)).div h.hb hb.ne' using 1
  unfold H
  field_simp
  ring

theorem full :
    ric (U s) (V s) (Y a b s) (H b s) (D N U s) (D N V s)
      (D N (Y a b) s) (D N (H b) s) = diagonal (-Λ) Λ Λ := by
  have rel : H b s * Y a b s = 2 * (1/a s)^2 := by
    have ha := h.horizontal
    have hb := h.vertical
    unfold H Y twist
    field_simp
  apply (einstein _ _ _ _ _ _ _ _ rel).2
  rw [D,D,h.hu.deriv,h.hv.deriv,mul_div_cancel_left₀ _ h.lapse.ne',
    mul_div_cancel_left₀ _ h.lapse.ne']
  exact ⟨h.constraint,rfl,rfl⟩

theorem proper :
    D N a s = U s*a s ∧ D N b s = V s*b s ∧ D N (fun r => 1/a r) s = -U s*(1/a s) ∧
    D N (Y a b) s = (V s-2*U s)*Y a b s ∧ D N (H b) s = -V s*H b s := by
  simp only [D,h.ha.deriv,h.hb.deriv,h.dx.deriv,h.dy.deriv,h.dh.deriv,
    mul_assoc,mul_div_cancel_left₀ _ h.lapse.ne',and_self]

end At

end SymmetryOrder.Directional.Berger
