import SymmetryOrder.Intrinsic.Spectral

noncomputable section

open Real

namespace SymmetryOrder.Intrinsic.Operator

open Directional Prediction Series
open Directional.Axes (Six)
open Directional.Filtered (trace idOp)

/-!
# Exact classical limit on every sharp field
-/

variable {A : Type*} [CStarAlgebra A]

theorem unit_square (x : ℝ) : (x • (1:A))^2 = x^2 • (1:A) := by
  rw [pow_two,smul_mul_assoc,mul_smul_comm,one_mul,smul_smul,pow_two]

theorem sharp_power (Z : Six ℝ) :
    power (sharp Z : Six (selfAdjoint A)) = ((trace3 Z)^2+spread Z) • (1:A) := by
  have e := Intrinsic.scalar Z 0
  rw [add_zero] at e
  simp only [power,sharp_wires]
  change (1/6:ℝ) • (∑ j, (biased Z 0 j • (1:A))^2) = _
  simp_rw [unit_square]
  rw [← Finset.sum_smul,smul_smul,← e,Axes.square]
  congr 1
  ring

theorem sharp_load (k : ℝ) (Z : Six ℝ) :
    load k (sharp Z : Six (selfAdjoint A)) =
      ((k+|trace3 Z|)^2+spread Z) • (1:A) := by
  rw [load,sharp_power,sharp_trace]
  change _ + (_ + (2*k) • root ((trace3 Z • (1:A))^2)) = _
  rw [unit_square,Series.scalar,sqrt_sq_eq_abs,smul_smul,← add_smul,← add_smul]
  congr 1
  rw [add_sq k,sq_abs]
  ring

theorem agreement (ω : State A) (G k : ℝ) (C H : Six ℝ) :
    density ω G k (curvature (sharp C) (sharp H)) = Intrinsic.density G k (gauss C H) := by
  rw [reduces,density,voltage,sharp_load,Series.scalar,constant]
  rfl

end SymmetryOrder.Intrinsic.Operator
