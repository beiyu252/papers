import SymmetryOrder.Directional.MatterTransport
import SymmetryOrder.Directional.Cusp

noncomputable section

open Real Set Filter Topology
open scoped Interval ENNReal

namespace SymmetryOrder.Directional.Berger.Output

open Hopf

/-!
# Rate of the signed whole-space reading

A scan contributes twice the signed value at maximal area before
taking its absolute value. Allow any lapse and shear.
-/

def factor (G : ℝ) (a b : ℝ → ℝ) (s : ℝ) := peak (a s) (b s)^3/G

def signed (G : ℝ) (a b U V : ℝ → ℝ) (s : ℝ) :=
  factor G a b s * mixed a b U V s

def reading (G : ℝ) (a b U V : ℝ → ℝ) (s : ℝ) :=
  energy G (a s) (b s) (U s) (V s)

def power (y U V Λ L W : ℝ) :=
  U*(Λ-W)+(V-U)*(3/2*psi y U V+3*y^2-L/2)

variable {G s n : ℝ} {a b U V : ℝ → ℝ}

theorem positive (hg : 0 < G) (ha : 0 < a s) (hb : 0 < b s) :
    0 < factor G a b s := by
  unfold factor peak
  positivity

theorem absolute (hg : 0 < G) (a b U V : ℝ → ℝ) :
    reading G a b U V = fun s => |signed G a b U V s| := by
  funext s
  rw [signed,abs_mul,abs_of_nonneg (by unfold factor peak; positivity : 0 ≤ factor G a b s)]
  rfl

theorem area (G : ℝ) (ha : 0 < a s) (hb : 0 < b s)
    (da : HasDerivAt a (n*U s*a s) s) (db : HasDerivAt b (n*V s*b s) s) :
    HasDerivAt (factor G a b) (n*(3/2*(U s+V s))*factor G a b s) s := by
  have h : 0 < π*a s*b s/2 := by positivity
  have d := (((da.const_mul π).fun_mul db).div_const 2).sqrt h.ne'
  have q : 0 < √(π*a s*b s/2) := sqrt_pos.mpr h
  have e : HasDerivAt (fun t => peak (a t) (b t))
      (n*(U s+V s)/2*peak (a s) (b s)) s := by
    convert d using 1
    unfold peak
    rw [eq_div_iff (by positivity : 2*√(π*a s*b s/2) ≠ 0)]
    linear_combination n*(U s+V s) * sq_sqrt h.le
  convert (e.fun_pow 3).div_const G using 1
  norm_num [factor]
  ring

theorem identity (y U V Λ L W : ℝ) :
    3/2*(U+V)*psi y U V + U*(Λ-3*psi y U V)+Matter.drive U V y L W =
    power y U V Λ L W := by
  unfold power Matter.drive
  ring

theorem general (G Λ L W : ℝ) (ha : 0 < a s) (hb : 0 < b s)
    (da : HasDerivAt a (n*U s*a s) s) (db : HasDerivAt b (n*V s*b s) s)
    (h : HasDerivAt (mixed a b U V)
      (n*(U s*(Λ-3*mixed a b U V s)+Matter.drive (U s) (V s) (Y a b s) L W)) s) :
    HasDerivAt (signed G a b U V)
      (n*factor G a b s*power (Y a b s) (U s) (V s) Λ L W) s := by
  convert (area G ha hb da db).fun_mul h using 1
  rw [← identity,mixed]
  ring

theorem coupled (G : ℝ) {p : Matter.Path} {N : ℝ → ℝ} {Λ : ℝ} (h : p.On (N s) Λ s) :
    HasDerivAt (signed G p.a p.b p.U p.V)
      (N s*factor G p.a p.b s*power (p.y s) (p.U s) (p.V s) Λ (p.dust Λ s) (p.light s)) s :=
  general _ _ _ _ h.ah h.bh h.ha h.hb (Matter.Path.rate h)

theorem vacuum (G : ℝ) (h : At a b U V n 0 s) :
    HasDerivAt (signed G a b U V)
      (n*factor G a b s*power (Y a b s) (U s) (V s) 0 0 0) s := by
  apply general G 0 0 0 h.horizontal h.vertical h.ha h.hb
  convert Berger.rate (N := fun _ => n) h using 1
  unfold Matter.drive
  ring

end SymmetryOrder.Directional.Berger.Output
