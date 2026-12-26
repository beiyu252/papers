import SymmetryOrder.Gravity.ClosedMetric

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Radial.Closed.World

/-!
# The full four-dimensional Killing equation for the closed example

Restriction to an equatorial meridian only takes place after writing
the Lie derivative in the four-coordinate chart. All components may
depend on both angles. A global timelike Killing field would restrict
to one here.
-/

open Real Frame Frame.Axis

abbrev Event := (ℝ × ℝ) × (ℝ × ℝ)
abbrev Field := Axis → Event → ℝ

def patch (p : Event) :=
  p.1.2 ∈ Ioo (0:ℝ) π ∧ p.2.1 ∈ Ioo (0:ℝ) π ∧ p.2.2 ∈ Ioo (-π) π

def partialD (f : Event → ℝ) (p : Event) : Axis → ℝ
  | time => deriv (fun u => f ((u,p.1.2),p.2)) p.1.1
  | ray => deriv (fun u => f ((p.1.1,u),p.2)) p.1.2
  | pol => deriv (fun u => f (p.1,(u,p.2.2))) p.2.1
  | azi => deriv (fun u => f (p.1,(p.2.1,u))) p.2.2

variable (W : World)

def coeff (i : Axis) (p : Event) :=
  W.spacetime.component p.1.1 p.1.2 p.2.1 i

def metric (i j : Axis) (p : Event) := if i = j then W.coeff i p else 0

/-- Coordinate formula for the Lie derivative of a covariant 2-tensor. -/
def lie (X : Field) (p : Event) (i j : Axis) :=
  sum4 (fun k =>
    X k p * partialD (W.metric i j) p k +
    W.metric k j p * partialD (X k) p i +
    W.metric i k p * partialD (X k) p j)

def normSq (X : Field) (p : Event) :=
  sum4 (fun i => W.coeff i p * (X i p)^2)

def Killing (X : Field) :=
  ∀ p, patch p → (∀ i, ContDiffAt ℝ 2 (X i) p) ∧ ∀ i j, W.lie X p i j = 0

def equator (z : ℝ × ℝ) : Event := (z,(π/2,0))

lemma inside (t : ℝ) {x : ℝ} (hx : x ∈ Ioo (0:ℝ) π) : patch (equator (t,x)) :=
  ⟨hx,⟨by change 0 < π/2; positivity,by change π/2 < π; linarith [pi_pos]⟩,
    ⟨neg_lt_zero.mpr pi_pos,pi_pos⟩⟩

lemma pullback {X : Field} (h : W.Killing X)
    (i : Axis) (t : ℝ) {x : ℝ} (hx : x ∈ Ioo (0:ℝ) π) :
    ContDiffAt ℝ 2 (X i ∘ equator) (t,x) := by
  have he : ContDiffAt ℝ 2 equator (t,x) :=
    contDiffAt_id.prodMk contDiffAt_const
  exact ((h _ (inside t hx)).1 i).comp _ he

theorem necessary {X : Field} (h : W.Killing X) :
    W.KillingEntries (X time ∘ equator) (X ray ∘ equator) := by
  have ht (i : Axis) (t : ℝ) {x : ℝ} (hx : x ∈ Ioo (0:ℝ) π) :
      Chart.time (X i ∘ equator) t x = partialD (X i) (equator (t,x)) time :=
    (Chart.time_deriv ((W.pullback h i t hx).differentiableAt (by norm_num))).deriv.symm
  have hx' (i : Axis) (t : ℝ) {x : ℝ} (hx : x ∈ Ioo (0:ℝ) π) :
      Chart.space (X i ∘ equator) t x = partialD (X i) (equator (t,x)) ray :=
    (Chart.space_deriv ((W.pullback h i t hx).differentiableAt (by norm_num))).deriv.symm
  refine ⟨fun t _ hx => W.pullback h _ t hx,fun t _ hx =>
    (W.pullback h _ t hx).differentiableAt (by norm_num),?_,?_,?_⟩
  · intro t x hx
    have he := (h _ (inside t hx)).2 time time
    rw [ht _ _ hx]
    simp [lie,sum4,metric,coeff,spacetime,MetricChart.component,partialD,equator] at he
    unfold gtt
    simp only [Function.comp_apply,partialD,equator,deriv.fun_neg]
    linarith only [he]
  · intro t x hx
    have he := (h _ (inside t hx)).2 time ray
    rw [ht _ _ hx,hx' _ _ hx]
    simp [lie,sum4,metric,coeff,spacetime,MetricChart.component,partialD,equator] at he
    simp only [gtt,partialD,equator]
    linarith only [he]
  intro t x hx
  have he := (h _ (inside t hx)).2 ray ray
  rw [hx' _ _ hx]
  simp [lie,sum4,metric,coeff,spacetime,MetricChart.component,partialD,equator] at he
  simp only [partialD,equator]
  rw [he.resolve_left W.size.ne',mul_zero]

theorem no_timelike_killing :
    ¬ ∃ X : Field, W.Killing X ∧ ∀ p, patch p → W.normSq X p < 0 := by
  rintro ⟨X,h,ht⟩
  let U := fun z => W.r z.2 * X pol (equator z)
  let V := fun z => W.r z.2 * X azi (equator z)
  apply (W.necessary h).not_timelike U V
  intro t x hx
  have he := ht _ (inside t hx)
  simpa only [normSq,sum4,coeff,MetricChart.component,spacetime,equator,
    sin_pi_div_two,mul_one,U,V,gtt,Function.comp_apply,mul_pow] using he

/-- One universe realizes the spatial, dynamical and counting statements. -/
theorem full_counterexample {a G : ℝ} (ha : 0 < a) (hg : 0 < G) :
    ∃ W : World, W.a = a ∧ W.G = G ∧ W.model ∧
      (∀ u v x θ i, i ≠ time →
        W.spacetime.component u x θ i = W.spacetime.component v x θ i) ∧
      (∀ t x θ, x ∈ Ioo (0:ℝ) π → sin θ ≠ 0 →
        let E := W.spacetime.einstein t x θ
        E time time = 8*π*W.G*W.density ∧
        E ray ray = 8*π*W.G*W.pressure t x ∧
        E pol pol = 8*π*W.G*W.pressure t x ∧
        E azi azi = 8*π*W.G*W.pressure t x ∧
        (∀ i j, i ≠ j → E i j = 0) ∧ |W.pressure t x| < W.density) ∧
      (¬ ∃ X : Field, W.Killing X ∧ ∀ p, patch p → W.normSq X p < 0) ∧
      (¬ ∃! m : ℝ, 0 < m ∧ W.extendsTo m) := by
  obtain ⟨W,h₁,h₂,hm⟩ := Closed.counterexample ha hg
  exact ⟨W,h₁,h₂,hm,W.static_space,fun t _ _ hx hs => W.component_equations t hx hs,
    W.no_timelike_killing,W.not_unique⟩

end Radial.Closed.World

end SymmetryOrder

end
