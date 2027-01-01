import Unified.Radiation
import Mathlib.Analysis.Calculus.Deriv.Inv

/-! Flat FLRW with zero cosmological constant and radiation. The Einstein
coupling κ is 8πG in units with light speed one. The independent background
equations are checked directly, in conformal time. -/
noncomputable section
namespace Unified.Radiation
open Set

def rho (κ t : ℝ) := 3/(κ * scale t ^ 4)
def pressure (κ t : ℝ) := 1/(κ * scale t ^ 4)

theorem background {κ t : ℝ} (hk : 0 < κ) (ht : t ∈ Icc 0 last) :
    HasDerivAt scale 1 t ∧ HasDerivAt (deriv scale) 0 t ∧
    0 < rho κ t ∧ pressure κ t = rho κ t/3 ∧
    3*(deriv scale t / scale t)^2 = κ*scale t^2*rho κ t ∧
    2*deriv (deriv scale) t/scale t - (deriv scale t/scale t)^2 =
      -κ*scale t^2*pressure κ t ∧
    HasDerivAt (rho κ) (-3*(deriv scale t / scale t)*(rho κ t+pressure κ t)) t := by
  have da (x : ℝ) : HasDerivAt scale 1 x := (hasDerivAt_id' x).const_add 1
  have e : deriv scale = fun _ => 1 := funext fun x => (da x).deriv
  have eb : HasDerivAt (deriv scale) 0 t := by rw [e]; exact hasDerivAt_const _ _
  have hs := scale_pos t ht
  have he : κ*scale t^4 ≠ 0 := by positivity
  refine ⟨da t,eb,by unfold rho; positivity,?_,?_,?_,?_⟩
  · unfold pressure rho
    ring
  · rw [(da t).deriv,rho]
    field_simp
  · rw [eb.deriv,(da t).deriv,pressure]
    field_simp
    ring
  · rw [(da t).deriv]
    convert (hasDerivAt_const t (3:ℝ)).div (((da t).pow 4).const_mul κ) he using 1
    simp only [rho,pressure,Pi.pow_apply]
    field_simp
    ring

end Unified.Radiation
