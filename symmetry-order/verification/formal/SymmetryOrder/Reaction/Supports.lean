import SymmetryOrder.Reaction.Matter
import SymmetryOrder.Intrinsic.Cylinder

noncomputable section

open Real Set

namespace SymmetryOrder.Reaction.Support

open Material Intrinsic.Spherical

/-!
# A coherent source with two different virtual deformations

Units have 8πG = 1. Each unit segment has area 4π. The continuous
spin medium supplies the same reference values on both geometries.
The constitutive derivatives below are independent of the pressure
multiplier used in the stellar example.
-/

def D : Medium := ⟨1/(4*π),2*π,1,0,by positivity,by positivity,by norm_num⟩
def cell (x : ℝ) := Cell.scaled (4*π*x) D.device

theorem values : D.device = axis 1 (1/2) ∧ cell 1 = D.atom := by
  have p : 0 < π := pi_pos
  have v : D.device = axis 1 (1/2) := by
    unfold Medium.device D
    dsimp
    congr 1 <;> field_simp <;> ring
  refine ⟨v,?_⟩
  rw [cell,v]
  simp [D,Medium.atom,axis,Cell.scaled]
  constructor <;> ring

theorem source (t : ℝ) :
    D.device.mean (D.live t) = 1 ∧ D.device.dispersion (D.live t) = 1/4 ∧
    HasDerivAt D.live (turn (cell 1).v (D.live t)) t ∧ deriv D.live t ≠ 0 ∧
    (D.test t).I = 1/2 := by
  have g : HasDerivAt D.live (turn (0,0,D.μ) (D.live t)) t := by
    simpa only [mul_one] using D.evolution (hasDerivAt_id' t)
  rw [values.2]
  refine ⟨?_,?_,g,(D.active (hasDerivAt_id' t) one_pos (by norm_num [D])).1,?_⟩
  · rw [values.1,Medium.live,spin_mean]
    norm_num [D]
  · rw [values.1,Medium.live,spin_noise]
    norm_num [D]
  rw [D.index]
  norm_num [D]

def axial (t L _A : ℝ) := (cell L).mean (D.live t)
def vacuum (t L A : ℝ) := (cell (L*A)).mean (D.live t)

theorem virtual (t : ℝ) :
    axial t 1 1 = 4*π ∧ vacuum t 1 1 = 4*π ∧
    HasDerivAt (fun x => axial t x 1) (4*π) 1 ∧
    HasDerivAt (axial t 1) 0 1 ∧
    HasDerivAt (fun x => vacuum t x 1) (4*π) 1 ∧
    HasDerivAt (vacuum t 1) (4*π) 1 := by
  have h : HasDerivAt (fun x => 4*π*x) (4*π) 1 := by
    simpa only [mul_one] using (hasDerivAt_id' (1:ℝ)).const_mul (4*π)
  unfold axial vacuum cell
  simp only [Cell.scale_mean,(source t).1,mul_one,one_mul]
  exact ⟨trivial,trivial,h,hasDerivAt_const _ _,h,h⟩

theorem string (t j : ℝ) :
    let ρ := D.device.mean (D.live t)
    let p := -deriv (fun L => axial t L 1) 1 / (4*π)
    let q := -deriv (axial t 1) 1 / (4*π)
    (cylinder 1 j).einstein = Jet.block ρ 0 0 p q ∧
      p = -ρ ∧ q = 0 ∧ 0 < ρ := by
  have h := virtual t
  dsimp only
  rw [(field _ _).1,(source t).1,h.2.2.1.deriv,h.2.2.2.1.deriv]
  have p : -(4*π)/(4*π) = -1 := by field_simp
  norm_num [p]

theorem cancel (t : ℝ) :
    let ρ := D.device.mean (D.live t)
    let p := -deriv (fun L => vacuum t L 1) 1 / (4*π)
    let q := -deriv (vacuum t 1) 1 / (4*π)
    let Λ : ℝ := -1
    p = -ρ ∧ q = -ρ ∧
    Cell.einstein 0 0 = Kasner.Frame.diag (ρ+Λ) (p-Λ) (q-Λ) (q-Λ) := by
  have h := virtual t
  dsimp only
  rw [Cell.components,(source t).1,h.2.2.2.2.1.deriv,h.2.2.2.2.2.deriv]
  have a : -(4*π)/(4*π) = -1 := by field_simp
  norm_num [a,Cell.theta,Cell.pair,sq_components]

end SymmetryOrder.Reaction.Support
