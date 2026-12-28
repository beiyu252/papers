import SymmetryOrder.Intrinsic.Nonlinear
import SymmetryOrder.Intrinsic.Cells

noncomputable section

open Real Set MeasureTheory
open scoped ENNReal

namespace SymmetryOrder.Intrinsic

open Directional Directional.Axes

/-!
# Explicit directional formulae on homogeneous cells

The principal basis applies to the rate at the event. The spatial
curvature need not be diagonal in that basis. The off-diagonal
terms are retained. Volume is assigned in a comoving cell.
-/

def diagonal (x y z : ℝ) := pack x y z 0 0 0

def amount (G k V : ℝ) (C H : Six ℝ) := V * density G k (gauss C H)

theorem principal (C : Six ℝ) (x y z : ℝ) :
    gauss C (diagonal x y z) =
      pack (C 0+y*z) (C 1+z*x) (C 2+x*y) (C 3) (C 4) (C 5) := by
  funext j
  fin_cases j <;> simp [diagonal,gauss,cof]

theorem pairwise (x y z d e f : ℝ) :
    spread (pack x y z d e f) =
      (2/5)*((x-y)^2+(y-z)^2+(z-x)^2) + (12/5)*(d^2+e^2+f^2) := by
  simp [spread,Directional.Axes.frobenius,shear,theta]
  ring

theorem pair_signal (G k V : ℝ) (C : Six ℝ) (x y z : ℝ) :
    let u := C 0 + y*z
    let v := C 1 + z*x
    let w := C 2 + x*y
    amount G k V C (diagonal x y z) = V * charge G k (u+v+w)
      ((2/5)*((u-v)^2+(v-w)^2+(w-u)^2) + (12/5)*((C 3)^2+(C 4)^2+(C 5)^2)) := by
  rw [amount,principal,density,pairwise]
  rfl

theorem constant_field {X : Type*} [MeasurableSpace X] (μ : Measure X)
    {V : ℝ} (v : μ univ = ENNReal.ofReal V) (hv : 0 ≤ V)
    (G k : ℝ) (C H : Six ℝ) :
    bulk μ (fun _ => ENNReal.ofReal (density G k (gauss C H))) =
    ENNReal.ofReal (amount G k V C H) := by
  rw [total_const,v,amount,ENNReal.ofReal_mul hv,mul_comm]

def spatialLaw (G k V₀ N a b c da db dc : ℝ) (C : Six ℝ) :=
  amount G k (V₀*a*b*c) C (diagonal (da/(N*a)) (db/(N*b)) (dc/(N*c)))

theorem isotropic_mass {k : ℝ} (hk : 0 ≤ k) (G V u : ℝ) :
    V * density G k (diagonal u u u) = V * |3*u| / (8*π*G) := by
  have p : spread (diagonal u u u) = 0 := by simp [diagonal,pairwise]
  rw [density,p,charge,isotropic _ hk]
  change V * (|u+u+u| / _) = _
  rw [show u+u+u = 3*u by ring,mul_div_assoc]

theorem friedmann {k a N : ℝ} (hk : 0 ≤ k) (ha : 0 < a) (hn : 0 < N)
    (G V₀ K da : ℝ) :
    spatialLaw G k V₀ N a a a da da da
      (diagonal (K/a^2) (K/a^2) (K/a^2)) =
      3*V₀*a*|K+(da/N)^2|/(8*π*G) := by
  have g (b x : ℝ) : gauss (diagonal b b b) (diagonal x x x) =
      diagonal (b+x^2) (b+x^2) (b+x^2) := by rw [principal]; simp [diagonal,pow_two]
  rw [spatialLaw,amount,g,isotropic_mass hk,show K/a^2+(da/(N*a))^2 = (K+(da/N)^2)/a^2 by
    field_simp,abs_mul,abs_div,abs_of_pos (sq_pos_of_pos ha),abs_of_pos (by norm_num : (0:ℝ)<3)]
  congr 1
  field_simp

end SymmetryOrder.Intrinsic
