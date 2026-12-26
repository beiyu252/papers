import SymmetryOrder.Rate.Planar
import SymmetryOrder.Rate.Reconstruct

noncomputable section

open MeasureTheory

namespace SymmetryOrder.Rate.Directions

/-!
# Six scalar settings suffice without agreeing on a principal frame

In each normal take the half trace and the two traceless components
of the dimensionless rate matrix. Only even gains are sent. In
particular a signed rate or a late total is not an input to the decoder.
-/

def reduce (i : ℝ) (s : Form) := squared i s.1 - squared i s.2.1 - squared i s.2.2

def display (G R k i : ℝ) (s c : Form) :=
  R/(2*G)*(k + reduce i s - reduce i c)

def sample (g : ℝ → ℝ) (U : Form) : Form := (g U.1,g U.2.1,g U.2.2)

variable {A B D X : Type*} [AddCommGroup A] [AddCommGroup B] [AddCommGroup D]
    [Module ℝ A] [Module ℝ B] [Module ℝ D] [MeasurableSpace X]
    {P : Experiment A} {Q : Experiment B} {U : Experiment D} {z G R : ℝ} {F : Rule}

theorem read_det (L : Link P Q U) (hp : 0 < reference Q z) (Y : Form) :
    reduce (reference Q z) (sample U.even Y) = det Y := by
  simp only [sample,reduce,(L.decode hp _).2.2,det]

theorem six (L : Link P Q U) (hp : 0 < reference Q z) (h : Tests G R F)
    (k : ℝ) (Y Z : Form) :
    display G R k (reference Q z) (sample U.even Y) (sample U.even Z) =
      F k (Y+Z) (Y-Z) := by
  rw [display,read_det L hp,read_det L hp,h.resolve]

theorem round_pair (L : Link P Q U) (hp : 0 < reference Q z)
    (G R x y : ℝ) :
    display G R 1 (reference Q z) (sample U.even (x • unit)) (sample U.even (y • unit)) =
      recover G R Q z U x y := by
  rw [display,read_det L hp,read_det L hp,recover_eq L hp]
  simp [unit,det]

/-- μ is physical area divided by total area. The entries Y,Z
are dimensionless. k is R² times intrinsic Gaussian curvature. -/
structure Screen (X : Type*) [MeasurableSpace X] where
  μ : Measure X
  normalized : IsProbabilityMeasure μ
  R : ℝ
  positive : 0 < R
  k : X → ℝ
  Y : X → Form
  Z : X → Form
  regular : Integrable (fun x => k x + det (Y x) - det (Z x)) μ

namespace Screen
variable (s : Screen X)

def measured (G i : ℝ) (g : ℝ → ℝ) :=
  ∫ x, display G s.R (s.k x) i (sample g (s.Y x)) (sample g (s.Z x)) ∂s.μ

def calibrated (F : Rule) :=
  ∫ x, F (s.k x) (s.Y x+s.Z x) (s.Y x-s.Z x) ∂s.μ

def factor := ∫ x, s.k x + det (s.Y x) - det (s.Z x) ∂s.μ

theorem local_rule (L : Link P Q U) (hp : 0 < reference Q z) (h : Tests G s.R F) :
    s.measured G (reference Q z) U.even = s.calibrated F ∧
    s.calibrated F = s.R/(2*G)*s.factor ∧
    Integrable (fun x => F (s.k x) (s.Y x+s.Z x) (s.Y x-s.Z x)) s.μ := by
  refine ⟨?_,?_,?_⟩
  · simp only [measured,calibrated,six L hp h]
  · simp only [calibrated,h.resolve,integral_const_mul,factor]
  · simp only [h.resolve]
    exact s.regular.const_mul _

theorem uniform (h : Tests G s.R F) (K : ℝ)
    (he : ∀ x, s.k x + det (s.Y x) - det (s.Z x) = s.R^2*K) :
    s.calibrated F = s.R^3/(2*G)*K := by
  letI := s.normalized
  simp [calibrated,h.resolve,he,Measure.real]
  ring

theorem scale (s' : Screen X) {H : Rule} (h : Tests G s.R F) (hh : Tests G s'.R H)
    (L : Link P Q U) (hp : 0 < reference Q z) :
    s'.calibrated H - s'.R/s.R*s.calibrated F =
      s'.R/(2*G)*(s'.factor-s.factor) := by
  rw [(s.local_rule L hp h).2.1,(s'.local_rule L hp hh).2.1]
  have hr := s.positive
  by_cases hg : G = 0
  · simp [hg]
  field_simp

end Screen
end SymmetryOrder.Rate.Directions
