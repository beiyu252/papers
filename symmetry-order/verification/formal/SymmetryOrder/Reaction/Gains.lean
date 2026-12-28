import SymmetryOrder.Reaction.Vectors
import SymmetryOrder.Intrinsic.Nonlinear
import SymmetryOrder.Rate.Independent

noncomputable section

namespace SymmetryOrder.Reaction

open Real Rate Intrinsic Directional.Axes

/-!
# A stress observable alongside the six-axis curvature signal

The device settings enter a quadratic cost. Neither experiment is
defined by subtracting the other from a conserved number.
-/

structure Sample where
  C : Six ℝ
  H : Six ℝ
  arm : Meter
  r : Tri
  legal : ball r

namespace Sample

def B (s : Sample) := gauss s.C s.H
def trace (s : Sample) := trace3 s.B
def shearCost (s : Sample) := spread s.B
def stress (s : Sample) := s.arm.mean s.r
def moment (s : Sample) := s.arm.raw s.r 0
def price (s : Sample) (a l b : ℝ) :=
  (s.trace + a)^2 + s.shearCost + l^2 * s.arm.raw s.r b

theorem price_nn (s : Sample) (a l b : ℝ) : 0 ≤ s.price a l b :=
  add_nonneg (add_nonneg (sq_nonneg _) (spread_nn _))
    (mul_nonneg (sq_nonneg _) ((s.arm.nonneg s.legal).2 b))

theorem variance (s : Sample) :
    s.moment - s.stress ^ 2 = s.arm.dispersion s.r ∧ s.stress ^ 2 ≤ s.moment := by
  have h := (s.arm.nonneg s.legal).1
  simp only [moment,stress,Meter.split,sub_zero]
  constructor <;> linarith

theorem axes (s : Sample) (a l b : ℝ) :
    s.price a l b = Directional.Axes.dist (Directional.Axes.read (setting s.H)) (counter s.C a) +
      l^2 * ((s.stress-b)^2 + s.arm.dispersion s.r) := by
  rw [price,Directional.Axes.dist,separate,scalar,Meter.split]
  rfl

end Sample

variable {V : Type*} [AddCommGroup V] [Module ℝ V]

def symmetry (P : Experiment V) (s : Sample) (a l b : ℝ) :=
  evenMean P (s.price_nn a l b) 1

def order (P : Experiment V) (s : Sample) (a l b : ℝ) :=
  oddMean P (s.price_nn a l b) 1

def total (P : Experiment V) (s : Sample) (a l b : ℝ) :=
  symmetry P s a l b + order P s a l b

theorem partition (P : Experiment V) (s : Sample) (a l b : ℝ) :
    symmetry P s a l b = P.I/(1+s.price a l b) ∧
    order P s a l b = s.price a l b * P.I/(1+s.price a l b) ∧
    total P s a l b = P.I := by
  simpa only [symmetry,order,total,one_pow,one_mul] using pair_mean P (s.price_nn a l b) 1

theorem sum (P : Experiment V) (s : Sample) (a l b : ℝ) :
    total P s a l b = P.I := (partition P s a l b).2.2

theorem limit_channel (P : Experiment V) (s : Sample) (a b : ℝ) :
    symmetry P s a 0 b = sym P s.H (counter s.C a) ∧
    order P s a 0 b = ord P s.H (counter s.C a) := by
  rw [(partition P s a 0 b).1,(partition P s a 0 b).2.1,
    (predictions P s.C s.H a).1,(predictions P s.C s.H a).2]
  simp [Sample.price,Sample.trace,Sample.shearCost,Sample.B]

theorem decode (P : Experiment V) (h : 0 < P.I) (s : Sample) (a l b : ℝ) :
    0 < symmetry P s a l b ∧ squared P.I (symmetry P s a l b) = s.price a l b := by
  rw [(partition P s a l b).1]
  have d : 0 < 1+s.price a l b := add_pos_of_pos_of_nonneg one_pos (s.price_nn _ _ _)
  refine ⟨div_pos h d,?_⟩
  unfold squared
  field_simp
  ring

end SymmetryOrder.Reaction
