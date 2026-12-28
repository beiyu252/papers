import SymmetryOrder.Reaction.Energy
import SymmetryOrder.Reaction.Latitude

noncomputable section

open Set Real Filter Topology

namespace SymmetryOrder.Reaction.Cell

/-!
# Directional information law for an axial apparatus

The principal periods can all change at different rates. The signed
branch is read once. No sign of the mean energy or individual
pressures is used.
-/

def axial (D : Coupling) :=
  ∀ y, (K D y).v = (0,0,(K D y).v.2.2)

def signBit (z : ℝ) : ℝ := if z < 0 then -1 else 1

def restored (i n z : ℝ) := signBit z * √(n-2*i)

theorem signed {r : Tri} {p : ball r} {i : ℝ} (e : i = (contrast r p).I) :
    restored i (norm2 r) r.2.2 = r.2.2 := by
  rw [restored,e,mixed,sq_components,
    show r.1^2+r.2.1^2+r.2.2^2 - 2*((r.1^2+r.2.1^2)/2) = r.2.2^2 by ring,
    Real.sqrt_sq_eq_abs,signBit]
  split_ifs with q
  · rw [abs_of_neg q]; ring
  rw [abs_of_nonneg (le_of_not_gt q),one_mul]

namespace Family

variable {D : Coupling} {J : Set ℝ} {Ω : Type*} [MeasurableSpace Ω]
  (F : Family D J Ω) (axis : axial D) (j : Ω) {s t : ℝ}

def spin (t : ℝ) := (F.path j t).2.2
def bit (t : ℝ) := signBit (F.spin j t).2.2

def localInfo (t : ℝ) (ht : t ∈ J) (a l b : ℝ) :=
  let h := F.admissible j t ht
  total (contrast _ h.2.1) (test D _ h) a l b

include axis

theorem rotation (ht : t ∈ J) :
    HasDerivAt (F.spin j)
      (turn (0,0,(K D (F.path j t).1).v.2.2) (F.spin j t)) t := by
  rw [← axis]
  exact sndD (sndD (F.derivative j ht))

theorem axial_law (hs : s ∈ J) (ht : t ∈ J) (a l b d m w : ℝ) :
    F.localInfo j s hs a l b = F.localInfo j t ht d m w := by
  simp only [localInfo,sum]
  exact Pauli.common (k := fun x => (0,0,(K D (F.path j x).1).v.2.2))
    (r := F.spin j) (s := fun x => mirror (F.spin j x)) F.region F.interval hs ht
    (fun _ h => F.rotation axis j h) (fun _ h => second_solution (F.rotation axis j h)) _ _ _ _

theorem radius (hs : s ∈ J) (ht : t ∈ J) :
    norm2 (F.spin j s) = norm2 (F.spin j t) :=
  Flow.steady F.region F.interval (fun _ h => isometric (F.rotation axis j h)) hs ht

theorem projection_sq (hs : s ∈ J) (ht : t ∈ J) (a l b : ℝ) :
    norm2 (F.spin j s)-2*F.localInfo j s hs a l b = (F.spin j t).2.2^2 := by
  rw [F.radius axis j hs ht,F.axial_law axis j hs ht a l b 0 1 0]
  simp only [spin,localInfo,sum,mixed,sq_components]
  ring

theorem branch (hs : s ∈ J) (ht : t ∈ J) (a l b : ℝ) :
    F.bit j s * √(norm2 (F.spin j s)-2*F.localInfo j s hs a l b) = (F.spin j t).2.2 := by
  have m : ContinuousOn (fun x => (F.spin j x).2.2) J :=
    fun _ h => (F.rotation axis j h).continuousAt.snd.snd.continuousWithinAt
  have q (x : ℝ) (hx : x ∈ J) : (F.spin j x).2.2^2 = (F.spin j s).2.2^2 :=
    (F.projection_sq axis j hs hx a l b).symm.trans (F.projection_sq axis j hs hs a l b)
  have h : (F.spin j s).2.2 = (F.spin j t).2.2 := by
    by_contra ne
    have eq := (sq_eq_sq_iff_eq_or_eq_neg.mp (q t ht).symm).resolve_left ne
    have c : (0:ℝ) ∈ (fun x => (F.spin j x).2.2) '' J := by
      cases le_total (F.spin j s).2.2 (F.spin j t).2.2 with
      | inl k => exact F.interval.intermediate_value hs ht m ⟨by linarith,by linarith⟩
      | inr k => exact F.interval.intermediate_value ht hs m ⟨by linarith,by linarith⟩
    obtain ⟨x,hx,e⟩ := c
    have f := q x hx
    change (F.spin j x).2.2 = 0 at e
    rw [e] at f
    exact ne (by nlinarith)
  rw [← h]
  exact signed (r := F.spin j s) (p := (F.admissible _ _ hs).2.1) (sum _ _ _ _ _)

end Family
end SymmetryOrder.Reaction.Cell
