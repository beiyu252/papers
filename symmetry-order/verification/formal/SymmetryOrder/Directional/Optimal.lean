import SymmetryOrder.Directional.TightFrame

noncomputable section

open Real

namespace SymmetryOrder.Directional.Axes

/-!
# No six unit directions improve both frame constants

All six weights are equal. Five explicit mutually orthogonal traceless
forms witness the obstruction. The scalar matrix fixes the upper bound.
-/

structure UnitRay where
  x : ℝ
  y : ℝ
  z : ℝ
  unit : x^2+y^2+z^2 = 1

def test (d : UnitRay) (K : Six ℝ) := ray K d.x d.y d.z
def score (d : Six UnitRay) (K : Six ℝ) := square fun i => test (d i) K

def scalar := pack (1:ℝ) 1 1 0 0 0
def D := pack (1:ℝ) (-1) 0 0 0 0
def E := pack (1:ℝ) 1 (-2) 0 0 0
def F := pack (0:ℝ) 0 0 1 0 0
def L := pack (0:ℝ) 0 0 0 1 0
def M := pack (0:ℝ) 0 0 0 0 1

theorem traceless (d : UnitRay) :
    3*(test d D^2 + test d F^2 + test d L^2 + test d M^2)+test d E^2 = 4 := by
  simp only [test,ray,D,E,F,L,M,p0,p1,p2,p3,p4,p5,smul_eq_mul]
  linarith only [congrArg (fun x : ℝ => x^2) d.unit]

theorem average5 (d : Six UnitRay) :
    3*(score d D + score d F + score d L + score d M)+score d E = 4 := by
  have h := Finset.sum_congr (s₁ := Finset.univ) rfl (fun i _ => traceless (d i))
  simp only [Finset.sum_add_distrib,← Finset.mul_sum,Finset.sum_const,
    Finset.card_univ,Fintype.card_fin,nsmul_eq_mul,Nat.cast_ofNat] at h
  unfold score square
  linarith only [h]

theorem optimal (d : Six UnitRay) (a b : ℝ)
    (h : ∀ K, a*frobenius K ≤ score d K ∧ score d K ≤ b*frobenius K) :
    a ≤ 2/15 ∧ 1/3 ≤ b := by
  have hs : score d scalar = 1 := by
    have e (i : Fin 6) : test (d i) scalar = 1 := by
      simpa [test,scalar,ray] using (d i).unit
    norm_num [score,square,e]
  have h1 := (h D).1
  have h2 := (h E).1
  have h3 := (h F).1
  have h4 := (h L).1
  have h5 := (h M).1
  have h6 := (h scalar).2
  rw [hs] at h6
  simp only [frobenius] at h1 h2 h3 h4 h5 h6
  norm_num [D,E,F,L,M,scalar] at h1 h2 h3 h4 h5 h6
  have h7 := average5 d
  norm_num [D,E,F,L,M] at h7
  constructor <;> linarith

end SymmetryOrder.Directional.Axes
