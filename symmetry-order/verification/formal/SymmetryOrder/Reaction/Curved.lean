import SymmetryOrder.Reaction.Closed
import SymmetryOrder.Directional.Ricci

noncomputable section

open Real

namespace SymmetryOrder.Reaction.Closed

open Directional.Berger Index

/-!
# The closed model satisfies every entry of the Einstein equation
-/

def ricci (a v : ℝ) :=
  ric (v/a) (v/a) (1/a) (2/a) (-(v/a)^2) (-(v/a)^2) (-v/a^2) (-2*v/a^2)

def einstein (a v : ℝ) (i j : Index) :=
  let R := ricci a v
  R i j - (-R T T+R X X+R Y Y+R Z Z)/2 * diagonal (-1) 1 1 i j

theorem frame {A v t : ℝ} (h : 0 < length A v t) :
    HasDerivAt (fun x => v/length A v x) (-(v/length A v t)^2) t ∧
    HasDerivAt (fun x => 1/length A v x) (-v/length A v t^2) t ∧
    HasDerivAt (fun x => 2/length A v x) (-2*v/length A v t^2) t := by
  have a (c : ℝ) := (hasDerivAt_const t c).div (velocity A v t) h.ne'
  refine ⟨?_,?_,?_⟩
  · convert a v using 1
    field_simp
    ring
  · convert a 1 using 1
    ring
  · convert a 2 using 1
    ring

theorem contraction (a v : ℝ) :
    einstein a v = diagonal (3*(1+v^2)/a^2) (-(1+v^2)/a^2) (-(1+v^2)/a^2) := by
  have r : ricci a v = diagonal 0 (2*(1+v^2)/a^2) (2*(1+v^2)/a^2) := by
    rw [ricci,tensor]
    congr 1 <;> ring
  funext i j
  cases i <;> cases j <;> simp only [einstein,r,diagonal] <;> ring

theorem field (A v u t : ℝ) :
    let r := state A v u t
    let a := length A v t
    einstein a v = diagonal ((rho a).mean r) ((stress a).mean r) ((stress a).mean r) := by
  dsimp only
  rw [contraction,(source _ _ _ _ _).1,(source _ _ _ _ _).2.1]

theorem required {a v : ℝ} (h : 0 < a) (r : Tri) :
    einstein a v T T = (rho a).mean r ↔ r.2.2 = 3*v^2 := by
  simp only [contraction,diagonal,rho,axis,Meter.mean,inner3,zero_mul,zero_add]
  rw [div_mul_eq_mul_div,← add_div,div_left_inj' (sq_pos_of_pos h).ne']
  constructor <;> intro he <;> linarith

end SymmetryOrder.Reaction.Closed
