import SymmetryOrder.Rate.Deficit
import SymmetryOrder.Rate.MixedMeans
import SymmetryOrder.Rate.PolarProfile

noncomputable section

open Real Set MeasureTheory Filter Topology
open scoped ENNReal

namespace SymmetryOrder.Rate.Shape.Sharp

/-!
# Volume bias produced by the equidistributing map

The only probabilistic input about the separator is the weighted
sampling experiment. The image region need not have half the volume.
-/

namespace Rates

variable (w : Rates)

def c₁ := 2*(2*w.p-w.p^2)
def c₂ := 2*(-2*w.q+w.p^2+2*w.p*w.q)
def c₃ := 2*(-2*w.p*w.q-w.q^2)
def c₄ := 2*w.q^2

theorem small_sum : |w.c₁|+|w.c₂|+|w.c₃|+|w.c₄| ≤ 1/4 := by
  obtain ⟨l,h,b,_⟩ := w.coeff
  have p0 := l.trans h
  have q1 := h.trans b
  have p : w.p^2 ≤ 1/1000000 := by nlinarith
  have q : w.q^2 ≤ 1/1000000 := by nlinarith
  have m : w.p*w.q ≤ 1/1000000 := by nlinarith
  have a : |w.c₁| ≤ 1/20 := by rw [c₁,abs_le]; constructor <;> nlinarith
  have b' : |w.c₂| ≤ 1/20 := by rw [c₂,abs_le]; constructor <;> nlinarith
  have c : |w.c₃| ≤ 1/20 := by rw [c₃,abs_le]; constructor <;> nlinarith
  have d : |w.c₄| ≤ 1/20 := by rw [c₄,abs_le]; constructor <;> nlinarith
  linarith

theorem recurs {z : ℝ} (hz : z ∈ Icc (0:ℝ) 1) :
    w.u z = w.c₁*z+w.c₂*z^2+w.c₃*z^3+w.c₄*z^4-(1/8)*(w.u z)^2 := by
  have b := (w.interval hz).2.2.2.2.1
  have d := Real.sq_sqrt (by linarith : 0 ≤ w.B z)
  unfold u c₁ c₂ c₃ c₄
  unfold B h at *
  linear_combination 2*d

end Rates

variable {X : Type*} [MeasurableSpace X] {μ : Measure X} [IsProbabilityMeasure μ]
    {b : ℝ}

namespace Sampling

variable (t : Sampling μ b) (w : Rates)

omit [IsProbabilityMeasure μ] in
theorem range (x : X) : t.height x ∈ Icc (0:ℝ) 1 :=
  ⟨sq_nonneg _,le_trans (le_abs_self _) (((t.coord 0).pow 2).bound x)⟩

omit [IsProbabilityMeasure μ] in
theorem tilt : UnitTest (fun x => w.u (t.height x)) := by
  have hz : Measurable t.height := ((t.coord 0).pow 2).measurable
  constructor
  · unfold Rates.u Rates.B Rates.h
    fun_prop
  · exact fun x => w.improve (t.range x)

def data : Mixed μ := ⟨t.f,t.height,fun x => w.u (t.height x),t.sign,
  (t.coord 0).pow 2,t.tilt w⟩

theorem mixed (i j : ℕ) : |(t.data w).entry i j| ≤ √(b-1) := by
  apply (t.data w).control (Real.sqrt_nonneg _) (fun x => w.recurs (t.range x)) w.small_sum _ i j
  intro k
  simpa only [data,Mixed.entry,Mixed.test,pow_zero,mul_one] using t.even k

omit [IsProbabilityMeasure μ] in
theorem centered : (t.data w).entry 0 0 = 0 := by
  simp only [data,Mixed.entry,Mixed.test,pow_zero,mul_one,t.zero]

end Sampling

end SymmetryOrder.Rate.Shape.Sharp
