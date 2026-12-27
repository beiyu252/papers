import SymmetryOrder.Directional.HopfMetric

noncomputable section

open Real Filter Set Topology
open scoped ENNReal

namespace SymmetryOrder.Directional.Hopf

open Rate Rate.Directions

/-!
# Spatial structure coefficients in the Hopf chart

η = φ+ψ. In the input coframe dχ, α, β one has
dη = 2β − tilt α, dα = tilt dχ ∧ α, dβ = −2 dχ ∧ α.
The exterior derivatives are evaluated on an arbitrary pair of
vectors. This fixes the round bracket normalization in the Ricci test.
-/

theorem phase {x : ℝ} (hx : sin x*cos x ≠ 0) (u v : ℝ) :
    u+v = 2*ver x u v - tilt x*hor x u v := by
  unfold ver tilt hor
  rw [← mul_assoc (_ / _),div_mul_cancel₀ _ hx]
  linear_combination -(u+v)*sin_sq_add_cos_sq x

theorem alpha {x : ℝ} (hx : sin x*cos x ≠ 0) (u v : ℝ) :
    HasDerivAt (fun z => hor z u v) (tilt x * hor x u v) x := by
  rw [hor,tilt,← mul_assoc (_ / _),div_mul_cancel₀ _ hx]
  exact horizontal _ _ _

def one (η a b : ℝ) := cos η*a + sin η*b
def two (η a b : ℝ) := -sin η*a + cos η*b

theorem norm (η a b : ℝ) : one η a b^2 + two η a b^2 = a^2+b^2 := by
  unfold one two
  linear_combination (a^2+b^2)*sin_sq_add_cos_sq η

theorem structure_equations (η d x y z u v w : ℝ) :
    let da := d*(x*v-u*y)
    let dz := -2*(x*v-u*y)
    let p := 2*z-d*y
    let q := 2*w-d*v
    (-sin η) * (p*u-q*x) + cos η * (p*v-q*y) + sin η * da =
      -2*(two η x y*w-two η u v*z) ∧
    -cos η * (p*u-q*x) - sin η * (p*v-q*y) + cos η * da =
      -2*(z*one η u v-w*one η x y) ∧
    dz = -2*(one η x y*two η u v - one η u v*two η x y) := by
  dsimp only [one,two]
  refine ⟨by ring,by ring,?_⟩
  linear_combination 2*(x*v-u*y)*sin_sq_add_cos_sq η

end SymmetryOrder.Directional.Hopf
