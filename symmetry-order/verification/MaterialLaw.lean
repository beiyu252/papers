import LapseBounds

/-!
# When directional work prevents a missing past boundary

The central clock is normalized. Its spatial gradient can change
continuously in time. No time translation, asymptotic metric condition,
energy conservation or solution map is given in the hypotheses.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false
variable {A : Type*} [CStarAlgebra A]

namespace Material
open Real Intrinsic Intrinsic.Spherical Directional.Berger Index

def distance (x : ℝ) := log (1+log (1+x))

theorem distance_deriv {x : ℝ} (h : 0 ≤ x) :
    HasDerivAt distance (1/ruler x) x := by
  have a : 0 < 1+x := by positivity
  have b := log_nonneg (show 1 ≤ 1+x by linarith)
  have u := ((((hasDerivAt_id' x).const_add 1).log a.ne').const_add 1).log
    (show 1+log (1+x) ≠ 0 by positivity)
  simpa only [div_div,ruler] using u

theorem distant : Tendsto distance atTop atTop := by
  have a : Tendsto (fun x : ℝ => 1+x) atTop atTop :=
    tendsto_atTop_mono (f := id) (fun x => le_add_of_nonneg_left zero_le_one) tendsto_id
  exact (tendsto_log_atTop.comp a).comp (tendsto_log_atTop.comp a)

structure Timeline where
  slice : ℝ → Profile
  center : Continuous (fun t => (slice t).v 0)

namespace Timeline
variable (R : Timeline) {q : ℝ}

def fields (q : ℝ) := ∀ t, (R.slice t).field q

def coupled (q : ℝ) (S : ℝ → ℝ → Sample A) (u c : ℝ → ℝ → ℝ) :=
  ∀ t, (R.slice t).coupled q (S t) (u t) (c t)

theorem solve {S : ℝ → ℝ → Sample A} {u c : ℝ → ℝ → ℝ} (h : R.coupled q S u c) :
    R.fields q ∧ ∀ t x, 0 ≤ x → (S t x).density = 1 :=
  ⟨fun t => (((R.slice t).equivalent q _ _ _).mp (h t)).2,
    fun t => (((R.slice t).equivalent q _ _ _).mp (h t)).1⟩

/-- Parametrized by increasing proper distance, so time goes backwards. -/
def inward (τ : ℝ → ℝ) (x : ℝ) :=
  ∃ v : ℝ, HasDerivAt τ v x ∧ v ≤ 0 ∧ -((R.slice (τ x)).N x)^2 * v^2 + 1 ≤ 0

def capture := ∀ τ x, 0 ≤ x → (∀ y ≥ x, R.inward τ y) → ∃ y ≥ x, τ y ≤ 0

theorem bounded (a : ℝ) :
    ∃ s : ℝ, 0 ≤ s ∧ ∀ t ∈ Icc 0 a, (R.slice t).v 0 ≤ s := by
  obtain ⟨s,h⟩ := (isCompact_Icc (a := 0) (b := a)).bddAbove_image R.center.continuousOn
  exact ⟨max 0 s,le_max_left ..,fun t ht =>
    (h (mem_image_of_mem _ ht)).trans (le_max_right ..)⟩

theorem gradient {τ : ℝ → ℝ} {x : ℝ} (hx : 0 ≤ x) (h : R.inward τ x) :
    ∃ v, HasDerivAt τ v x ∧ 1 ≤ -v * (R.slice (τ x)).N x := by
  obtain ⟨v,d,s,k⟩ := h
  refine ⟨v,d,le_of_sq_le_sq ?_ (mul_nonneg (neg_nonneg.mpr s)
    ((R.slice _).future _ hx).le)⟩
  rw [mul_pow,neg_sq]
  linarith only [k]

theorem monotone {τ : ℝ → ℝ} {x y : ℝ} (h : ∀ z ≥ x, R.inward τ z) (hy : x ≤ y) :
    τ y ≤ τ x := by
  simpa using ceiling (w := 0) hy τ (by
    intro z hz
    obtain ⟨v,d,p,_⟩ := h z hz.1
    exact ⟨v,d,p⟩)

theorem length {s x y : ℝ} {τ : ℝ → ℝ}
    (f : R.fields q) (p : 2 ≤ q) (hx : 0 ≤ x) (hy : x ≤ y)
    (h : ∀ z ∈ Icc x y, R.inward τ z ∧ (R.slice (τ z)).v 0 ≤ s) :
    distance y - distance x ≤ factor s * (τ x-τ y) := by
  apply compare hy (fun z => distance z - distance x) (fun z => factor s * (τ x-τ z))
    (by simp)
  intro z hz
  obtain ⟨u,w⟩ := h z hz
  have r := hx.trans hz.1
  obtain ⟨v,d,e⟩ := R.gradient r u
  refine ⟨_,_,(distance_deriv r).sub_const _,(d.const_sub _).const_mul _,?_⟩
  have g := (R.slice (τ z)).future z r
  have a := (R.slice (τ z)).moderate (f _) p r w
  have l : 0 ≤ -v := nonneg_of_mul_nonneg_left (zero_le_one.trans e) g
  rw [div_le_iff₀ (ruler_pos r)]
  linarith only [e,mul_le_mul_of_nonneg_left a l]

theorem complete (f : R.fields q) (p : 2 ≤ q) : R.capture := by
  intro τ x hx h
  by_contra! u
  obtain ⟨s,hs,b⟩ := R.bounded (τ x)
  have v : 0 < factor s := lt_trans (by norm_num) (factor_gt hs)
  obtain ⟨y,w,k⟩ := ((eventually_ge_atTop x).and (distant.eventually
    (eventually_gt_atTop (distance x + factor s * τ x)))).exists
  have a := R.length f p hx w (τ := τ) (s := s)
    (fun z hz => ⟨h z hz.1,b _ ⟨(u z hz.1).le,R.monotone h hz.1⟩⟩)
  linarith only [k,a,mul_pos v (u y w)]

end Timeline

/-- A timelike witness, independent of the boundary data at the center. -/
def stream (q x : ℝ) := 4*cost q/exponent q * exp (-(exponent q*log (x/4)))

theorem stream_deriv {q x : ℝ} (h : q < 2) (a : 0 < x) :
    HasDerivAt (stream q) (-(4*cost q/(x*boost q x))) x := by
  have e := ((((hasDerivAt_id' x).div_const 4).log
    (show x/4 ≠ 0 by positivity)).const_mul (exponent q)).neg.exp
  convert e.const_mul (4*cost q/exponent q) using 1
  rw [boost,Pi.neg_apply,exp_neg]
  have := exponent_pos h
  field_simp

theorem stream_pos {q : ℝ} (h : q < 2) (x : ℝ) : 0 < stream q x :=
  mul_pos (div_pos (mul_pos (by norm_num) (cost_gt h)) (exponent_pos h)) (exp_pos _)

theorem stream_limit {q : ℝ} (h : q < 2) : Tendsto (stream q) atTop (𝓝 0) := by
  have d : Tendsto (fun x : ℝ => x/4) atTop atTop := tendsto_id.atTop_div_const (by norm_num)
  have e := (tendsto_log_atTop.comp d).const_mul_atTop (exponent_pos h)
  have a := tendsto_exp_atBot.comp (tendsto_neg_atTop_atBot.comp e)
  simpa only [mul_zero] using a.const_mul (4*cost q/exponent q)

namespace Timeline
variable (R : Timeline) {q : ℝ}

theorem entry (f : R.fields q) (h : q < 2) {x : ℝ} (hx : 2 ≤ x) :
    ∃ v, HasDerivAt (stream q) v x ∧ v < 0 ∧
      -((R.slice (stream q x)).N x)^2 * v^2+1 < 0 := by
  have t : 0 < x := by linarith
  have e : 0 < x * boost q x := mul_pos t (exp_pos _)
  have a := (R.slice (stream q x)).steep (f _) h hx
  have b : 0 < 4*cost q/(x*boost q x) :=
    div_pos (mul_pos (by norm_num) (cost_gt h)) e
  have c : 2 ≤ (R.slice (stream q x)).N x * (4*cost q/(x*boost q x)) := by
    rw [← mul_div_assoc,le_div_iff₀ e]
    linarith only [a]
  refine ⟨_,stream_deriv h t,neg_neg_of_pos b,?_⟩
  rw [neg_sq,neg_mul,← mul_pow]
  nlinarith only [c]

theorem escape (f : R.fields q) (h : q < 2) : ¬R.capture := by
  intro k
  obtain ⟨x,_,c⟩ := k (stream q) 2 (by norm_num) (fun y hy => by
    obtain ⟨v,d,p,l⟩ := R.entry f h hy
    exact ⟨v,d,p.le,l.le⟩)
  exact (stream_pos h x).not_ge c

theorem threshold (f : R.fields q) : R.capture ↔ 2 ≤ q :=
  ⟨fun a => le_of_not_gt (fun h => R.escape f h a),R.complete f⟩

theorem gravitational {S : ℝ → ℝ → Sample A} {u c : ℝ → ℝ → ℝ}
    (h : R.coupled q S u c) : R.capture ↔ 2 ≤ q :=
  R.threshold (R.solve h).1

end Timeline

end Material
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Material.distance_deriv
#print axioms SymmetryOrder.Controller.Material.distant
#print axioms SymmetryOrder.Controller.Material.Timeline.solve
#print axioms SymmetryOrder.Controller.Material.Timeline.bounded
#print axioms SymmetryOrder.Controller.Material.Timeline.gradient
#print axioms SymmetryOrder.Controller.Material.Timeline.monotone
#print axioms SymmetryOrder.Controller.Material.Timeline.length
#print axioms SymmetryOrder.Controller.Material.Timeline.complete
#print axioms SymmetryOrder.Controller.Material.stream_deriv
#print axioms SymmetryOrder.Controller.Material.stream_pos
#print axioms SymmetryOrder.Controller.Material.stream_limit
#print axioms SymmetryOrder.Controller.Material.Timeline.entry
#print axioms SymmetryOrder.Controller.Material.Timeline.escape
#print axioms SymmetryOrder.Controller.Material.Timeline.threshold
#print axioms SymmetryOrder.Controller.Material.Timeline.gravitational
