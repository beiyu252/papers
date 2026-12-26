import SymmetryOrder.Rate.GeometryBounds
import SymmetryOrder.Rate.RateBounds
import SymmetryOrder.Rate.Material

noncomputable section

open Real

namespace SymmetryOrder.Rate.Shape

variable {P : Type} [Motion P]

/-!
# Regular stress components and a positive material target

The functions below are normalized by 8πG. They have no polar
denominators. Their equality to the contracted curvature is checked
on each regular chart in Solution.lean.
-/

def density (ε : P) (t x : ℝ) :=
  kt ε t x + 2*kr ε t x + 2*α ε t x*β ε t x + β ε t x^2
def firstP (ε : P) (t x : ℝ) := -kt ε t x - β ε t x^2 - 2*v ε t x
def secondP (ε : P) (t x : ℝ) := -kr ε t x - α ε t x*β ε t x - u ε t x - v ε t x

variable {ε : P} (h : small ε)
include h

theorem bounds (t x : ℝ) :
    Warp.Bounds (density ε t x) (j ε t x) (firstP ε t x) (secondP ε t x) := by
  have h₁ := angular_band h t x
  have h₂ := radial_band h t x
  obtain ⟨p,q⟩ := expansion_terms h t x
  obtain ⟨_,_,a,b⟩ := accelerations h t x
  rw [abs_le] at p q a b
  refine ⟨?_,momentum_band h t x,?_,?_⟩
  · unfold density
    linarith
  · unfold firstP
    constructor <;> linarith
  · unfold secondP
    constructor <;> linarith

theorem smooth_axes (t x : ℝ) (hp : sin x = 0) :
    firstP ε t x = secondP ε t x ∧ j ε t x = 0 ∧ Q ε t x = cos x ∧ R ε t x = 0 := by
  have hc : cos x^2 = 1 := by rw [Real.cos_sq',hp]; ring
  simp only [firstP,secondP,kt,kr,j,R,Q,α,β,u,v,c,g, W,y,B,Bq,Bp,hp,hc]
  have ha := (points h t x).2.1
  norm_num
  field_simp
  ring

theorem regular_source (t x : ℝ) :
    let r := density ε t x
    let m := j ε t x
    let p := firstP ε t x
    let q := secondP ε t x
    Warp.strict r m p q ∧ 0 < Warp.potential r p q ∧
    ∀ a b c d, 0 < a^2+b^2+c^2+d^2 → 0 < Warp.target r m p q a b c d :=
  ⟨Warp.dominant (bounds h t x),Warp.material (bounds h t x)⟩

end SymmetryOrder.Rate.Shape
