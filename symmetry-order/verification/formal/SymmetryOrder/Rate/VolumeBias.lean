import SymmetryOrder.Rate.VolumeTilt

noncomputable section

open Real Set MeasureTheory Filter Topology
open scoped ENNReal

namespace SymmetryOrder.Rate.Shape.Sharp

/-!
# The weighted volume discrepancy, including the polar Jacobian
-/

variable {X : Type*} [MeasurableSpace X] {μ : Measure X} [IsProbabilityMeasure μ]
    {b : ℝ}

namespace Sampling

variable (t : Sampling μ b) (w : Rates)

def bias := ∫ x, t.f x * w.volumeJac (t.height x) ∂μ

theorem bias_identity :
    let m := t.data w
    t.bias w = 3*(w.p+w.q)*m.entry 1 0 + (-5*w.q)*m.entry 2 0 +
      ((1-w.p)/4)*m.entry 0 1 + (3*(w.p+w.q)/4)*m.entry 1 1 +
      (-5*w.q/4)*m.entry 2 1 := by
  let m := t.data w
  have ia := ((m.unit 1 0).int μ).const_mul (3*(w.p+w.q))
  have ib := ((m.unit 2 0).int μ).const_mul (-5*w.q)
  have ic := ((m.unit 0 1).int μ).const_mul ((1-w.p)/4)
  have id := ((m.unit 1 1).int μ).const_mul (3*(w.p+w.q)/4)
  have ie := ((m.unit 2 1).int μ).const_mul (-5*w.q/4)
  have iz := ((m.unit 0 0).int μ).const_mul (1-w.p)
  dsimp only
  have hz : (1-w.p)*m.entry 0 0 = 0 := by rw [show m.entry 0 0 = 0 from t.centered w,mul_zero]
  suffices h : t.bias w = (3*(w.p+w.q)*m.entry 1 0 + (-5*w.q)*m.entry 2 0 +
      ((1-w.p)/4)*m.entry 0 1 + (3*(w.p+w.q)/4)*m.entry 1 1 +
      (-5*w.q/4)*m.entry 2 1) + (1-w.p)*m.entry 0 0 by
    simpa only [hz,add_zero] using h
  unfold bias Mixed.entry
  rw [← integral_const_mul,← integral_const_mul,← integral_const_mul,
    ← integral_const_mul,← integral_const_mul,← integral_const_mul,
    ← integral_add' ia ib,← integral_add' (ia.add ib) ic,← integral_add' ((ia.add ib).add ic) id,
    ← integral_add' (((ia.add ib).add ic).add id) ie,
    ← integral_add' ((((ia.add ib).add ic).add id).add ie) iz]
  apply integral_congr_ae
  refine ae_of_all _ fun x => ?_
  simp only [Pi.add_apply,m,Mixed.test,data,Rates.volumeJac,Rates.a,Rates.u]
  ring

theorem bias_bound : |t.bias w| ≤ √(b-1)/2 := by
  let r := √(b-1)
  let m := t.data w
  have prod (u : ℝ) (i j : ℕ) : |u*m.entry i j| ≤ |u| * r := by
    rw [abs_mul]
    exact mul_le_mul_of_nonneg_left (t.mixed w i j) (abs_nonneg _)
  have sum (x y A B : ℝ) (hx : |x| ≤ A) (hy : |y| ≤ B) :
      |x+y| ≤ A+B := (abs_add_le _ _).trans (add_le_add hx hy)
  rw [t.bias_identity w]
  refine (sum _ _ _ _ (sum _ _ _ _ (sum _ _ _ _ (sum _ _ _ _
    (prod _ _ _) (prod _ _ _)) (prod _ _ _)) (prod _ _ _)) (prod _ _ _)).trans ?_
  obtain ⟨l,h,bp,_⟩ := w.coeff
  have p := l.trans h
  rw [abs_of_nonneg (by positivity : 0 ≤ 3*(w.p+w.q)),
    abs_of_nonpos (by linarith : -5*w.q ≤ 0),
    abs_of_nonneg (by linarith : 0 ≤ (1-w.p)/4),
    abs_of_nonneg (by positivity : 0 ≤ 3*(w.p+w.q)/4),
    abs_of_nonpos (by linarith : -5*w.q/4 ≤ 0)]
  have hr : 0 ≤ r := Real.sqrt_nonneg _
  change _ ≤ r/2
  linarith [mul_le_mul_of_nonneg_right bp hr,mul_le_mul_of_nonneg_right h hr,
    mul_nonneg p hr]

end Sampling

end SymmetryOrder.Rate.Shape.Sharp
