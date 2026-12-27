import SymmetryOrder.Kasner.Bounds

noncomputable section

open Real Set
open scoped ENNReal

namespace SymmetryOrder.Kasner.FlatSweep

/-!
# Parallel and corrugated tori in the same expanding slice

The lift of a parallel leaf has zero slope. Its physical tangent
plane, area weight and area radius coincide with the first graph.
The calibration rule may still vary with both coordinates.
-/

open Rate Rate.Directions

def lift (_x v : ℝ) := v

theorem covers (x z : ℝ) (hz : z ∈ Icc 0 (2*π)) :
    (∃! v, v ∈ Icc 0 (2*π) ∧ lift x v = z) ∧
    (∀ v, HasDerivAt (lift x) 1 v ∧ HasDerivAt (fun y => lift y v) 0 x) := by
  refine ⟨⟨z,⟨hz,rfl⟩,fun _ h => h.2⟩,fun v => ?_⟩
  exact ⟨hasDerivAt_id' v,hasDerivAt_const x v⟩

variable (P : Powers) (t : ℝ)

def rad := √(π * scale P.p t * scale P.q t)

def mass (L : ℝ → ℝ → Rule) (v : ℝ) :=
  Leaf.avg (fun x => Surface.evaluate P t (rad P t) 0 0 (L v x))

def tested (G : ℝ) (L : ℝ → ℝ → Rule) := ∀ v x, Tests G (rad P t) (L v x)

theorem available (G : ℝ) : ∃ L, tested P t G L :=
  ⟨fun _ _ => answer G (rad P t),fun _ _ => tests _ _⟩

theorem profile {G : ℝ} {L : ℝ → ℝ → Rule} (test : tested P t G L) (v : ℝ) :
    mass P t L v = unitFactor G t (scale P.p t) (scale P.q t) * P.q * P.p := by
  have h : (fun x => Surface.evaluate P t (rad P t) 0 0 (L v x)) =
      fun _ : ℝ => (rad P t)^3/(2*G) * Surface.curv P t 0 * 1 := by
    funext x
    rw [mul_one,Surface.calibrated (test v x)]
  rw [mass,h,Leaf.mult,Leaf.one,mul_one,Surface.curv,Surface.H,rad,unitFactor]
  simp only [rate,zero_pow (by decide : 2 ≠ 0),zero_mul,add_zero,div_one]
  ring

theorem zero {G : ℝ} {L : ℝ → ℝ → Rule} (test : tested P t G L) :
    total (mass P t L) (Icc 0 (2*π)) = 0 := by
  have h : MonotoneOn (mass P t L) (Icc 0 (2*π)) := by
    intro v _ w _ _
    rw [profile P t test,profile P t test]
  rw [rising (by positivity) h,profile P t test,profile P t test,sub_self,ENNReal.ofReal_zero]

theorem distinct {G : ℝ} (hg : 0 < G) (ht : 0 < t) (d : ℝ → ℝ → ℝ)
    {L F : ℝ → ℝ → Rule} (a : P.check G t L) (b : tested P t G F) :
    mass P t F = (fun _ => P.sweep t d L 0) ∧
    total (mass P t F) (Icc 0 (2*π)) < total (P.sweep t d L) (Icc 0 (2*π)) := by
  obtain ⟨e,h⟩ := P.measurement hg ht d a
  constructor
  · funext v
    rw [profile P t b,Powers.sweep,entire P d t a,(endpoint P _ _).1]
  · rw [zero P t b,e]
    exact ENNReal.ofReal_pos.mpr h

theorem constant_history {G : ℝ} (L : ℝ → ℝ → ℝ → Rule)
    (ok : ∀ z > 0, tested P z G (L z)) {s : ℝ} (hs : 0 < s) (ht : 0 < t) :
    total (mass P s (L s)) (Icc 0 (2*π)) = total (mass P t (L t)) (Icc 0 (2*π)) := by
  rw [zero P s (ok s hs),zero P t (ok t ht)]

end SymmetryOrder.Kasner.FlatSweep
