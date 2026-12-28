import SymmetryOrder.Intrinsic.DustClock
import SymmetryOrder.Intrinsic.Whole

noncomputable section

open Real Set Filter Topology

namespace SymmetryOrder.Intrinsic.Spherical.Dust

open Directional.Berger Index

/-!
# A nonstatic pressureless body in the full spherical frame

The arbitrary angular coefficient drops out of the curvature
contraction. Xh is computed by differentiation and also drops out.
Here ρ is expressed in units of 1/(8πG).
-/

def jet (t x c : ℝ) : Jet :=
  let u := U t x
  let b := B t x
  let h := H t x
  ⟨⟨0,h,u,b,c⟩,1/(R t x)^2,0,u^2/2-h*u-h^2,-(3/2)*u^2,-u*b,
    0,deriv (H t) x/A t x,(h-u)*b,-b^2⟩

def rho (t x : ℝ) := 3*(U t x)^2*slope x*(root t x)^2/A t x

def system : Body.Model := ⟨R,fun t x => jet t x 0,A,fun _ _ => 1⟩

theorem flat (t x c : ℝ) :
    (jet t x c).spatial = diagonal 0 0 0 ∧
    (jet t x c).round = U t x^2 ∧ (jet t x c).cross = H t x*U t x ∧
    (jet t x c).momentum = 0 ∧ (jet t x c).transport = 0 := by
  refine ⟨?_,?_,?_,?_,?_⟩
  · change diagonal (1/(R t x)^2-(B t x)^2) (-(-(B t x)^2)-(B t x)^2)
      (-(-(B t x)^2)-(B t x)^2) = _
    rw [neg_neg,sub_self,B,inv_pow,one_div,sub_self]
  · simp only [Jet.round,jet,B,one_div,inv_pow]
    ring
  · simp only [Jet.cross,jet]
    ring
  · simp only [Jet.momentum,jet]
    ring
  simp only [Jet.transport,jet]
  ring

theorem exterior (t : ℝ) {x : ℝ} (p : 1 < x) : rho t x = 0 := by
  simp [rho,slope,p.not_ge]

variable {t x : ℝ} (h : 0 < t) (k : 0 < x)
include h k

theorem strain : DifferentiableAt ℝ (H t) x := by
  have a := (geometry h k).2
  have q : DifferentiableAt ℝ (A t) x :=
    ((matching x).differentiableAt.mul ((dx_root h x).differentiableAt.pow 2)).add
      ((((differentiableAt_fun_id.const_mul (2:ℝ)).mul (dx_R h x).differentiableAt)).mul
        (dx_U h x).differentiableAt)
  have u := (dx_U h x).differentiableAt
  exact u.sub (((((differentiableAt_fun_id.const_mul (3:ℝ)).mul
    (dx_R h x).differentiableAt)).mul (u.pow 2)).div q a.ne')

theorem source : U t x^2+2*(H t x*U t x) = rho t x := by
  have a := (geometry h k).2
  rw [rho,eq_div_iff a.ne']
  have e : H t x*A t x = U t x*A t x-3*x*R t x*U t x^2 := product h k
  have b : A t x = slope x*root t x^2+2*x*R t x*U t x := rfl
  linear_combination 2*U t x*e + 3*(U t x)^2*b

theorem matter (c : ℝ) : (jet t x c).einstein = Jet.block (rho t x) 0 0 0 0 := by
  obtain ⟨_,r,s,j,k'⟩ := flat t x c
  rw [Jet.tensor,r,s,j,k',source h k]
  have e : -2 * (jet t x c).timeSphere - U t x ^ 2 = 0 := by
    simp only [Jet.timeSphere,jet]
    ring
  have f : -(jet t x c).radial - (jet t x c).timeSphere - H t x * U t x = 0 := by
    simp only [Jet.radial,Jet.timeSphere,jet]
    ring
  rw [e,f,mul_zero]

theorem interior : Body.Line.admissible (jet t x 0) := by
  obtain ⟨r,a⟩ := geometry h k
  have e : 0 ≤ rho t x := by
    have w := slope_nonneg x
    unfold rho
    positivity
  rw [Body.Line.admissible,matter h k]
  exact ⟨inv_nonneg.mpr r.le,e,Or.inl rfl⟩

theorem vacuum (e : 1 < x) : Tidal.emptyOrbit (jet t x 0) := by
  rw [Tidal.emptyOrbit,matter h k,exterior t e]
  exact ⟨rfl,rfl,rfl,rfl⟩

theorem position : (system.slice t).along x (A t x) := by
  obtain ⟨p,a⟩ := geometry h k
  refine ⟨a,⟨p,rfl⟩,?_,?_,dx_B h k⟩
  · change HasDerivAt (R t) (A t x*B t x*R t x) x
    rw [B,mul_assoc,inv_mul_cancel₀ p.ne',mul_one]
    exact dx_R h x
  change HasDerivAt (U t) (A t x*((H t x-U t x)*B t x)) x
  rw [tilt h k]
  exact dx_U h x

theorem proper_time : (system.track x).clock t 1 := by
  refine ⟨one_pos,⟨(geometry h k).1,rfl⟩,?_,?_,?_⟩
  · rw [one_mul]
    exact dt_R h x
  · rw [one_mul]
    exact dt_U h x
  rw [one_mul]
  exact dt_B h k

end SymmetryOrder.Intrinsic.Spherical.Dust
