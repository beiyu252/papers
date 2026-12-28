import SymmetryOrder.Reaction.Cross
import Mathlib.Algebra.Module.Prod

noncomputable section

open Real

namespace SymmetryOrder.Reaction.FrameTest

/-!
# Four elementary rank tests on three real components
-/

def det (a b c : Tri) := inner3 a (wedge b c)
def frame (a b c x : Tri) : Tri := (inner3 a x, inner3 b x, inner3 c x)

theorem cycle (a b c : Tri) : det a b c = det b c a := by
  simp [det,wedge,inner3]
  ring

theorem own (a b : Tri) : wedge a a = 0 ∧ det a a b = 0 ∧ det b a b = 0 := by
  simp [det,wedge,inner3]
  repeat' first | constructor | ring1

theorem reverse (a b : Tri) (h : wedge a b = 0) : wedge b a = 0 := by
  rw [show wedge b a = -wedge a b by ext <;> simp [wedge] <;> ring,h,neg_zero]

theorem side (a : Tri) (p : a ≠ 0) :
    ∃ r : Tri, r ≠ 0 ∧ ∀ b, wedge b a = 0 → inner3 b r = 0 := by
  have k : ∃ u, wedge a u ≠ 0 := by
    by_contra! h
    have x := h (1,0,0)
    have y := h (0,1,0)
    simp [wedge] at x y
    exact p (by ext <;> simp [x.1,x.2,y.2])
  obtain ⟨u,g⟩ := k
  refine ⟨_,g,fun b e => ?_⟩
  change det b a u = 0
  rw [cycle,cycle,det,e]
  simp [inner3]

theorem missing {a b c : Tri} (h : det a b c = 0) :
    ∃ r, r ≠ 0 ∧ frame a b c r = 0 := by
  by_cases ab : wedge a b = 0
  · by_cases bc : wedge b c = 0
    · by_cases ca : wedge c a = 0
      · by_cases x : a = 0
        · by_cases y : b = 0
          · by_cases z : c = 0
            · exact ⟨(1,0,0),by simp,by simp [frame,x,y,z,inner3]⟩
            obtain ⟨r,q,l⟩ := side c z
            exact ⟨r,q,by rw [frame,l c (own c a).1]; simp [x,y,inner3]⟩
          obtain ⟨r,q,l⟩ := side b y
          exact ⟨r,q,by rw [frame,l a ab,l b (own b a).1,l c (reverse _ _ bc)]; rfl⟩
        obtain ⟨r,q,l⟩ := side a x
        exact ⟨r,q,by rw [frame,l a (own a b).1,l b (reverse _ _ ab),l c ca]; rfl⟩
      refine ⟨_,ca,?_⟩
      change (det a c a,det b c a,det c c a) = 0
      rw [(own c a).2.2,← cycle a b c,h,(own c a).2.1]
      rfl
    refine ⟨_,bc,?_⟩
    change (det a b c,det b b c,det c b c) = 0
    rw [h,(own b c).2.1,(own b c).2.2]
    rfl
  refine ⟨_,ab,?_⟩
  change (det a a b,det b a b,det c a b) = 0
  rw [(own a b).2.1,(own a b).2.2,cycle c a b,h]
  rfl

def undo (a b c s : Tri) :=
  s.1 • wedge b c + s.2.1 • wedge c a + s.2.2 • wedge a b

theorem adjugate (a b c r : Tri) :
    undo a b c (frame a b c r) = det a b c • r := by
  ext <;> simp [det,frame,undo,wedge,inner3] <;> ring

theorem complete {a b c : Tri} (h : det a b c ≠ 0) :
    Function.Injective (frame a b c) := by
  intro r s p
  have u := congrArg (undo a b c) p
  rw [adjugate,adjugate] at u
  exact smul_right_injective _ h u

end SymmetryOrder.Reaction.FrameTest
