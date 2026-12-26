import SymmetryOrder.Rate.Stretch
import Mathlib.Analysis.SpecialFunctions.Log.Deriv

noncomputable section

open scoped ENNReal

namespace SymmetryOrder.Rate.Stretch

open Directions

open MeasureTheory

/-!
# Shape templates for smooth homothetic geometries

A template contains the intrinsic curvature and outward shape in
radius units, and a normalized area measure. Their time invariance
is a consequence of the geometric scaling calculation in the paper.
-/

theorem rod {a : ℝ → ℝ} {u v R L : ℝ} (ha : 0 < a u) (hL : 0 < L)
    (h : HasDerivAt a v u) :
    a u*R * deriv (fun t => Real.log (a t*L)) u = R*v := by
  rw [((h.mul_const L).log (mul_pos ha hL).ne').deriv]
  field_simp

structure Template (X : Type*) [MeasurableSpace X] where
  μ : Measure X
  norm : IsProbabilityMeasure μ
  R : ℝ
  pos : 0 < R
  k : X → ℝ
  Z : X → Form
  regular : Integrable (fun x => k x - det (Z x)) μ

namespace Template

variable {X : Type*} [MeasurableSpace X] (b : Template X)
  {a : ℝ} (ha : 0 < a) (v G : ℝ)

def screen (ha : 0 < a) (v : ℝ) : Screen X where
  μ := b.μ
  normalized := b.norm
  R := a*b.R
  positive := mul_pos ha b.pos
  k := b.k
  Z := b.Z
  Y _ := (b.R*v,0,0)
  regular := by
    letI := b.norm
    have eq (x : X) : b.k x + det (b.R*v,0,0) - det (b.Z x) =
        (b.k x - det (b.Z x)) + (b.R*v)^2 := by simp [det]; ring
    simp only [eq]
    exact b.regular.add (integrable_const _)

def rest := b.R/(2*G)*(∫ x, b.k x - det (b.Z x) ∂b.μ)
def inertia := b.R^3/(2*G)

theorem shape : (b.screen ha v).factor =
    (∫ x, b.k x - det (b.Z x) ∂b.μ) + (b.R*v)^2 := by
  letI := b.norm
  have eq (x : X) : b.k x + det (b.R*v,0,0) - det (b.Z x) =
      (b.k x - det (b.Z x)) + (b.R*v)^2 := by simp [det]; ring
  simp only [Screen.factor,screen,eq]
  rw [integral_add b.regular (integrable_const _)]
  simp [Measure.real]

variable {D E H : Type*} [AddCommGroup D] [AddCommGroup E] [AddCommGroup H]
  [Module ℝ D] [Module ℝ E] [Module ℝ H]
  {P : Experiment D} {Q : Experiment E} {U : Experiment H} {z : ℝ}

theorem read (L : Link P Q U) (hp : 0 < reference Q z) {F : Rule}
    (cal : Tests G (a*b.R) F) :
    let s := b.screen ha v
    s.measured G (reference Q z) U.even = s.calibrated F ∧
    s.calibrated F = a*(b.rest G + v^2*b.inertia G) := by
  obtain ⟨h,k,_⟩ := (b.screen ha v).local_rule L hp cal
  refine ⟨h,?_⟩
  dsimp only
  rw [k,b.shape ha v]
  simp only [screen,rest,inertia]
  ring

end Template

end SymmetryOrder.Rate.Stretch
