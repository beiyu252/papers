import SymmetryOrder.Directional.EinsteinRows
import SymmetryOrder.Directional.Einstein
import Mathlib.Analysis.Calculus.Deriv.Prod

noncomputable section

open Set
open scoped Interval

namespace SymmetryOrder.Directional.Berger

open Field

/-!
# The four observables seen by a clock

A common lapse is needed when comparing two histories parametrically.
The fields are computed from the metric functions and their rates.
-/

structure Orbit where
  a : ℝ → ℝ
  b : ℝ → ℝ
  U : ℝ → ℝ
  V : ℝ → ℝ

namespace Orbit

def read (p : Orbit) : Coord → ℝ → ℝ
  | .X => fun t => 1/p.a t
  | .Y => Y p.a p.b
  | .U => p.U
  | .V => p.V

def now (p : Orbit) (s : ℝ) := fun i => p.read i s

def Solves (p : Orbit) (N : ℝ → ℝ) (Λ : ℝ) (J : Set ℝ) :=
  ∀ u ∈ J, At p.a p.b p.U p.V (N u) Λ u

variable {N : ℝ → ℝ} {Λ s : ℝ} {J : Set ℝ} {p q : Orbit}

theorem equation (h : At p.a p.b p.U p.V (N s) Λ s) (i : Coord) :
    HasDerivAt (p.read i) (N s • rhs Λ (p.now s) i) s := by
  cases i with
  | X => convert h.dx using 1; simp only [smul_eq_mul,rhs,now,read]; ring
  | Y => convert h.dy using 1; simp only [smul_eq_mul,rhs,now,read]; ring
  | U => convert h.hu using 1; simp only [smul_eq_mul,rhs,now,read,dU]; ring
  | V => convert h.hv using 1; simp only [smul_eq_mul,rhs,now,read,dV]; ring

theorem data (h : At p.a p.b p.U p.V (N s) Λ s) (e : p.now s = q.now s) :
    p.a s = q.a s ∧ p.b s = q.b s ∧ p.U s = q.U s ∧ p.V s = q.V s := by
  have a : 1/p.a s = 1/q.a s := congrFun e .X
  simp only [one_div,inv_inj] at a
  have b : p.b s/p.a s^2 = q.b s/q.a s^2 := congrFun e .Y
  rw [← a] at b
  exact ⟨a,(div_left_inj' (pow_ne_zero 2 h.horizontal.ne')).mp b,congrFun e .U,congrFun e .V⟩

def batch {ι : Type*} (p : ι → Orbit) (i : Coord) (u : ℝ) (l : ι) : ℂ :=
  ((p l).read i u : ℂ)

theorem system {ι : Type*} [Fintype ι] {P : ι → Orbit} (h : ∀ l, (P l).Solves N Λ J)
    (u : ℝ) (hu : u ∈ J) (i : Coord) :
    HasDerivAt (batch P i) (N u • rhs Λ (fun j => batch P j u) i + 0) u := by
  apply hasDerivAt_pi.mpr
  intro l
  convert (equation (p := P l) (h l u hu) i).ofReal_comp using 1
  cases i <;> simp [rhs,now,batch,Complex.real_smul]

end Orbit

end SymmetryOrder.Directional.Berger
