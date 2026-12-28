import SymmetryOrder.Intrinsic.Uniform
import SymmetryOrder.Intrinsic.Doubles

noncomputable section

open Real

namespace SymmetryOrder.Intrinsic.Operator

open Directional Prediction Rate
open Directional.Axes (Six)
open Directional.Filtered (trace idOp)
open Series (root)

/-!
# An affine quantum calibration

Absolute trace is taken by a separate spectral measurement. The
square root of the combined load acts before averaging over a
preparation. This prescription need not agree with an RMS value.
-/

variable {A : Type*} [CStarAlgebra A]

def power (B : Six (selfAdjoint A)) : A :=
  (1/6:ℝ) • ∑ j, (wires B 0 j : A)^2

def load (k : ℝ) (B : Six (selfAdjoint A)) : A :=
  k^2 • (1:A) + (power B + (2*k) • root ((trace B:A)^2))

def voltage (ω : State A) (k : ℝ) (B : Six (selfAdjoint A)) :=
  ω.ev (root (load k B)) - k

def density (ω : State A) (G k : ℝ) (B : Six (selfAdjoint A)) :=
  voltage ω k B / (8*π*G)

theorem constant (ω : State A) (r : ℝ) : ω.ev (r • (1:A)) = r := by
  rw [scale_sa ω (star_one A),ω.unit,mul_one]

variable [po : PartialOrder A] [so : StarOrderedRing A]

theorem positive (ω : State A) {z : A} (h : 0 ≤ z) : 0 ≤ ω.ev z := by
  obtain ⟨x,rfl⟩ := CStarAlgebra.nonneg_iff_eq_star_mul_self.mp h
  exact ω.positive x

theorem baseline {k : ℝ} (hk : 0 ≤ k) (B : Six (selfAdjoint A)) :
    k^2 • (1:A) ≤ load k B := by
  have g : 0 ≤ power B := by
    apply smul_nonneg (by norm_num : (0:ℝ) ≤ 1/6)
    exact Finset.sum_nonneg fun j _ =>
      (show IsSelfAdjoint (wires B 0 j:A) from (wires B 0 j).property).sq_nonneg
  have p : 0 ≤ root ((trace B:A)^2) := cfc_nonneg fun _ _ => sqrt_nonneg _
  exact le_add_of_nonneg_right (add_nonneg g (smul_nonneg (by positivity) p))

theorem symmetric_load {k : ℝ} (hk : 0 ≤ k) (B : Six (selfAdjoint A)) :
    IsSelfAdjoint (load k B) :=
  IsSelfAdjoint.of_nonneg ((smul_nonneg (sq_nonneg k) zero_le_one).trans (baseline hk B))

omit po so in
theorem range_exists (z : A) : ∃ L : ℝ, 0 < L ∧ ‖z‖ ≤ L^2 := by
  exact ⟨‖z‖+1,by positivity,by nlinarith [norm_nonneg z]⟩

theorem nonneg (ω : State A) {G k : ℝ} (hg : 0 < G) (hk : 0 ≤ k)
    (B : Six (selfAdjoint A)) : 0 ≤ density ω G k B := by
  obtain ⟨_,hL,b⟩ := range_exists (load k B)
  have s := (Series.bounds (baseline hk B) (symmetric_load hk B) hL b 0).1
  have a := positive ω (sub_nonneg.mpr s)
  rw [map_sub,constant] at a
  exact div_nonneg a (by positivity)

end SymmetryOrder.Intrinsic.Operator
