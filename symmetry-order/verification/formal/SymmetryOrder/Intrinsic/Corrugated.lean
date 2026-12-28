import SymmetryOrder.Intrinsic.Triaxial
import SymmetryOrder.Kasner.Foliation
import Mathlib.MeasureTheory.Function.JacobianOneDim

noncomputable section

open Set MeasureTheory Real
open scoped ENNReal

namespace SymmetryOrder.Intrinsic.Torus

open Kasner Kasner.Graph

/-!
# Resolving the earlier pair of scans

No spatial homogeneity or integrability of the nonnegative test
function is required in the change of variables. The explicit
Jacobian accounts for nonuniform spacing of the corrugated leaves.
-/

def band := Icc (0:ℝ) (2*π)
def jacobian (x v : ℝ) := 1+(sin v/2)*sin x

theorem image (x : ℝ) : MonotoneOn (Graph.lift x) band ∧ Graph.lift x '' band = band := by
  have c : ContinuousOn (Graph.lift x) band :=
    (continuous_iff_continuousAt.mpr fun v => (dv x v).1.continuousAt).continuousOn
  have m : StrictMonoOn (Graph.lift x) band := by
    apply strictMonoOn_of_deriv_pos (convex_Icc _ _) c
    intro v _
    rw [(dv x v).1.deriv]
    linarith only [(dv x v).2]
  refine ⟨m.monotoneOn,Subset.antisymm ?_ ?_⟩
  · rintro _ ⟨v,hv,rfl⟩
    have e : 0 ≤ 2*π := by positivity
    have l := m.monotoneOn (left_mem_Icc.mpr e) hv hv.1
    have r := m.monotoneOn hv (right_mem_Icc.mpr e) hv.2
    simpa [band,Graph.lift,start,last] using And.intro l r
  intro z hz
  obtain ⟨v,⟨a,b⟩,_⟩ := Graph.covers x z hz
  exact ⟨v,a,b⟩

theorem along (x : ℝ) (g : ℝ → ℝ≥0∞) :
    (∫⁻ v in band, ENNReal.ofReal (jacobian x v) * g (Graph.lift x v)) =
      ∫⁻ z in band, g z := by
  obtain ⟨m,e⟩ := image x
  have a : ∀ v ∈ band, HasDerivWithinAt (Graph.lift x) (jacobian x v) band v :=
    fun v _ => (dv x v).1.hasDerivWithinAt
  have f := lintegral_image_eq_lintegral_deriv_mul_of_monotoneOn measurableSet_Icc a m g
  unfold band at e
  rw [e] at f
  exact f.symm

abbrev Test := ℝ → ℝ → ℝ → ℝ≥0∞

def flat (g : Test) :=
  ∫⁻ x in band, ∫⁻ y in band, ∫⁻ z in band, g x y z

def corrugated (g : Test) :=
  ∫⁻ x in band, ∫⁻ y in band, ∫⁻ v in band,
    ENNReal.ofReal (jacobian x v) * g x y (Graph.lift x v)

theorem every (g : Test) : corrugated g = flat g := by
  unfold corrugated flat
  simp_rw [along]

theorem homogeneous (t d : ℝ) (ht : 0 < t) :
    flat (fun _ _ _ => ENNReal.ofReal (t*d)) = ENNReal.ofReal ((2*π)^3*t*d) := by
  have h : volume band = ENNReal.ofReal (2*π) := by rw [band,Real.volume_Icc,sub_zero]
  have u : 0 < 2*π := by positivity
  rw [flat,setLIntegral_const,setLIntegral_const,setLIntegral_const,h,
    ENNReal.ofReal_mul (by positivity : 0 ≤ (2*π)^3*t),
    ENNReal.ofReal_mul (by positivity : 0 ≤ (2*π)^3),ENNReal.ofReal_mul ht.le,
    ENNReal.ofReal_pow u.le]
  ring

theorem matched (P : Powers) (G k : ℝ) {t : ℝ} (ht : 0 < t) :
    let g : Test := fun _ _ _ => ENNReal.ofReal (t*density G k (gauss 0 (rates P t)))
    corrugated g = flat g ∧ flat g = ENNReal.ofReal (mass G k t (amplitude P)) := by
  exact ⟨every _,(homogeneous _ _ ht).trans (congrArg ENNReal.ofReal (law P G k t))⟩

end SymmetryOrder.Intrinsic.Torus
