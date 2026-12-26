import SymmetryOrder.Rate.HalfLeaf
import SymmetryOrder.Rate.Shear

noncomputable section

open Real Set MeasureTheory
open scoped ENNReal

namespace SymmetryOrder.Rate.Shape
namespace Lens

/-!
# Bounds that survive optimizing over families of separators

The standard latitude sweep is identified by geometric data on its
leaves. A class may contain any additional continuous-volume sweeps.
The crossing need not occur at the same parameter for different sweeps.
-/

variable {Y L : Type*} [MeasurableSpace L] {G ε : ℝ}

structure Scans (Y L : Type*) [MeasurableSpace L] (ε : ℝ) where
  leaf : Y → ℝ → Leaf L
  left : ∀ y, (leaf y 0).area = 0 ∧ (leaf y 0).volume = 0
  right : ∀ y, (leaf y π).area = 0 ∧ (leaf y π).volume = 1
  cont : ∀ y, ContinuousOn (fun s => (leaf y s).volume) (Icc 0 π)
  regular : ∀ y s, s ∈ Ioo (0:ℝ) π → (leaf y s).Smooth ε
  round : Y
  latitude : ∀ s ∈ Icc (0:ℝ) π, (leaf round s).area = sin s^2 ∧
    ∀ᵐ t ∂(leaf round s).face, let f := (leaf round s).frame t
    f.x = cos s ∧ f.u = 0 ∧ f.v = 0

namespace Scans

variable (S : Scans Y L ε)

def profile (G k : ℝ) (y : Y) (s : ℝ) := (S.leaf y s).read G ε k
def E (G k : ℝ) := Directions.low (S.profile G k) (Icc 0 π)

theorem latitude_mass (G k : ℝ) :
    EqOn (S.profile G k S.round) (fun s => cap G ε k (sin s)) (Icc 0 π) := by
  intro s hs
  obtain ⟨a,h⟩ := S.latitude s hs
  have m : (S.leaf S.round s).moment ε k =
      (1+ε^2*(2+k*sin s^2)^2)*(S.leaf S.round s).area := by
    unfold Leaf.moment Leaf.area
    rw [← Leaf.zeroth]
    apply integral_congr_ae
    filter_upwards [h] with t ht
    dsimp only at ht
    simp only [K,D,principal,ht.1,ht.2.1,ht.2.2,Real.cos_sq' s]
    ring
  dsimp only [profile,Leaf.read,cap]
  rw [m,a,sqrt_sq (sin_nonneg_of_mem_Icc hs)]
  ring

theorem upper (G : ℝ) :
    S.E G 1 ≤ energy G ε 0 ∧ S.E G (-1) ≤ energy G ε π := by
  obtain ⟨a,b⟩ := profiles G ε
  unfold energy
  rw [a,b]
  exact ⟨(iInf_le _ S.round).trans_eq (eVariationOn.eq_of_eqOn (S.latitude_mass G 1)),
    (iInf_le _ S.round).trans_eq (eVariationOn.eq_of_eqOn (S.latitude_mass G (-1)))⟩

theorem crossing (y : Y) :
    ∃ s ∈ Ioo (0:ℝ) π, (S.leaf y s).volume = 1/2 := by
  obtain ⟨s,hs,h⟩ := intermediate_value_Icc pi_pos.le (S.cont y)
    (show (1/2:ℝ) ∈ Icc (S.leaf y 0).volume (S.leaf y π).volume by
      rw [(S.left y).2,(S.right y).2]; constructor <;> norm_num)
  dsimp only at h
  refine ⟨s,⟨lt_of_le_of_ne hs.1 ?_,lt_of_le_of_ne hs.2 ?_⟩,h⟩
  · rintro rfl
    linarith [(S.left y).2]
  · rintro rfl
    linarith [(S.right y).2]

variable (hg : 0 < G) (e : small ε)
include hg e

theorem sweep (y : Y) :
    ENNReal.ofReal ((1+5/4*ε^2)/G) ≤ total (S.profile G 1 y) (Icc 0 π) ∧
    ENNReal.ofReal ((1+ε^2)/G) ≤ total (S.profile G (-1) y) (Icc 0 π) := by
  obtain ⟨s,hs,h⟩ := S.crossing y
  obtain ⟨a,b⟩ := Leaf.half_mass e (S.regular y s hs) hg h
  have cross (k : ℝ) :
      ENNReal.ofReal (2*(S.leaf y s).read G ε k) ≤ total (S.profile G k y) (Icc 0 π) :=
    Ripple.trip (m := S.profile G k y) ⟨hs.1.le,hs.2.le⟩
      (by simp [profile,Leaf.read,(S.left y).1]) (by simp [profile,Leaf.read,(S.right y).1])
  exact ⟨(ENNReal.ofReal_le_ofReal a).trans (cross 1),
    (ENNReal.ofReal_le_ofReal b).trans (cross (-1))⟩

theorem bounds :
    ENNReal.ofReal ((1+5/4*ε^2)/G) ≤ S.E G 1 ∧
    S.E G 1 ≤ ENNReal.ofReal ((1+9*ε^2)/G) ∧
    S.E G (-1) = ENNReal.ofReal ((1+ε^2)/G) := by
  have u := S.upper G
  rw [(readings hg e).1,(readings hg e).2.1] at u
  exact ⟨le_iInf (fun y => (S.sweep hg e y).1),u.1,
    le_antisymm u.2 (le_iInf fun y => (S.sweep hg e y).2)⟩

theorem separated :
    S.E G 1 ≠ ⊤ ∧ S.E G (-1) < S.E G 1 ∧
    ε^2/(4*G) ≤ (S.E G 1).toReal - (S.E G (-1)).toReal := by
  obtain ⟨a,b,c⟩ := S.bounds hg e
  have h := e.1
  have fin := ne_top_of_le_ne_top ENNReal.ofReal_ne_top b
  rw [c]
  refine ⟨fin,lt_of_lt_of_le ?_ a,?_⟩
  · apply (ENNReal.ofReal_lt_ofReal_iff (by positivity)).2
    apply div_lt_div_of_pos_right _ hg
    nlinarith [sq_pos_of_pos h]
  · have u := ENNReal.toReal_mono fin a
    rw [ENNReal.toReal_ofReal (by positivity)] at u ⊢
    calc
      _ = (1+5/4*ε^2)/G - (1+ε^2)/G := by field_simp; ring
      _ ≤ _ := sub_le_sub u le_rfl
end Scans

end Lens
end SymmetryOrder.Rate.Shape
