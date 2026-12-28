import SymmetryOrder.Reaction.Constraint
import SymmetryOrder.Kasner.Frame

noncomputable section

namespace SymmetryOrder.Reaction.Cell

open Directional.Berger Index Kasner

/-!
# Einstein equations in the orthonormal frame

The off-constraint discrepancy is retained in all four diagonal entries.
There is no source symmetry assumption beyond the diagonal cell model.
-/

def curvature (h d : Tri) :=
  Frame.tensor h.1 h.2.1 h.2.2 d.1 d.2.1 d.2.2

def einstein (h d : Tri) (i j : Index) :=
  let R := curvature h d
  R i j - (-R T T + R X X + R Y Y + R Z Z)/2 * Frame.diag (-1) 1 1 1 i j

def measured (h d : Tri) : Tri :=
  (einstein h d X X,einstein h d Y Y,einstein h d Z Z)

theorem components (h d : Tri) :
    einstein h d =
      Frame.diag (pair h)
        (d.1+theta h*h.1 - (theta d + norm2 h + pair h))
        (d.2.1+theta h*h.2.1 - (theta d + norm2 h + pair h))
        (d.2.2+theta h*h.2.2 - (theta d + norm2 h + pair h)) := by
  funext i j
  cases i <;> cases j <;>
    simp only [einstein,curvature,Frame.contract,Frame.diag,theta,sq_components,pair] <;> ring

theorem discrepancy (h p : Tri) (e : ℝ) :
    einstein h (accel h p e) =
      Frame.diag (pair h) (p.1+(pair h-e)) (p.2.1+(pair h-e)) (p.2.2+(pair h-e)) := by
  rw [components]
  congr 1 <;> simp only [accel,theta,sq_components,pair] <;> ring

theorem read_pressure (h d : Tri) : accel h (measured h d) (pair h) = d := by
  ext <;> simp only [measured,components,Frame.diag,accel,theta,pair,sq_components] <;> ring

theorem equations (h p d : Tri) (e : ℝ) :
    einstein h d = Frame.diag e p.1 p.2.1 p.2.2 ↔ pair h = e ∧ d = accel h p e := by
  constructor
  · intro w
    have u : pair h = e := by
      have a := congrFun (congrFun w T) T
      rw [components] at a
      exact a
    have b : measured h d = p := by rw [measured,w]; rfl
    exact ⟨u,by rw [← u,← b,read_pressure]⟩
  rintro ⟨q,rfl⟩
  simp only [discrepancy,q,sub_self,add_zero]

theorem compliant (D : Coupling) (x : Phase) (h : valid D x) :
    einstein x.2.1 (field D x).2.1 =
      Frame.diag (density D x.1 x.2.2) (pressure D x.1 x.2.2).1
        (pressure D x.1 x.2.2).2.1 (pressure D x.1 x.2.2).2.2 :=
  (equations _ _ _ _).2 ⟨h.2.2,rfl⟩

theorem observed (D : Coupling) (x : Phase) (h : valid D x) :
    measured x.2.1 (field D x).2.1 = pressure D x.1 x.2.2 := by
  rw [measured,compliant D x h]
  rfl

end SymmetryOrder.Reaction.Cell
