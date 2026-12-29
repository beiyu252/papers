import DetectorTest

/-!
# Causal coverage is equivalent to stability of distributed probes

A route couples two sampling laws by any countable common random
index. The index is free to correlate origin with destination.
The support is tested by actual membership in the propagation cone.
The reverse implication already follows from point detectors.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false

namespace Calibration
open Real Moving

namespace Sampling
open Network

def route (G : Layout) (T : ℝ) (p q : Detector) :=
  ∃ (r : Detector) (a b : ℕ → ℕ),
    (∀ i, 0 < r.w i → G.Reach (a i) T (b i)) ∧
    (∀ k, p.tail k = r.mean (far k ∘ a)) ∧
    (∀ k, q.tail k = r.mean (far k ∘ b))

variable (G : Layout) {T : ℝ} {P Q : ℕ → Detector}

theorem atomic {v w : ℕ} (h : G.Reach v T w) :
    route G T (Detector.point v) (Detector.point w) := by
  refine ⟨Detector.point 0,fun _ => v,fun _ => w,fun _ _ => h,?_,?_⟩ <;>
    intro k <;> rw [Detector.tail,Detector.sample,Detector.sample] <;> rfl

theorem uniform (c : G.covered) (T : ℝ) (k : ℕ) :
    ∃ m, ∀ p q, route G T p q → q.tail m ≤ p.tail k := by
  obtain ⟨l,b⟩ := (G.finite_ball c (finite_Iio k) T).bddAbove
  refine ⟨l+1,?_⟩
  rintro p q ⟨r,x,y,h,e,z⟩
  rw [e,z,Detector.mean,Detector.mean]
  refine (r.exists_sum (f := far (l+1) ∘ y) (fun _ => binary _ _)).tsum_le_tsum
    (fun j => ?_) (r.exists_sum (f := far k ∘ x) (fun _ => binary _ _))
  rcases (r.pos j).eq_or_lt with a|a
  · rw [← a,zero_mul,zero_mul]
  apply mul_le_mul_of_nonneg_left _ a.le
  simp only [Function.comp_apply]
  by_cases u : k ≤ x j
  · rw [show far k (x j) = 1 from if_pos u]
    exact (binary _ _).2
  have m : y j ≤ l := b (show y j ∈ G.ball (Iio k) T from ⟨x j,not_le.mp u,h j a⟩)
  rw [show far (l+1) (y j) = 0 from if_neg (by omega)]
  exact (binary _ _).1

theorem transport (c : G.covered) (a : tight P) (r : ∀ n, route G T (P n) (Q n)) :
    tight Q := by
  intro ε z
  obtain ⟨k,h⟩ := a ε z
  obtain ⟨m,b⟩ := uniform G c T k
  exact ⟨m,fun n => lt_of_le_of_lt (b _ _ (r n)) (h n)⟩

theorem lost {x : ℕ → ℕ} (e : Tendsto x atTop atTop) :
    ¬tight (fun n => Detector.point (x n)) := by
  intro h
  obtain ⟨k,a⟩ := h 1 one_pos
  obtain ⟨n,z⟩ := (e.eventually (eventually_ge_atTop k)).exists
  have p := a n
  rw [Detector.tail,Detector.sample,far,if_pos z] at p
  exact lt_irrefl _ p

theorem equivalent :
    G.covered ↔ ∀ (t : ℝ) (p q : ℕ → Detector),
      tight p → (∀ n, route G t (p n) (q n)) → detects q := by
  refine ⟨fun c _ _ _ a r => stable _ (transport G c a r),?_⟩
  intro h
  apply G.coverage
  intro v t
  by_contra e
  have z : (G.ball {v} t).Infinite := e
  choose w a d using z.exists_gt
  have j (n : ℕ) : route G t (Detector.point v) (Detector.point (w n)) := by
    obtain ⟨x,r,b⟩ := a n
    rw [mem_singleton_iff] at r
    rw [← r]
    exact atomic G b
  have c := h t (fun _ => Detector.point v) (fun n => Detector.point (w n)) (fixed _) j
  exact lost (tendsto_atTop_mono (f := id) (fun n => (d n).le) tendsto_id)
    (necessary _ c)

end Sampling

end Calibration
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Calibration.Sampling.atomic
#print axioms SymmetryOrder.Controller.Calibration.Sampling.uniform
#print axioms SymmetryOrder.Controller.Calibration.Sampling.transport
#print axioms SymmetryOrder.Controller.Calibration.Sampling.lost
#print axioms SymmetryOrder.Controller.Calibration.Sampling.equivalent
