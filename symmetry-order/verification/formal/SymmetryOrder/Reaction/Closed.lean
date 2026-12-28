import SymmetryOrder.Reaction.Precession
import SymmetryOrder.Intrinsic.Work

noncomputable section

open Real Topology Filter

namespace SymmetryOrder.Reaction.Closed

/-!
# An active coherent source on a round closed slice

Use the proper time and 8πG = 1. The scalar coefficient is the
mean rest-plus-interaction energy divided by V₀ a. Pressure is
a derivative at fixed quantum state.
-/

def V := 2*π^2

theorem vol : 0 < V := by unfold V; positivity

def length (A v t : ℝ) := A+v*t
def phase (A v t : ℝ) := V*(2*A*t+v*t^2)
def K (a : ℝ) := axis (3*V*a) (V*a)
def rho (a : ℝ) := axis (3/a^2) (1/a^2)
def stress (a : ℝ) := axis (-(1/a^2)) (-(1/(3*a^2)))
def state (A v u t : ℝ) := circle u (3*v^2) (phase A v t)
def onShell (u v : ℝ) := u^2+(3*v^2)^2 = 1

theorem amplitude (A v u t : ℝ) (h : onShell u v) : norm2 (state A v u t) = 1 := by
  rw [state,spin_size]
  exact h

theorem velocity (A v t : ℝ) : HasDerivAt (length A v) v t := by
  simpa only [mul_one] using ((hasDerivAt_id' t).const_mul v).const_add A

theorem frequency (A v t : ℝ) : HasDerivAt (phase A v) (2*(V*length A v t)) t := by
  convert ((((hasDerivAt_id' t).const_mul (2*A)).add
    (((hasDerivAt_id' t).pow 2).const_mul v)).const_mul V) using 1
  norm_num [length]
  ring

theorem evolves (A v u t : ℝ) : HasDerivAt (state A v u)
    (turn (K (length A v t)).v (state A v u t)) t := precess u _ (frequency A v t)

theorem virtual {a : ℝ} (ha : 0 < a) (r : Tri) :
    (K a).mean r = V*a^3*(rho a).mean r ∧
    HasDerivAt (fun x => (K x).mean r) (-3*V*a^2*(stress a).mean r) a := by
  simp only [K,rho,stress,axis,Meter.mean,inner3,zero_mul,zero_add]
  constructor
  · field_simp
  convert ((hasDerivAt_id' a).const_mul (3*V)).add
    (((hasDerivAt_id' a).const_mul V).mul_const r.2.2) using 1
  field_simp
  ring

theorem source (A v u t : ℝ) (a : ℝ) :
    (rho a).mean (state A v u t) = 3*(1+v^2)/a^2 ∧
    (stress a).mean (state A v u t) = -(1+v^2)/a^2 ∧
    (K a).mean (state A v u t) = 3*V*a*(1+v^2) ∧
    (rho a).dispersion (state A v u t) = (1/a^2)^2*(1-(3*v^2)^2) := by
  simp only [rho,state,stress,K,spin_mean,spin_noise]
  refine ⟨?_,?_,?_,trivial⟩ <;> ring

theorem active {A v t u : ℝ} (ha : 0 < length A v t)
    (h : onShell u v) (p : u ≠ 0) :
    deriv (state A v u) t ≠ 0 ∧ 0 < (rho (length A v t)).mean (state A v u t) ∧
    0 < (rho (length A v t)).dispersion (state A v u t) := by
  rw [(evolves A v u t).deriv,(source _ _ _ _ _).1,(source _ _ _ _ _).2.2.2]
  have e : 1-(3*v^2)^2 = u^2 := by unfold onShell at h; linarith
  rw [e]
  exact ⟨spin_changes p (mul_pos vol ha).ne' _ _,by positivity,by positivity⟩

end SymmetryOrder.Reaction.Closed
