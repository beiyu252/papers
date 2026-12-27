import SymmetryOrder.Directional.Coupled
import SymmetryOrder.Directional.VacuumFlow

noncomputable section

open Real Set
open scoped Interval

namespace SymmetryOrder.Directional.Berger.Matter

open Hopf

/-!
# Coupled paths and reconstructed dust

Eliminate the unmeasured density algebraically. The field and clock
coefficients enter the differential system. No balance law enters it.
-/

structure Path extends Orbit where
  E : ℝ → ℝ
  B : ℝ → ℝ

namespace Path

def x (p : Path) (s : ℝ) := 1/p.a s
def y (p : Path) := Y p.a p.b
def light (p : Path) (s : ℝ) := rho (p.E s) (p.B s)
def dust (p : Path) (Λ s : ℝ) :=
  residual (p.x s) (p.y s) (p.U s) (p.V s) Λ - p.light s

def acc (p : Path) (Λ s : ℝ) :=
  accelU (p.x s) (p.y s) (p.U s) (p.V s) Λ (p.dust Λ s) (p.E s) (p.B s)
def vert (p : Path) (Λ s : ℝ) :=
  accelV (p.y s) (p.U s) (p.V s) Λ (p.dust Λ s) (p.E s) (p.B s)

structure On (p : Path) (N Λ s : ℝ) : Prop where
  lapse : 0 < N
  ah : 0 < p.a s
  bh : 0 < p.b s
  ha : HasDerivAt p.a (N*p.U s*p.a s) s
  hb : HasDerivAt p.b (N*p.V s*p.b s) s
  hu : HasDerivAt p.U (N*p.acc Λ s) s
  hv : HasDerivAt p.V (N*p.vert Λ s) s
  he : HasDerivAt p.E (N*de (p.U s) (p.y s) (p.E s) (p.B s)) s
  hm : HasDerivAt p.B (N*db (p.U s) (p.y s) (p.E s) (p.B s)) s

variable {p : Path} {N Λ s : ℝ} (h : p.On N Λ s)

theorem constraint (p : Path) (Λ s : ℝ) :
    error (p.x s) (p.y s) (p.U s) (p.V s) Λ (p.dust Λ s) (p.E s) (p.B s) = 0 := by
  unfold error dust light
  ring

include h

theorem dx : HasDerivAt p.x (N*(-p.U s)*(p.x s)) s := by
  have ha := h.ah
  convert (hasDerivAt_const s (1:ℝ)).div h.ha ha.ne' using 1
  unfold x
  field_simp
  ring

theorem dy : HasDerivAt p.y (N*(p.V s-2*p.U s)*p.y s) s := by
  have ha := h.ah
  convert h.hb.div (h.ha.pow 2) (pow_ne_zero _ ha.ne') using 1
  unfold y Y twist
  norm_num
  field_simp

theorem maxwell :
    let m := d (p.U s) (p.V s) (p.y s) (H p.b s)
    m (p.E s) (p.B s) (D N p.E s) (D N p.B s) = 0 ∧
      m (p.B s) (-p.E s) (D N p.B s) (-D N p.E s) = 0 := by
  apply (source_free _ _ _ _ _ _ _ _).2
  rw [D,D,h.he.deriv,h.hm.deriv,mul_div_cancel_left₀ _ h.lapse.ne',
    mul_div_cancel_left₀ _ h.lapse.ne']
  exact ⟨rfl,rfl⟩

theorem einstein :
    ric (p.U s) (p.V s) (p.y s) (H p.b s) (D N p.U s) (D N p.V s)
      (D N p.y s) (D N (H p.b) s) =
        sourceRicci Λ (p.dust Λ s) (p.E s) (p.B s) := by
  have rel : H p.b s * p.y s = 2 * (p.x s)^2 := by
    have ha := h.ah
    have hb := h.bh
    unfold H y Y twist x
    field_simp
  apply (field_equations _ _ _ _ _ _ _ _ _ _ _ _ _ rel).2
  rw [D,D,h.hu.deriv,h.hv.deriv,mul_div_cancel_left₀ _ h.lapse.ne',
    mul_div_cancel_left₀ _ h.lapse.ne']
  exact ⟨constraint _ _ _,rfl,rfl⟩

end Path

end SymmetryOrder.Directional.Berger.Matter
