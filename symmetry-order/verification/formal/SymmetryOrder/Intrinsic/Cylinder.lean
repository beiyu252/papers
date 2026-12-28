import SymmetryOrder.Intrinsic.Einstein
import Mathlib.MeasureTheory.Measure.Lebesgue.Basic

noncomputable section

open Set MeasureTheory Real
open scoped ENNReal

namespace SymmetryOrder.Intrinsic.Spherical

open Directional.Berger Index
open Directional.Axes (Six)

/-!
# Static products of a line with a round two-sphere

Axial length and areal radius are constant. The diagonal source
saturates the dominant energy inequality in the axial direction.
Flux components vanish. The angular volume per unit length is 4πR².
-/

def cylinder (R c : ℝ) : Jet :=
  ⟨⟨0,0,0,0,c⟩,1/R^2,0,0,0,0,0,0,0,0⟩

theorem field (R c : ℝ) :
    (cylinder R c).einstein = Jet.block (1/R^2) 0 0 (-(1/R^2)) 0 ∧
    (cylinder R c).speeds = 0 ∧
    gauss (cylinder R c).spatial (cylinder R c).speeds = diagonal (1/R^2) 0 0 := by
  rw [Jet.tensor,Jet.gauss_eq]
  simp [cylinder,Jet.speeds,Jet.timeSphere,Jet.round,Jet.radial,Jet.cross,
    Jet.momentum,Jet.transport]
  funext i
  fin_cases i <;> simp [diagonal]

theorem source {R : ℝ} (hr : 0 < R) (c : ℝ) :
    let T' := (cylinder R c).einstein
    0 < T' T T ∧ |T' X X| ≤ T' T T ∧ |T' Y Y| ≤ T' T T ∧ |T' Z Z| ≤ T' T T ∧
      T' T X = 0 ∧ T' T Y = 0 ∧ T' T Z = 0 := by
  rw [(field R c).1]
  have h : 0 < 1/R^2 := by positivity
  simp only [Jet.block,abs_neg,abs_of_pos h,abs_zero]
  exact ⟨h,le_rfl,h.le,h.le,by trivial,by trivial,by trivial⟩

def lineCost (G k R : ℝ) := 4*π*R^2*density G k (diagonal (1/R^2) 0 0)

theorem cost {R G k : ℝ} (hr : 0 < R) (hg : 0 < G) (hk : 0 ≤ k) :
    0 < lineCost G k R := by
  have e : diagonal (1/R^2) 0 0 ≠ 0 := by
    intro h
    have a := congrFun h 0
    change 1/R^2 = 0 at a
    exact (by positivity : 0 < 1/R^2).ne a.symm
  exact mul_pos (by positivity) (positive hg hk e)

theorem divergent {R G k : ℝ} (hr : 0 < R) (hg : 0 < G) (hk : 0 ≤ k)
    {d : Register ℝ} (h : Cells volume d) :
    d (fun _ => ENNReal.ofReal (lineCost G k R)) = ⊤ := by
  have a := ENNReal.ofReal_pos.mpr (cost hr hg hk)
  rw [cell_law h measurable_const,total_const,Real.volume_univ,ENNReal.mul_top a.ne']

theorem flat {X : Type*} [MeasurableSpace X] (μ : Measure X) {d : Register X}
    (h : Cells μ d) {G k : ℝ} (hg : 0 < G) (hk : 0 ≤ k) :
    d (fun _ => ENNReal.ofReal (density G k (gauss 0 0))) = 0 := by
  have z : gauss 0 0 = 0 := by
    funext i
    fin_cases i <;> simp [gauss,Directional.Axes.cof]
  rw [cell_law h measurable_const,total_const,z,(zero hg hk _).mpr rfl,
    ENNReal.ofReal_zero,zero_mul]

end SymmetryOrder.Intrinsic.Spherical
