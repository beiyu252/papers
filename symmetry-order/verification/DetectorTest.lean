import DetectorTails

/-!
# When pointwise control survives every bounded readout

Tightness is necessary as well as sufficient for the entire class
of spatial tests. Necessity uses only binary tests that eventually
vanish at each fixed station. It does not claim that every non-tight
scan sees one specified experimental pulse.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false

namespace Calibration
open Real Moving

namespace Sampling
variable (P : ℕ → Detector)

def tight := ∀ ε > (0:ℝ), ∃ k, ∀ n, (P n).tail k < ε

def detects :=
  ∀ f : ℕ → ℕ → ℝ, (∀ n, bounded (f n)) →
    (∀ j, Tendsto (fun n => f n j) atTop (𝓝 0)) →
    Tendsto (fun n => (P n).mean (f n)) atTop (𝓝 0)

theorem fixed (Q : Detector) : tight (fun _ => Q) := by
  intro ε e
  obtain ⟨k,h⟩ := (Q.normal.eventually (gt_mem_nhds e)).exists
  exact ⟨k,fun _ => h⟩

theorem stable (h : tight P) : detects P := by
  intro f a b
  apply tendsto_order.mpr
  constructor
  · intro c y
    exact Eventually.of_forall fun n => y.trans_le ((P n).positive (a n))
  intro ε e
  have d := half_pos e
  obtain ⟨k,z⟩ := h (ε/2) d
  have u : ∀ᶠ n in atTop, ∀ j ∈ Finset.range k, f n j < ε/2 :=
    (Finset.eventually_all _).mpr fun j _ => (b j).eventually (gt_mem_nhds d)
  filter_upwards [u] with n m
  have t := (P n).truncate k (a n) d.le (fun j y => (m j (Finset.mem_range.mpr y)).le)
  exact lt_of_le_of_lt t (by linarith [z n])

theorem necessary (h : detects P) : tight P := by
  classical
  by_contra bad
  unfold tight at bad
  push_neg at bad
  obtain ⟨ε,p,b⟩ := bad
  choose u z using b
  let f (n j : ℕ) : ℝ := if ∃ r ≤ j, u r = n then 1 else 0
  have a (n : ℕ) : bounded (f n) := by
    intro j
    unfold f
    split <;> simp
  have s (j : ℕ) : Tendsto (fun n => f n j) atTop (𝓝 0) := by
    have e : ∀ᶠ n in atTop, ∀ r ∈ Iic j, u r < n :=
      (finite_Iic _).eventually_all.mpr fun r _ => eventually_gt_atTop _
    apply tendsto_const_nhds.congr'
    filter_upwards [e] with n l
    exact (if_neg (by
      rintro ⟨r,k,d⟩
      exact (l r k).ne d) : f n j = 0).symm
  have x := (h f a s).eventually (gt_mem_nhds p)
  obtain ⟨m,y⟩ := eventually_atTop.mp x
  have l : ∀ᶠ k in atTop, ∀ n ∈ Iio m, (P n).tail k < ε :=
    (finite_Iio _).eventually_all.mpr fun n _ => (P n).normal.eventually (gt_mem_nhds p)
  obtain ⟨k,t⟩ := l.exists
  have r : m ≤ u k := le_of_not_gt (fun c => (t _ c).not_ge (z k))
  have w : (P (u k)).tail k ≤ (P (u k)).mean (f (u k)) := by
    refine (P (u k)).compare (binary _) (a _) (fun j => ?_)
    by_cases c : k ≤ j
    · rw [far,if_pos c]
      exact (if_pos (show ∃ r ≤ j, u r = u k from ⟨k,c,rfl⟩)).symm.le
    rw [far,if_neg c]
    exact (a _ _).1
  exact (show (P (u k)).mean (f (u k)) < ε from y _ r).not_ge ((z k).trans w)

theorem criterion : tight P ↔ detects P := ⟨stable P,necessary P⟩

end Sampling

end Calibration
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Calibration.Sampling.fixed
#print axioms SymmetryOrder.Controller.Calibration.Sampling.stable
#print axioms SymmetryOrder.Controller.Calibration.Sampling.necessary
#print axioms SymmetryOrder.Controller.Calibration.Sampling.criterion
