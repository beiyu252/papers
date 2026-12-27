import SymmetryOrder.Directional.Cofactor
import SymmetryOrder.Rate.Rigid
import Mathlib.Analysis.SpecialFunctions.Log.Deriv

noncomputable section

open Real

namespace SymmetryOrder.Directional.Axes

open Rate.Directions

/-!
# Logarithmic rates from marked lengths

Rods and the comparison frame are frozen during differentiation.
The lapse is measured at the event. No restriction is imposed on its
time dependence.
-/

variable {X V : Type*} [MeasurableSpace X] [AddCommGroup V] [Module ℝ V]

def tensor (R : ℝ) (b : V → V → ℝ) (u v n : V) : Six ℝ :=
  pack (R*b u u) (R*b v v) (R*b n n) (R*b u v) (R*b v n) (R*b n u)

def atRod (r : Rods X V) (t : ℝ) (x : X) (n : V) :=
  tensor (r.screen t).R (r.pace t x) (r.v (r.space t) x) (r.w (r.space t) x) n

theorem restrict (r : Rods X V) (h : r.Local) (t : ℝ) (x : X) (n : V) :
    plane (atRod r t x n) = (r.screen t).Y x := by
  rw [h.clock]
  simp only [plane,atRod,tensor,p0,p1,p3,Rods.rates,form,
    Prod.smul_mk,smul_eq_mul]
  ext <;> simp <;> ring

theorem fixed (r : Rods X V) (h : r.room.fixed) (t : ℝ) (x : X) (n : V) :
    atRod r t x n = 0 := by
  have e : r.space = fun _ => r.space t := funext fun u => r.field h u t
  have he (v w : V) : r.pace t x v w = 0 := by rw [Rods.pace,e]; simp
  funext i
  fin_cases i <;> simp [atRod,tensor,he]

def vector (u v n : V) (a b c : ℝ) := a • u + b • v + c • n

theorem combine (r : Rods X V) (x : X) (u v n : V) (a b c t : ℝ) :
    let m := r.space t 0 x
    let d := vector u v n a b c
    m d d = a^2 * m u u + b^2 * m v v + c^2 * m n n +
      (2*a*b) * m u v + (2*b*c) * m v n + (2*c*a) * m n u := by
  have h (y z : V) : r.space t 0 x y z = r.space t 0 x z y := (r.room.g t 0 x).symm _ _
  simp only [vector,map_add,map_smul,LinearMap.add_apply,LinearMap.smul_apply,
    smul_eq_mul,h v u,h n v,h u n]
  ring

theorem ray_rate (r : Rods X V) (t : ℝ) (x : X)
    (reg : ∀ y z, DifferentiableAt ℝ (fun s => r.space s 0 x y z) t)
    (u v n : V) (a b c : ℝ) :
    let d := vector u v n a b c
    ray (tensor (r.screen t).R (r.pace t x) u v n) a b c =
      (r.screen t).R * r.pace t x d d := by
  let d := vector u v n a b c
  have e : (fun s => r.space s 0 x d d) = fun s =>
      a^2 * r.space s 0 x u u + b^2 * r.space s 0 x v v + c^2 * r.space s 0 x n n +
      (2*a*b)*r.space s 0 x u v + (2*b*c)*r.space s 0 x v n + (2*c*a)*r.space s 0 x n u :=
    funext fun s => combine r x u v n a b c s
  have hd (y z : V) (w : ℝ) := ((reg y z).hasDerivAt).const_mul w
  have he := (((((hd u u (a^2)).fun_add (hd v v (b^2))).fun_add (hd n n (c^2))).fun_add
    (hd u v (2*a*b))).fun_add (hd v n (2*b*c))).fun_add (hd n u (2*c*a))
  dsimp only
  conv_rhs => rw [Rods.pace,e,he.deriv]
  simp only [ray,tensor,p0,p1,p2,p3,p4,p5,Rods.pace,smul_eq_mul]
  ring

theorem logarithm (r : Rods X V) (t : ℝ) (x : X) (d : V)
    (h : r.space t 0 x d d = 1) (f : ℝ → ℝ)
    (hf : ∀ u, f u^2 = r.space u 0 x d d) (hd : DifferentiableAt ℝ f t) :
    r.pace t x d d = deriv (fun u => log (f u)) t / r.room.N t x := by
  have hs : f t^2 = 1 := (hf t).trans h
  have hn : f t ≠ 0 := by intro he; rw [he] at hs; norm_num at hs
  have he : (fun u => r.space u 0 x d d) = fun u => f u^2 := funext fun u => (hf u).symm
  rw [Rods.pace,he,(hd.hasDerivAt.fun_pow 2).deriv,(hd.hasDerivAt.log hn).deriv]
  have eq : deriv f t / f t = f t * deriv f t := by
    rw [div_eq_iff hn]
    linear_combination -deriv f t * hs
  rw [eq]
  norm_num
  ring

def length (r : Rods X V) (x : X) (d : V) (t : ℝ) :=
  √(r.space t 0 x d d)

theorem all_lengths (r : Rods X V) (t : ℝ) (x : X)
    (reg : ∀ y z, DifferentiableAt ℝ (fun s => r.space s 0 x y z) t)
    (u v n : V) (a b c : ℝ)
    (unit : r.space t 0 x (vector u v n a b c) (vector u v n a b c) = 1) :
    ray (tensor (r.screen t).R (r.pace t x) u v n) a b c =
      (r.screen t).R * (deriv (fun s => log (length r x (vector u v n a b c) s)) t /
        r.room.N t x) := by
  let d := vector u v n a b c
  have h (s : ℝ) : length r x d s ^ 2 = r.space s 0 x d d :=
    sq_sqrt (Radial.Directions.positive_sq (r.room.g s 0 x) d)
  have hp : r.space t 0 x d d ≠ 0 := by rw [show r.space t 0 x d d = 1 from unit]; norm_num
  have he : DifferentiableAt ℝ (length r x d) t :=
    ((reg d d).hasDerivAt.sqrt hp).differentiableAt
  exact (ray_rate r t x reg u v n a b c).trans
    (congrArg ((r.screen t).R * ·) (logarithm r t x d unit _ h he))

end SymmetryOrder.Directional.Axes
