import SymmetryOrder.Reaction.Gains

noncomputable section

namespace SymmetryOrder.Reaction

open Real Rate Intrinsic

/-!
# Five scalar symmetry readings

The receiver has no state, curvature, reference or energy argument.
All five transmissions have a nonzero stress coupling.
-/

structure Packet where
  base : ℝ
  plus : ℝ
  minus : ℝ
  doubled : ℝ
  offset : ℝ

namespace Packet

def ref (w : Packet) := 2 / (1/w.plus + 1/w.minus - 2/w.base)
def trace (w : Packet) := (squared w.ref w.plus - squared w.ref w.minus) / 4
def moment (w : Packet) := (squared w.ref w.doubled - squared w.ref w.base) / 3
def stress (w : Packet) := (1+squared w.ref w.base-squared w.ref w.offset)/2
def spread (w : Packet) := squared w.ref w.base - w.moment - w.trace^2
def noise (w : Packet) := w.moment - w.stress^2
def density (w : Packet) (G k : ℝ) := charge G k w.trace w.spread

end Packet

variable {V : Type*} [AddCommGroup V] [Module ℝ V]

def transmit (P : Experiment V) (s : Sample) : Packet :=
  ⟨symmetry P s 0 1 0, symmetry P s 1 1 0, symmetry P s (-1) 1 0,
    symmetry P s 0 2 0, symmetry P s 0 1 1⟩

variable (P : Experiment V) (h : 0 < P.I) (s : Sample)

omit h in
theorem reciprocal (a l b : ℝ) :
    1/symmetry P s a l b = (1+s.price a l b)/P.I := by
  rw [(partition P s a l b).1,one_div,inv_div]

include h

theorem reference : (transmit P s).ref = P.I := by
  change 2 / (1/symmetry P s 1 1 0 + 1/symmetry P s (-1) 1 0 -
    2/symmetry P s 0 1 0) = _
  rw [show 2/symmetry P s 0 1 0 = 2*(1/symmetry P s 0 1 0) by ring,
    reciprocal P s,reciprocal P s,reciprocal P s]
  rw [show (1+s.price 1 1 0)/P.I + (1+s.price (-1) 1 0)/P.I -
    2*((1+s.price 0 1 0)/P.I) = 2/P.I by unfold Sample.price; ring]
  field_simp

theorem extract :
    (transmit P s).trace = s.trace ∧ (transmit P s).spread = s.shearCost ∧
    (transmit P s).stress = s.stress ∧ (transmit P s).moment = s.moment ∧
    (transmit P s).noise = s.arm.dispersion s.r := by
  have a := reference P h s
  have f (x l b : ℝ) := (decode P h s x l b).2
  have m : (transmit P s).moment = s.moment := by
    rw [Packet.moment,a]
    simp only [transmit,f,Sample.price,Sample.moment]
    ring
  have t : (transmit P s).trace = s.trace := by
    rw [Packet.trace,a]
    simp only [transmit,f,Sample.price]
    ring
  have p : (transmit P s).stress = s.stress := by
    rw [Packet.stress,a]
    simp only [transmit,f,Sample.price,Meter.split,Sample.stress]
    ring
  refine ⟨t,?_,p,m,?_⟩
  · rw [Packet.spread,a,m,t]
    simp only [transmit,f,Sample.price,Sample.moment]
    ring
  · rw [Packet.noise,m,p,s.variance.1]

theorem local_total (G k : ℝ) :
    (transmit P s).density G k = Intrinsic.density G k s.B := by
  obtain ⟨a,b,_⟩ := extract P h s
  rw [Packet.density,a,b]
  rfl

theorem drift (i a l b : ℝ) :
    squared i (symmetry P s a l b) - s.price a l b =
      (i-(transmit P s).ref) / symmetry P s a l b := by
  rw [reference P h s,← (decode P h s a l b).2]
  unfold squared
  ring

theorem exact_reference (i a l b : ℝ) :
    squared i (symmetry P s a l b) = s.price a l b ↔ i = (transmit P s).ref := by
  rw [← sub_eq_zero,drift P h,div_eq_zero_iff,sub_eq_zero,
    or_iff_left (decode P h s a l b).1.ne']

end SymmetryOrder.Reaction
