import SymmetryOrder.Rate.OptimalPair
import SymmetryOrder.Rate.Physical

noncomputable section

open Real Set MeasureTheory Filter Topology
open scoped ENNReal

namespace SymmetryOrder.Rate.Shape.Sharp

/-!
# Two late even gains determine the optimized total

Use the volume scale and an equatorial angular rod. The decoder has
no input for the shear, its sign or the selected minimizing axis.
-/

open Prediction

def inferred (v p : ℝ) :=
  if v ≤ p then 1+v^2-2/3*v*(p-v)-16/15*(p-v)^2 else 1+p^2

def report (ρ G i s t : ℝ) :=
  ρ/G * inferred (√(squared i s)) (√(squared i t))

theorem branches (w : Rates) : inferred w.v (w.v+w.s) = w.target ∧
    inferred w.v (w.v-w.s) = w.reverse := by
  unfold inferred Rates.reverse
  rw [if_pos (by linarith [w.nonneg] : w.v ≤ w.v+w.s),w.exact_form.1]
  constructor
  · ring
  · split
    · have h : w.s = 0 := by linarith [w.nonneg]
      rw [h]
      ring
    · rfl

variable {A B D : Type*} [AddCommGroup A] [AddCommGroup B] [AddCommGroup D]
    [Module ℝ A] [Module ℝ B] [Module ℝ D]
    {P : Experiment A} {Q : Experiment B} {U : Experiment D} {z : ℝ}

theorem read (l : Link P Q U) (h : 0 < reference Q z) (w : Rates) (ρ G : ℝ) :
    let E := report ρ G (reference Q z) (U.even w.v)
    E (U.even (w.v+w.s)) = ρ/G*w.target ∧ E (U.even (w.v-w.s)) = ρ/G*w.reverse := by
  have e (x : ℝ) (hx : 0 ≤ x) : √(squared (reference Q z) (U.even x)) = x := by
    rw [(l.decode h x).2.2,Real.sqrt_sq hx]
  dsimp only [report]
  rw [e _ w.speeds.1,e _ (add_nonneg w.speeds.1 w.nonneg),
    e _ (by linarith [w.nonneg,w.ordered] : 0 ≤ w.v-w.s),(branches w).1,(branches w).2]
  exact ⟨rfl,rfl⟩

section History

variable {H J : Type*} [CStarAlgebra H] [po : PartialOrder H] [so : StarOrderedRing H]
    [Ring J] [StarRing J] [Algebra ℝ J] [StarModule ℝ J]
    (p q : State H) (j : ℝ → J →⋆ₐ[ℝ] H)
    (unique : ∀ t, Tomography.determines (j t)) (sep : Tomography.distinguish p q)
    {Y L : Type*} [MeasurableSpace L] {S : Family Y L} (d : S.Axes)
    (w : Rates) (c : S.smooth w) {ρ G : ℝ} (hr : 0 < ρ) (hg : 0 < G)

include po so unique sep d c hr hg

theorem from_two (r z t : ℝ) :
    let i := reference (detector p q j r) z
    let s := (detector p q j t).even
    let E := report ρ G i (s w.v)
    0 < i ∧ (∀ u y, i = reference (detector p q j u) y) ∧
      S.E w (ρ/(2*G)) 1 = ENNReal.ofReal (E (s (w.v+w.s))) ∧
      S.E w (ρ/(2*G)) (-1) = ENNReal.ofReal (E (s (w.v-w.s))) := by
  have hp := Tomography.anchor p q j unique sep r z
  have l := transport p q j (fun u => Tomography.complete (j u) Tomography.cstar
    (unique u) _) r t
  obtain ⟨a,b⟩ := read l hp w ρ G
  have f := Family.two_speed d w hr hg c
  refine ⟨hp,fun u y => Tomography.all_gains p q j unique r u z y,?_,?_⟩
  · rw [a,w.exact_form.1]
    exact f.1
  · rw [b]
    exact f.2

end History

end SymmetryOrder.Rate.Shape.Sharp
