import SymmetryOrder.Directional.ScalarBias

noncomputable section

open Real Set Filter Topology

namespace SymmetryOrder.Directional.Berger.Trace

open Hopf

/-!
# Inversion using the radius and a scalar time trace

The decoder uses no preferred horizontal measurement. Only the
instantaneous radius, value, first and third derivatives enter it.
-/

def meanSq (x q : ℝ) := (5*q-4*x)/9
def shearSq (x q : ℝ) := meanSq x q+x
def meanRead (x q f : ℝ) := -5*f/(10*meanSq x q+44*shearSq x q)
def shearRead (x q f j : ℝ) :=
  (j-bias (meanRead x q f) (shearSq x q) x)/(128*x*shearSq x q)
def rates (x q f j : ℝ) :=
  let T := meanRead x q f
  let Z := shearRead x q f j
  (T+Z,T-2*Z)
def third (q : ℝ → ℝ) (s : ℝ) := deriv (deriv (deriv q)) s
def recover (a : ℝ) (q : ℝ → ℝ) (s : ℝ) :=
  rates ((1/a)^2) (q s) (deriv q s) (third q s)
def total (G a : ℝ) (q : ℝ → ℝ) (s : ℝ) :=
  let d := recover a q s
  energy G a a d.1 d.2

theorem algebra {x T b Z : ℝ} (pos : 0 < x) (shape : b = T^2+x) :
    rates x (T^2+4/5*b) (first T b) (bias T b x+128*x*b*Z) = (T+Z,T-2*Z) := by
  have hp : 0 < b := by rw [shape]; positivity
  let q := T^2+4/5*b
  have a : meanSq x q = T^2 := by unfold meanSq q; rw [shape]; ring
  have c : shearSq x q = b := by rw [shearSq,a,shape]
  have e : meanRead x q (first T b) = T := by
    rw [meanRead,a,c,first,div_eq_iff (by positivity : 10*T^2+44*b ≠ 0)]
    ring
  have f : shearRead x q (first T b) (bias T b x+128*x*b*Z) = Z := by
    rw [shearRead,c,e,div_eq_iff (by positivity : 128*x*b ≠ 0)]
    ring
  change rates x q _ _ = _
  rw [rates,e,f]

theorem invert {v : Orbit} {q : ℝ → ℝ} {s : ℝ} (law : ∀ᶠ t in 𝓝 s, Solution v t)
    (eq : q =ᶠ[𝓝 s] Q v) (r : v.a s = v.b s) (G : ℝ) :
    recover (v.a s) q s = (v.U s,v.V s) ∧
    total G (v.a s) q s = energy G (v.a s) (v.b s) (v.U s) (v.V s) := by
  obtain ⟨xp,xy,sh⟩ := round law.self_of_nhds r
  have j := reads law eq
  obtain ⟨d,_,t⟩ := coefficients xy
  have e : recover (v.a s) q s = (v.U s,v.V s) := by
    rw [recover,j.base,j.one.deriv,third,j.three.deriv,d,t]
    change rates (X v s) _ _ _ = _
    rw [Q,algebra xp sh]
    unfold h z
    congr 1 <;> ring
  refine ⟨e,?_⟩
  rw [total,e,← r]

end SymmetryOrder.Directional.Berger.Trace
