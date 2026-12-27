import SymmetryOrder.Rate.QuantumShape
import SymmetryOrder.Rate.Observables
import SymmetryOrder.Directional.Shear

noncomputable section

namespace SymmetryOrder.Directional.Filtered

open Prediction Rate
open Axes (Six)

/-!
# Polarization in the filtered state

The probe state can be nontracial and the filter may fail to commute
with any of the measured operators. Only real scalar combinations of
self-adjoint operators are formed.
-/

variable {A : Type*} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]
    (ω : State A) (B : A)

def raw (u : A) := ω.ev (star u * u) / weight ω B

theorem scale (a : ℝ) (u : A) : raw ω B (a • u) = a^2 * raw ω B u := by
  rw [raw,star_smul,star_trivial,smul_mul_assoc,mul_smul_comm,smul_smul,scale_square,raw]
  ring

omit [Algebra ℝ A] [StarModule ℝ A] in
theorem two (u v : A) :
    raw ω B (u+v) + raw ω B (u-v) = 2*raw ω B u + 2*raw ω B v := by
  simp only [raw,star_add,star_sub,add_mul,sub_mul,mul_add,mul_sub,map_add,map_sub]
  ring

omit [Algebra ℝ A] [StarModule ℝ A] in
theorem three (u v w : A) :
    raw ω B (u+v+w) = raw ω B (u+v)+raw ω B (v+w)+raw ω B (w+u)-
      raw ω B u-raw ω B v-raw ω B w := by
  simp only [raw,star_add,add_mul,mul_add,map_add]
  ring

theorem quadratic (a b : ℝ) (u v : A) :
    raw ω B (a • u + b • v) =
      (a^2-a*b) * raw ω B u + (b^2-a*b) * raw ω B v + a*b * raw ω B (u+v) := by
  have he : star (a • u + b • v) * (a • u + b • v) =
      (a^2-a*b) • (star u*u) + (b^2-a*b) • (star v*v) + (a*b) • (star (u+v)*(u+v)) := by
    simp only [star_add,star_smul,star_trivial,add_mul,mul_add,
      smul_mul_assoc,mul_smul_comm]
    module
  unfold raw
  rw [he,map_add,map_add,scale_square,scale_square,scale_square]
  ring

theorem avg (a b : ℝ) (u v : selfAdjoint A) :
    moment ω B (a • u + b • v) =
      (a^2-a*b)*moment ω B u+(b^2-a*b)*moment ω B v+a*b*moment ω B (u+v) := by
  change raw ω B ((a • (u:A)+b • (v:A))*B) = _ + a*b * raw ω B (((u:A)+v)*B)
  rw [add_mul,smul_mul_assoc,smul_mul_assoc,add_mul,quadratic]
  rfl

theorem opposite (u v : selfAdjoint A) (r : ℝ) :
    moment ω B (u + r • v) + moment ω B (u - r • v) =
      2*moment ω B u + 2*r^2*moment ω B v := by
  change raw ω B (((u:A)+r • (v:A))*B) + raw ω B (((u:A)-r • (v:A))*B) = _
  rw [add_mul,sub_mul,smul_mul_assoc,two,scale,mul_assoc]
  rfl

omit [Algebra ℝ A] [StarModule ℝ A] in
theorem threefold (x y z : selfAdjoint A) :
    moment ω B (x+y+z) = moment ω B (x+y)+moment ω B (y+z)+moment ω B (z+x)-
      moment ω B x-moment ω B y-moment ω B z := by
  simpa only [moment,AddSubgroup.coe_add,add_mul,raw] using
    three ω B ((x:A)*B) ((y:A)*B) ((z:A)*B)

end SymmetryOrder.Directional.Filtered
