import Mathlib.Data.Real.Sqrt
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

noncomputable section

namespace SymmetryOrder.Reaction

/-!
# Three real components for a Bloch vector or principal data

The metric used in the formulas below is Euclidean. The Banach norm
on the product is used only for existence and uniqueness of ODEs.
-/

abbrev Tri := ℝ × ℝ × ℝ

def inner3 (p r : Tri) := p.1*r.1 + p.2.1*r.2.1 + p.2.2*r.2.2
def norm2 (p : Tri) := inner3 p p
def ball (p : Tri) := norm2 p ≤ 1

def wedge (p r : Tri) : Tri :=
  (p.2.1*r.2.2 - p.2.2*r.2.1, p.2.2*r.1 - p.1*r.2.2, p.1*r.2.1 - p.2.1*r.1)

def turn (k r : Tri) : Tri := (2 : ℝ) • wedge k r

theorem inner_symm (p r : Tri) : inner3 p r = inner3 r p := by
  unfold inner3
  ring

theorem sq_components (p : Tri) : norm2 p = p.1^2+p.2.1^2+p.2.2^2 := by
  unfold norm2 inner3
  ring

theorem positive_sq (p : Tri) : 0 ≤ norm2 p := by
  rw [sq_components]
  positivity

theorem zero_test (p : Tri) : norm2 p = 0 ↔ p = 0 := by
  rw [sq_components]
  constructor
  · intro h
    ext <;> simp only [Prod.fst_zero,Prod.snd_zero] <;>
      nlinarith [sq_nonneg p.1,sq_nonneg p.2.1,sq_nonneg p.2.2]
  · rintro rfl
    simp

theorem lagrange (p r : Tri) :
    norm2 p * norm2 r = (inner3 p r)^2 + norm2 (wedge p r) := by
  unfold norm2 inner3 wedge
  dsimp
  ring

theorem in_ball {r : Tri} (h : ball r) (v : Tri) :
    (inner3 v r)^2 ≤ norm2 v := by
  have k := mul_le_mul_of_nonneg_left h (positive_sq v)
  rw [lagrange,mul_one] at k
  exact (le_add_of_nonneg_right (positive_sq _)).trans k

theorem bounds {r : Tri} (h : ball r) :
    |r.1| ≤ 1 ∧ |r.2.1| ≤ 1 ∧ |r.2.2| ≤ 1 := by
  unfold ball at h
  rw [sq_components] at h
  simp only [abs_le]
  refine ⟨⟨?_,?_⟩,⟨?_,?_⟩,⟨?_,?_⟩⟩ <;>
    nlinarith [sq_nonneg r.1,sq_nonneg r.2.1,sq_nonneg r.2.2]

theorem perpendicular (k r : Tri) :
    inner3 k (turn k r) = 0 ∧ inner3 r (turn k r) = 0 := by
  simp [inner3,turn,wedge]
  constructor <;> ring

/-- The observable is the self-adjoint matrix a I + v · σ. -/
structure Meter where
  a : ℝ
  v : Tri

namespace Meter

def mean (P : Meter) (r : Tri) := P.a + inner3 P.v r
def dispersion (P : Meter) (r : Tri) := norm2 P.v - (inner3 P.v r)^2
def raw (P : Meter) (r : Tri) (b : ℝ) :=
  (P.a-b)^2 + 2*(P.a-b)*inner3 P.v r + norm2 P.v

theorem split (P : Meter) (r : Tri) (b : ℝ) :
    P.raw r b = (P.mean r-b)^2 + P.dispersion r := by
  unfold raw mean dispersion
  ring

theorem nonneg (P : Meter) {r : Tri} (h : ball r) :
    0 ≤ P.dispersion r ∧ ∀ b, 0 ≤ P.raw r b := by
  have s : 0 ≤ P.dispersion r := sub_nonneg.mpr (in_ball h P.v)
  exact ⟨s,fun b => by rw [split]; exact add_nonneg (sq_nonneg _) s⟩

theorem signed (P : Meter) (r : Tri) :
    (P.raw r (-1)-P.raw r 1)/4 = P.mean r := by
  simp only [split]
  ring

end Meter

end SymmetryOrder.Reaction
