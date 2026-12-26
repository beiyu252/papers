import SymmetryOrder.Rate.Poles
import SymmetryOrder.Rate.Tensor
import SymmetryOrder.Rate.Shear

noncomputable section

open Real Set
open scoped ENNReal ContDiff Manifold

namespace SymmetryOrder.Rate.Shape

variable {P : Type} [Motion P]

open Radial.Frame.Axis

/-!
# The closed shear model

The field is in 8πG units. The sky statement concerns the underlying
manifold. The metric and its source are checked in regular coordinates,
with explicit regular factors at the chart poles.
-/

section

variable {ε : P} (h : small ε)

def source (ε : P) (t x : ℝ) := Warp.field (density ε t x) (j ε t x) (firstP ε t x) (secondP ε t x)

include h in
theorem solution (t x θ : ℝ) (hx : 0 < sin x) (hs : sin θ ≠ 0) :
    ein ε t x θ = source ε t x ∧
    Warp.strict (density ε t x) (j ε t x) (firstP ε t x) (secondP ε t x) ∧
    (∀ G : ℝ, R ε t x^3/(2*G)*curvature ε t x θ pol azi azi pol = mass G ε t x) := by
  obtain ⟨_,ha,hw,_⟩ := points h t x
  refine ⟨?_,(regular_source h t x).1,fun _ => sectional ha hw hx hs⟩
  rw [components ha hw hx hs]
  simp only [Warp.ρ,Warp.radial,Warp.lateral,tangential ha hw hx]
  simp only [Warp.L,jet,neg_neg,source,density,firstP,secondP]

end

theorem sky :
    IsManifold (𝓡 3) ω Radial.Round.Sky ∧ (𝓡 3).boundary Radial.Round.Sky = ∅ ∧
    CompactSpace Radial.Round.Sky :=
  ⟨(Radial.Round.closed_space one_pos).1,(Radial.Round.closed_space one_pos).2.1,
    by infer_instance⟩

variable {G ε : ℝ} (hg : 0 < G) (h : small ε)

include hg h in
theorem counterexample {Z : Type*} {tag : ℝ → Z} (hc : ∀ t u, tag t = tag u) :
    (∀ t x θ, 0 < sin x → sin θ ≠ 0 →
      ein ε t x θ = source ε t x ∧
      R ε t x^3/(2*G)*curvature ε t x θ pol azi azi pol = mass G ε t x) ∧
    (∀ t x, Warp.strict (density ε t x) (j ε t x) (firstP ε t x) (secondP ε t x)) ∧
    X ε 0 = X ε π ∧ R ε 0 = R ε π ∧
    (∀ t x, X ε (t+π) x*R ε (t+π) x^2 = X ε t x*R ε t x^2) ∧
    scale ε 0 = scale ε π ∧ speed ε 0 = speed ε π ∧ 0 < speed ε π ∧
    U ε 0 (π/2) = 3*ε ∧ U ε π (π/2) = ε ∧
    mass G ε 0 (π/2) - mass G ε π (π/2) = 4*ε^2/G ∧
    finiteValue G ε 0 - finiteValue G ε π = 8*ε^2/G ∧
    (¬ ∃ F : Z → (ℝ → ℝ) → (ℝ → ℝ) → ℝ → ℝ → ℝ, ∀ t,
      finiteValue G ε t = F (tag t) (X ε t) (R ε t) (scale ε t) (speed ε t)) := by
  obtain ⟨a,b,c,d,e,f,_,p,q⟩ := events ε
  refine ⟨?_,fun t x => (regular_source h t x).1,e,f,fun t x => (all_volumes h t x).2,
    a.trans b.symm,c.trans d.symm,by linarith [h.1],p,q,
    (readings hg h).2.2,gap hg h,no_rule hg h hc⟩
  intro t x θ hx hs
  have w := solution h t x θ hx hs
  exact ⟨w.1,w.2.2 G⟩

end SymmetryOrder.Rate.Shape
