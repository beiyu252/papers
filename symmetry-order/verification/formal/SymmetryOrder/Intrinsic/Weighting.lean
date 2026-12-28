import SymmetryOrder.Intrinsic.Exhaustion
import SymmetryOrder.Intrinsic.Invariance
import SymmetryOrder.Intrinsic.ScalarLimit

noncomputable section

open Real Filter Topology

namespace SymmetryOrder.Intrinsic.Operator

open Prediction Rate Directional
open Directional.Axes (Six)
open Series (poly root margin)

/-!
# Joint volume and curvature measurements

The same volume amplitude D acts on both sides of the measured
operator. It may have zero weight. No conditional state or
factorization into mean volume and mean density is used.
-/

variable {A E : Type*} [CStarAlgebra A] [AddCommGroup E] [Module ℝ E]
    (ω : State A) (P : Experiment E) (D : A)

def weighted (x : A) := ω.ev (star D * x * D)
def wrap (Y : selfAdjoint A) : selfAdjoint A :=
  ⟨star D * (Y:A) * D,by
    change star _ = _
    rw [star_mul,star_mul,star_star,show star (Y:A) = Y from Y.property,mul_assoc]⟩

def localMass (G k : ℝ) (B : Six (selfAdjoint A)) :=
  (weighted ω D (root (load k B)) - k*weight ω D)/(8*π*G)

theorem scalar_weight (u : ℝ) :
    weighted ω D (u • (1:A)) = u*weight ω D := by
  rw [weighted,mul_smul_comm,smul_mul_assoc,mul_one]
  exact scale_sa ω (IsSelfAdjoint.star_mul_self D) u

theorem unit (G k : ℝ) (B : Six (selfAdjoint A)) :
    localMass ω 1 G k B = density ω G k B := by
  simp [localMass,density,voltage,weighted,weight,ω.unit]

theorem sharp_mass (G k : ℝ) (C H : Six ℝ) :
    localMass ω D G k (curvature (sharp C) (sharp H)) =
    weight ω D * Intrinsic.density G k (gauss C H) := by
  rw [localMass,reduces,sharp_load,Series.scalar,scalar_weight]
  unfold Intrinsic.density charge response
  ring

theorem mixture (p q : State A) (r : ℝ)
    (mix : ∀ z : A, IsSelfAdjoint z → ω.ev z = (1-r)*p.ev z + r*q.ev z)
    (G k : ℝ) (B : Six (selfAdjoint A)) :
    localMass ω D G k B = (1-r)*localMass p D G k B + r*localMass q D G k B := by
  have t : IsSelfAdjoint (star D * root (load k B) * D) :=
    (wrap D ⟨root (load k B),IsSelfAdjoint.cfc⟩).property
  unfold localMass weighted weight
  rw [mix _ t,mix _ (IsSelfAdjoint.star_mul_self D)]
  ring

variable [po : PartialOrder A] [so : StarOrderedRing A]

theorem monotone : Monotone (weighted ω D) := by
  intro x y h
  obtain ⟨u,hu⟩ := CStarAlgebra.nonneg_iff_eq_star_mul_self.mp (sub_nonneg.mpr h)
  have s := ω.positive (u*D)
  rw [star_mul,← mul_assoc, mul_assoc (star D),← hu, mul_sub,sub_mul,map_sub] at s
  exact sub_nonneg.mp s

variable {G k L : ℝ} (hg : 0 < G) (hk : 0 ≤ k) (B : Six (selfAdjoint A))

include hg hk in
theorem mass_nn : 0 ≤ localMass ω D G k B := by
  obtain ⟨_,hL,b⟩ := range_exists (load k B)
  have h := monotone ω D (Series.bounds (baseline hk B) (symmetric_load hk B) hL b 0).1
  rw [scalar_weight] at h
  exact div_nonneg (sub_nonneg.mpr h) (by positivity)

def display (G i : ℝ) (hk : 0 ≤ k) (B : Six (selfAdjoint A)) (L : ℝ) (n : ℕ) :=
  (averagePort ω P i (wrap D (tap hk B L n)) - k*weight ω D)/(8*π*G)

variable {i : ℝ} (hi : 0 < i) (law : ∀ H c, gain P H c = i)
    (hL : 0 < L) (u : ‖load k B‖ ≤ L^2)
include hi law

theorem decoded (G L : ℝ) (n : ℕ) :
    display ω P D G i hk B L n =
      (weighted ω D (poly L (load k B) n)-k*weight ω D)/(8*π*G) := by
  rw [display,transfer ω P hi law]
  rfl

include hg hL u

theorem error (n : ℕ) :
    localMass ω D G k B - display ω P D G i hk B L n ∈
    Set.Icc 0 ((margin L n * weight ω D)/(8*π*G)) := by
  obtain ⟨_,l,r⟩ := Series.bounds (baseline hk B) (symmetric_load hk B) hL u n
  have a := monotone ω D (sub_nonneg.mp l)
  have b := monotone ω D r
  rw [scalar_weight] at b
  rw [weighted,mul_sub,sub_mul,map_sub] at b
  rw [localMass,decoded ω P D hk B hi law,← sub_div,sub_sub_sub_cancel_right]
  have g : 0 < 8*π*G := by positivity
  exact ⟨div_nonneg (sub_nonneg.mpr a) g.le,div_le_div_of_nonneg_right b g.le⟩

end SymmetryOrder.Intrinsic.Operator
