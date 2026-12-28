import SymmetryOrder.Intrinsic.Spectral

noncomputable section

open Set Real Topology Filter

namespace SymmetryOrder.Intrinsic.Operator

open Directional Prediction Rate Series
open Directional.Axes (Six)

/-!
# Transmission without a square-root response supplied to the receiver

A polynomial in the positive raw load is a legal self-adjoint
setting. The receiver only needs the two gains, the common reference
and the laboratory constants.
-/

variable {A E : Type*} [CStarAlgebra A] [po : PartialOrder A] [so : StarOrderedRing A]
    [AddCommGroup E] [Module ℝ E] (ω : State A) (P : Experiment E)
    {G k i L : ℝ} (hk : 0 ≤ k) (B : Six (selfAdjoint A))

def tap (hk : 0 ≤ k) (B : Six (selfAdjoint A)) (L : ℝ) (n : ℕ) : selfAdjoint A :=
  ⟨poly L (load k B) n,self (symmetric_load hk B) L n⟩

def estimate (G i : ℝ) (hk : 0 ≤ k) (B : Six (selfAdjoint A)) (L : ℝ) (n : ℕ) :=
  (averagePort ω P i (tap hk B L n) - k) / (8*π*G)

omit po so in
theorem affine (p q ω : State A) (r : ℝ)
    (mix : ∀ z : A, IsSelfAdjoint z → ω.ev z = (1-r)*p.ev z + r*q.ev z)
    (G k : ℝ) : density ω G k B = (1-r)*density p G k B + r*density q G k B := by
  unfold density voltage
  rw [mix (root (load k B)) IsSelfAdjoint.cfc]
  ring

variable (hg : 0 < G) (hi : 0 < i) (law : ∀ H c, gain P H c = i)
    (hL : 0 < L) (u : ‖load k B‖ ≤ L^2)
include hg hi law hL u

theorem remainder (n : ℕ) :
    density ω G k B - estimate ω P G i hk B L n ∈ Icc 0 (margin L n / (8*π*G)) := by
  obtain ⟨_,l,r⟩ := bounds (baseline hk B) (symmetric_load hk B) hL u n
  have h₁ := positive ω l
  have h₂ := positive ω (sub_nonneg.mpr r)
  rw [map_sub] at h₁
  rw [map_sub,constant,map_sub] at h₂
  rw [density,voltage,estimate,transfer ω P hi law,← sub_div,sub_sub_sub_cancel_right]
  have g : 0 < 8*π*G := by positivity
  exact ⟨div_nonneg h₁ g.le,div_le_div_of_nonneg_right (sub_nonneg.mp h₂) g.le⟩

theorem converges :
    Tendsto (estimate ω P G i hk B L) atTop (𝓝 (density ω G k B)) := by
  have h := (Series.vanishes L).div_const (8*π*G)
  rw [zero_div] at h
  have e := tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds h
    (fun n => (remainder ω P hk B hg hi law hL u n).1)
    (fun n => (remainder ω P hk B hg hi law hL u n).2)
  simpa only [sub_zero,sub_sub_cancel] using (tendsto_const_nhds
    (x := density ω G k B)).sub e

end SymmetryOrder.Intrinsic.Operator
