import SymmetryOrder.Directional.VacuumUnique
import SymmetryOrder.Directional.ScalarInverse
import SymmetryOrder.Directional.RadiusRoot

noncomputable section

open Real Set Filter Topology

namespace SymmetryOrder.Directional.Berger.Trace

open Hopf

/-!
# No radius datum at a known round event

A common proper-time unit and the reference length of the six
channels fix the units. The inversion does not infer Newton's
constant, the choice of coverage or the fact of roundness.
-/

def radius (q : ℝ → ℝ) (s : ℝ) :=
  1/√(inverseRadius (q s) (deriv q s) (deriv (deriv q) s))

def infer (q : ℝ → ℝ) (s : ℝ) :=
  let a := radius q s
  (a,a,recover a q s)

theorem polynomial {x T b : ℝ} (pos : 0 < x) (shape : b = T^2+x) :
    Fits (T^2+4/5*b) (first T b) (second T b x) (T^2) := by
  refine ⟨sq_nonneg _,?_,?_,?_⟩
  · rw [shape]
    linarith
  · unfold first
    ring
  unfold second b2 t2 t1 b1
  rw [shape]
  ring

theorem found {v : Orbit} {q : ℝ → ℝ} {s : ℝ} (law : ∀ᶠ t in 𝓝 s, Solution v t)
    (same : q =ᶠ[𝓝 s] Q v) (r : v.a s = v.b s) : radius q s = v.a s := by
  have e := law.self_of_nhds
  have ha := e.horizontal
  obtain ⟨pos,xy,b⟩ := round e r
  have j := reads law same
  obtain ⟨d₁,d₂,_⟩ := coefficients xy
  have sel : select (Q v s) (Q₁ v s) (Q₂ v s) = h v s^2 := by
    rw [d₁,d₂]
    exact selects (polynomial pos b)
  have eq : inverseRadius (Q v s) (Q₁ v s) (Q₂ v s) = X v s := by
    rw [inverseRadius,sel,Q,b]
    ring
  rw [radius,j.base,j.one.deriv,j.two.deriv,eq,X,
    sqrt_sq (by positivity : 0 ≤ 1/v.a s),one_div,one_div,inv_inv]

theorem complete {v : Orbit} {q : ℝ → ℝ} {s : ℝ} (law : ∀ᶠ t in 𝓝 s, Solution v t)
    (same : q =ᶠ[𝓝 s] Q v) (r : v.a s = v.b s) (G : ℝ) :
    infer q s = v.snapshot s ∧ total G (radius q s) q s =
      energy G (v.a s) (v.b s) (v.U s) (v.V s) := by
  obtain ⟨k,d⟩ := invert law same r G
  have e := found law same r
  constructor
  · simp only [infer,e,k,Orbit.snapshot,← r]
  rwa [e]

end SymmetryOrder.Directional.Berger.Trace
