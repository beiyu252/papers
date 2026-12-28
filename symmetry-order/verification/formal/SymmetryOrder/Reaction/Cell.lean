import SymmetryOrder.Reaction.Vectors
import SymmetryOrder.Reaction.Flow

noncomputable section

namespace SymmetryOrder.Reaction.Cell

/-!
# Reciprocal coupling in a flat diagonal homogeneous cell

Coordinates have period one. Units are c = ℏ = 8πG = 1.
Y consists of inverse proper periods, h of the proper expansion
rates, and r of the Bloch vector. The field does not use a
conservation law or an initial label.
-/

abbrev Phase := Tri × Tri × Tri

structure Coupling where
  rest : Meter
  first : Meter
  second : Meter
  third : Meter

def invVol (y : Tri) := y.1*y.2.1*y.2.2
def theta (h : Tri) := h.1+h.2.1+h.2.2
def pair (h : Tri) := h.1*h.2.1+h.2.1*h.2.2+h.2.2*h.1

def positive (y : Tri) := 0 < y.1 ∧ 0 < y.2.1 ∧ 0 < y.2.2

theorem npos {y : Tri} (p : positive y) : 0 < invVol y :=
  mul_pos (mul_pos p.1 p.2.1) p.2.2

def K (D : Coupling) (y : Tri) : Meter :=
  ⟨D.rest.a + y.1*D.first.a + y.2.1*D.second.a + y.2.2*D.third.a,
   D.rest.v + y.1 • D.first.v + y.2.1 • D.second.v + y.2.2 • D.third.v⟩

def cell (D : Coupling) (y r : Tri) := (K D y).mean r

def scaled (b : ℝ) (P : Meter) : Meter := ⟨b*P.a,b • P.v⟩

def force (y : Tri) (u : ℝ) (P : Meter) := scaled (invVol y*u) P

def density (D : Coupling) (y r : Tri) := invVol y * cell D y r

def pressure (D : Coupling) (y r : Tri) : Tri :=
  (invVol y*y.1*D.first.mean r,invVol y*y.2.1*D.second.mean r,
    invVol y*y.2.2*D.third.mean r)

def strain (y h : Tri) : Tri := (-h.1*y.1,-h.2.1*y.2.1,-h.2.2*y.2.2)

def accel (h p : Tri) (e : ℝ) : Tri :=
  let d := (e-theta p)/2
  (-theta h*h.1+p.1+d,-theta h*h.2.1+p.2.1+d,-theta h*h.2.2+p.2.2+d)

def field (D : Coupling) (x : Phase) : Phase :=
  (strain x.1 x.2.1,accel x.2.1 (pressure D x.1 x.2.2) (density D x.1 x.2.2),
    turn (K D x.1).v x.2.2)

def valid (D : Coupling) (x : Phase) :=
  positive x.1 ∧ ball x.2.2 ∧ pair x.2.1 = density D x.1 x.2.2

theorem scale_mean (P : Meter) (r : Tri) (b : ℝ) : (scaled b P).mean r = b*P.mean r := by
  simp [scaled,Meter.mean,inner3]
  ring

theorem force_mean (y : Tri) (r : Tri) (u : ℝ) (P : Meter) :
    (force y u P).mean r = invVol y*u*P.mean r := scale_mean _ _ _

theorem expansion (D : Coupling) (y r : Tri) :
    cell D y r = D.rest.mean r + y.1*D.first.mean r + y.2.1*D.second.mean r +
      y.2.2*D.third.mean r := by
  simp [cell,K,Meter.mean,inner3]
  ring

theorem work_pairing (D : Coupling) (y h r : Tri) :
    invVol y * inner3 (strain y h) (D.first.mean r,D.second.mean r,D.third.mean r) =
      -inner3 h (pressure D y r) := by
  simp [inner3,pressure,strain]
  ring

theorem virtual (D : Coupling) (y r w : Tri) :
    HasDerivAt (fun t : ℝ => cell D (y + t • w) r)
      (inner3 w (D.first.mean r,D.second.mean r,D.third.mean r)) 0 := by
  simp only [expansion,Prod.fst_add,Prod.snd_add,Prod.smul_fst,Prod.smul_snd,smul_eq_mul]
  have h (s v c : ℝ) := (((hasDerivAt_id' (0:ℝ)).mul_const v).const_add s).mul_const c
  simpa only [inner3,one_mul] using
    ((((h y.1 w.1 (D.first.mean r)).const_add (D.rest.mean r)).add
      (h y.2.1 w.2.1 (D.second.mean r))).add (h y.2.2 w.2.2 (D.third.mean r)))

end SymmetryOrder.Reaction.Cell
