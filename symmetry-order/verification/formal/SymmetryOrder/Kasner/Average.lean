import SymmetryOrder.Rate.ClosedTotal

noncomputable section

open Real Set MeasureTheory

namespace SymmetryOrder.Kasner.Leaf

/-!
# Averages on one period at fixed squared slope

Normalization is by the length of the coordinate circle.
The surface area weight enters the integrand.
-/

def avg (f : ℝ → ℝ) := (∫ x in (0:ℝ)..2*π, f x) / (2*π)

theorem combine {f g : ℝ → ℝ} (hf : Continuous f) (hg : Continuous g) (a b : ℝ) :
    avg (fun x => a*f x + b*g x) = a*avg f + b*avg g := by
  unfold avg
  rw [intervalIntegral.integral_add ((continuous_const.mul hf).intervalIntegrable _ _)
    ((continuous_const.mul hg).intervalIntegrable _ _),
    intervalIntegral.integral_const_mul,intervalIntegral.integral_const_mul]
  ring

theorem mult (f : ℝ → ℝ) (a : ℝ) : avg (fun x => a*f x) = a*avg f := by
  unfold avg
  rw [intervalIntegral.integral_const_mul,mul_div_assoc]

theorem compare {f g : ℝ → ℝ} (hf : Continuous f) (hg : Continuous g) (h : ∀ x, f x ≤ g x) :
    avg f ≤ avg g := by
  apply div_le_div_of_nonneg_right _ (by positivity)
  exact intervalIntegral.integral_mono_on (by positivity) (hf.intervalIntegrable _ _)
    (hg.intervalIntegrable _ _) (fun x _ => h x)

theorem positive {f : ℝ → ℝ} (hf : Continuous f) (hn : ∀ x, 0 ≤ f x) (hp : 0 < f 0) :
    0 < avg f := by
  have h : 0 < 2*π := by positivity
  exact div_pos (intervalIntegral.integral_pos h hf.continuousOn (fun x _ => hn x)
    ⟨0,left_mem_Icc.mpr h.le,hp⟩) h

theorem one : avg (fun _ => 1) = 1 := by
  rw [avg,intervalIntegral.integral_const,smul_eq_mul,sub_zero,mul_one,div_self (by positivity)]

def W (y x : ℝ) := √(1+y*cos x^2)
def D (y x : ℝ) := cos x^2 / W y x
def F (y : ℝ) := avg (W y)
def J (y : ℝ) := avg (D y)

variable {y z : ℝ}

theorem wpos (hy : 0 ≤ y) (x : ℝ) : 0 < W y x := by
  unfold W
  positivity

theorem square (hy : 0 ≤ y) (x : ℝ) : W y x ^ 2 = 1 + y*cos x^2 :=
  Real.sq_sqrt (by positivity)

theorem wc (y : ℝ) : Continuous (W y) :=
  (continuous_const.add (continuous_const.mul (continuous_cos.pow 2))).sqrt

theorem dc (hy : 0 ≤ y) : Continuous (D y) :=
  (continuous_cos.pow 2).div (wc y) (fun x => (wpos hy x).ne')

theorem zero : F 0 = 1 := by
  rw [F,show W 0 = fun _ => 1 by funext x; simp [W],one]

theorem jpos (hy : 0 ≤ y) : 0 < J y :=
  positive (dc hy) (fun x => div_nonneg (sq_nonneg _) (wpos hy _).le)
    (div_pos (by norm_num) (wpos hy 0))

theorem wm (h : y ≤ z) (x : ℝ) : W y x ≤ W z x :=
  sqrt_le_sqrt (by gcongr)

theorem mono (h : y ≤ z) : F y ≤ F z := compare (wc y) (wc z) (wm h)

theorem lower (hy : 0 ≤ y) : 1 ≤ F y := zero ▸ mono hy

theorem fpos (hy : 0 ≤ y) : 0 < F y := lt_of_lt_of_le zero_lt_one (lower hy)

theorem proj (hy : 0 ≤ y) (x : ℝ) : y*D y x = W y x - 1/W y x := by
  have h := wpos hy x
  rw [D]
  field_simp
  linarith only [square hy x]

theorem ym (hy : 0 ≤ y) (h : y ≤ z) : y*J y ≤ z*J z := by
  have hz := hy.trans h
  rw [J,J,← mult,← mult]
  apply compare (continuous_const.mul (dc hy)) (continuous_const.mul (dc hz))
  intro x
  rw [proj hy,proj hz]
  exact sub_le_sub (wm h x) (one_div_le_one_div_of_le (wpos hy x) (wm h x))

end SymmetryOrder.Kasner.Leaf
