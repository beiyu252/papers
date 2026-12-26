import SymmetryOrder.Rate.SharpLeaf
import SymmetryOrder.Rate.Rotated
import SymmetryOrder.Rate.AllSweeps

noncomputable section

open Real Set MeasureTheory Filter Topology
open scoped ENNReal

namespace SymmetryOrder.Rate.Shape.Sharp

/-!
# The law for two speeds on a round slice

The lower bound requires no named competitor. Exactness in both
orientations uses two explicitly described families of cuts.
-/

open Lens

structure Family (Y X : Type*) [MeasurableSpace X] where
  leaf : Y → ℝ → Leaf X
  start : ∀ y, (leaf y 0).area = 0 ∧ (leaf y 0).volume = 0
  finish : ∀ y, (leaf y π).area = 0 ∧ (leaf y π).volume = 1
  cont : ∀ y, ContinuousOn (fun t => (leaf y t).volume) (Icc 0 π)

variable {Y X : Type*} [MeasurableSpace X]

namespace Family

variable (S : Family Y X) (w : Rates)

def profile (C k : ℝ) (y : Y) (t : ℝ) := mass w (S.leaf y t) C k
def E (C k : ℝ) := Directions.low (S.profile w C k) (Icc 0 π)

def smooth := ∀ y t, t ∈ Ioo (0:ℝ) π → Chart w (S.leaf y t)

theorem crossing (y : Y) :
    ∃ t ∈ Ioo (0:ℝ) π, (S.leaf y t).volume = 1/2 := by
  obtain ⟨t,ht,h⟩ := intermediate_value_Icc pi_pos.le (S.cont y)
    (show (1/2:ℝ) ∈ Icc (S.leaf y 0).volume (S.leaf y π).volume by
      rw [(S.start y).2,(S.finish y).2]; constructor <;> norm_num)
  dsimp only at h
  refine ⟨t,⟨lt_of_le_of_ne ht.1 ?_,lt_of_le_of_ne ht.2 ?_⟩,h⟩
  · rintro rfl
    linarith [(S.start y).2]
  · rintro rfl
    linarith [(S.finish y).2]

theorem sweep {C : ℝ} (hC : 0 < C) (c : S.smooth w) (y : Y) :
    ENNReal.ofReal (2*(C*w.target)) ≤ total (S.profile w C 1 y) (Icc 0 π) ∧
    ENNReal.ofReal (2*(C*w.reverse)) ≤ total (S.profile w C (-1) y) (Icc 0 π) := by
  obtain ⟨s,hs,h⟩ := S.crossing y
  obtain ⟨a,b⟩ := separator (c y s hs) h hC
  have cross (k : ℝ) :
      ENNReal.ofReal (2*mass w (S.leaf y s) C k) ≤ total (S.profile w C k y) (Icc 0 π) :=
    Ripple.trip (m := S.profile w C k y) ⟨hs.1.le,hs.2.le⟩
      (by simp [profile,mass,(S.start y).1]) (by simp [profile,mass,(S.finish y).1])
  exact ⟨(ENNReal.ofReal_le_ofReal (mul_le_mul_of_nonneg_left a (by norm_num : (0:ℝ) ≤ 2))).trans
    (cross 1),(ENNReal.ofReal_le_ofReal
      (mul_le_mul_of_nonneg_left b (by norm_num : (0:ℝ) ≤ 2))).trans (cross (-1))⟩

theorem lower {C : ℝ} (hC : 0 < C) (c : S.smooth w) :
    ENNReal.ofReal (2*(C*w.target)) ≤ S.E w C 1 ∧
    ENNReal.ofReal (2*(C*w.reverse)) ≤ S.E w C (-1) :=
  ⟨le_iInf fun y => (S.sweep w hC c y).1, le_iInf fun y => (S.sweep w hC c y).2⟩

structure Axes where
  north : Y
  east : Y
  latitude : ∀ s ∈ Icc (0:ℝ) π, (S.leaf north s).area = sin s^2 ∧
    ∀ᵐ t ∂(S.leaf north s).face, let b := (S.leaf north s).frame t
    b.x = cos s ∧ b.u = 0 ∧ b.v = 0
  rotated : ∀ s ∈ Icc (0:ℝ) π, (S.leaf east s).area = sin s^2 ∧
    Nonempty (Uniform (S.leaf east s) (sin s))

end Family

end SymmetryOrder.Rate.Shape.Sharp
