import SymmetryOrder.Rate.RoundEvent
import SymmetryOrder.Rate.PairDecoder

noncomputable section

open Real Set MeasureTheory Filter Topology
open scoped ENNReal

namespace SymmetryOrder.Rate.Shape.Sharp

/-!
# From calibrated gains at two actual rods to the optimized energy

The two settings use squared radial projection fractions 1/3 and
zero on the equator. The sign of the common time orientation need
not be communicated. Both expansion and contraction are included.
-/

open Lens Prediction

variable {P : Type} [Motion P] (p : P) (w : Rates) {t k τ : ℝ}

theorem reversed (ht : τ^2 = 1) (hv : speed p t = τ*w.v)
    (hs : anisotropy p t = τ*(k*w.s)) :
    cutSignal p t = w.curvature k := by
  funext b
  rw [polar]
  unfold angularRate Rates.curvature Rates.angular
  rw [hv,hs]
  linear_combination ((w.v+k*w.s*(1-b.x^2))*
    (w.v+k*w.s*(1-b.x^2)-3*k*w.s*(b.u^2+b.v^2)))*ht

theorem two_rods (ha : 0 < scale p t) (hf : f p t = 0) :
    probe p t (π/2) (1/3) = speed p t ∧
    probe p t (π/2) 0 = speed p t + anisotropy p t := by
  rw [rod_read p ha hf,rod_read p ha hf]
  unfold coefficient
  rw [sin_pi_div_two]
  constructor <;> ring

variable {A B : Type*} [CStarAlgebra A] [po : PartialOrder A] [so : StarOrderedRing A]
    [Ring B] [StarRing B] [Algebra ℝ B] [StarModule ℝ B]
    (m n : State A) (j : ℝ → B →⋆ₐ[ℝ] A)
    (unique : ∀ u, Tomography.determines (j u)) (sep : Tomography.distinguish m n)
    {Y L : Type*} [MeasurableSpace L] (S : Family Y L)
    (d : S.Axes) (c : S.smooth w) {G : ℝ} (hg : 0 < G)

include po so unique sep d c hg

theorem physical (ha : 0 < scale p t) (hf : f p t = 0)
    (ht : τ^2 = 1) (hv : speed p t = τ*w.v)
    (hk : k = 1 ∨ k = -1) (hs : anisotropy p t = τ*(k*w.s)) (r z : ℝ) :
    let i := reference (detector m n j r) z
    let s := (detector m n j t).even
    let E := report (scale p t) G i (s (probe p t (π/2) (1/3))) (s (probe p t (π/2) 0))
    0 < i ∧ (∀ u x, i = reference (detector m n j u) x) ∧
    0 < E ∧ event S p G t = ENNReal.ofReal E ∧ value S p G t = E := by
  have hp := Tomography.anchor m n j unique sep r z
  have l := transport m n j (fun u => Tomography.complete (j u) Tomography.cstar
    (unique u) _) r t
  have decode (x : ℝ) (hx : 0 ≤ x) :
      √(squared (reference (detector m n j r) z) ((detector m n j t).even (τ*x))) = x := by
    rw [(l.decode hp _).2.2,mul_pow,ht,one_mul,Real.sqrt_sq hx]
  have eq : event S p G t = S.E w (scale p t/(2*G)) k := by
    unfold event
    rw [reversed p w ht hv hs]
    rfl
  have e := Family.two_speed d w ha hg c
  rw [← w.exact_form.1] at e
  obtain ⟨a,b⟩ := two_rods p ha hf
  refine ⟨hp,fun u x => Tomography.all_gains m n j unique r u z x,?_⟩
  have pos : 0 < w.target := by linarith [w.sizes.1]
  have rev : 0 < w.reverse := by unfold Rates.reverse; positivity
  dsimp only [value,report]
  rw [a,b,hv,hs,← mul_add,decode _ w.speeds.1,eq]
  rcases hk with h|h
  · rw [h,one_mul,decode _ (add_nonneg w.speeds.1 w.nonneg),(branches w).1,e.1,
      ENNReal.toReal_ofReal (by positivity)]
    exact ⟨by positivity,rfl,rfl⟩
  · rw [h,neg_one_mul,← sub_eq_add_neg,decode _ (by linarith [w.ordered,w.nonneg] :
      0 ≤ w.v-w.s),(branches w).2,e.2]
    change 0 < scale p t/G*w.reverse ∧ _ ∧
      (ENNReal.ofReal (scale p t/G*w.reverse)).toReal = _
    exact ⟨by positivity,rfl,ENNReal.toReal_ofReal (by positivity)⟩

end SymmetryOrder.Rate.Shape.Sharp
