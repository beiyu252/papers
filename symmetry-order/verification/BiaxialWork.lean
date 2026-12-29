import BiaxialField

/-!
# Work and its proper-time derivative in the shearing family

The measured force, the earlier terminal signal and the material
line are independent inputs. The derivative is evaluated at the
common state. Both the load and the shear term contribute.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false

namespace Calibration
open Real Moving

open Force
namespace Biaxial.Mix
variable (K : Mix) {d : Drive} (A : Trial d)

def radicand (u : ℝ) := (K.mass u)^2+4/5*(K.excess u)^2
def value (u : ℝ) := √(K.radicand u)

theorem earlier {u : ℝ} (h : 0 < u) {F : Needle} (p : F.Test) (q : Scale.doubles F)
    (s : ℝ) (B : Band) (i : Fin 2) (n j : ℕ) {W : ℝ} :
    (K.cell h).reads F W ↔ W =
      √((Network.estimate (K.band A h).b (K.band A h).g (A.measure s B i n j))^2 +
        4/5*(K.excess u)^2) := by
  rw [A.law p q (K.normal A h) s B i n j,K.deviation h]

include A in
theorem actual {u : ℝ} (h : 0 < u) {F : Needle} (p : F.Test) (q : Scale.doubles F)
    {W : ℝ} : (K.cell h).reads F W ↔ W = K.value u := by
  rw [K.earlier A h p q 1 (K.band A one_pos) 0 0 0,
    ← A.transports 1 u _ _ 0 0 0,K.loaded A h]
  rfl

theorem pressure_work (u : ℝ) (h : 0 < u) :
    D K.mass u = -(2*H u*K.P A u)*K.V u := by
  rw [D,(K.derivative h).deriv,(K.measured A h).2,H,clock]
  have a := K.vol h
  field_simp
  ring

theorem displacement : K.excess 1 = -2/9 := by
  rw [excess,X,Z,K.initial.1,K.initial.2]
  norm_num

theorem initial_change : HasDerivAt K.excess (2*(3*K.l+1)/9) 1 := by
  have a := ((K.slope_rate 1).const_mul 2).div
    ((hasDerivAt_id' (1:ℝ)).const_mul 9) (by norm_num)
  have b := ((K.length_rate 1).const_mul 4).div
    ((Biaxial.transverse 1).const_mul 9) (by norm_num [width])
  convert a.sub b using 1
  rw [K.initial.1,K.initial.2,width]
  ring

theorem first : K.radicand 1 = 112/135 := by
  rw [radicand,K.tuned,K.displacement]
  norm_num

theorem rate :
    HasDerivAt K.radicand (32*(9*K.l-7)/135) 1 := by
  convert ((K.derivative one_pos).pow 2).add
    ((K.initial_change.pow 2).const_mul (4/5)) using 1
  rw [K.variation,K.tuned,K.displacement]
  norm_num
  ring

theorem still_positive : 0 < K.value 1 := by
  rw [value,K.first]
  positivity

theorem slope_work :
    D K.value 1 = 16*(9*K.l-7)/(405*K.value 1) := by
  have h : K.radicand 1 ≠ 0 := K.first.trans_ne (by norm_num)
  unfold value
  rw [D,(K.rate.sqrt h).deriv,clock]
  ring

end Biaxial.Mix

end Calibration
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Calibration.Biaxial.Mix.earlier
#print axioms SymmetryOrder.Controller.Calibration.Biaxial.Mix.actual
#print axioms SymmetryOrder.Controller.Calibration.Biaxial.Mix.pressure_work
#print axioms SymmetryOrder.Controller.Calibration.Biaxial.Mix.displacement
#print axioms SymmetryOrder.Controller.Calibration.Biaxial.Mix.initial_change
#print axioms SymmetryOrder.Controller.Calibration.Biaxial.Mix.first
#print axioms SymmetryOrder.Controller.Calibration.Biaxial.Mix.rate
#print axioms SymmetryOrder.Controller.Calibration.Biaxial.Mix.still_positive
#print axioms SymmetryOrder.Controller.Calibration.Biaxial.Mix.slope_work
