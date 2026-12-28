import SymmetryOrder.Intrinsic.Integrated
import SymmetryOrder.Intrinsic.LogRulers

noncomputable section

open Set Real Topology Filter
namespace SymmetryOrder.Intrinsic.Operator

open Directional Prediction Rate
open Directional.Filtered (idOp)
open Directional.Axes (Six)

/-!
# Access using only the slice algebra

A norm approximation to a field is symmetrized in the source
algebra. It then approximates its expectation uniformly for all
states, without a continuous extension on nonsymmetric elements.
-/

variable {A B E : Type*} [CStarAlgebra A] [Ring B] [StarRing B] [Algebra ℝ B] [StarModule ℝ B]
    [AddCommGroup E] [Module ℝ E] (j : B →⋆ₐ[ℝ] A)

theorem reachable (h : j.range.topologicalClosure = ⊤) (Y : selfAdjoint A)
    {ε : ℝ} (p : 0 < ε) : ∃ z : selfAdjoint B, ‖j (z:B) - (Y:A)‖ ≤ ε := by
  have a : (Y:A) ∈ closure (j.range : Set A) := by
    rw [← StarSubalgebra.topologicalClosure_coe,h]
    exact StarSubalgebra.mem_top
  obtain ⟨_,⟨x,rfl⟩,m⟩ := Metric.mem_closure_iff.mp a ε p
  let s : selfAdjoint B := ⟨x + star x,by
    change star _ = _
    rw [star_add,star_star,add_comm]⟩
  refine ⟨(1/2:ℝ) • s,?_⟩
  have e : j (((1/2:ℝ) • s : selfAdjoint B):B) - (Y:A) =
      (1/2:ℝ) • ((j x-Y)+star (j x-Y)) := by
    change j ((1/2:ℝ) • (x + star x)) - (Y:A) = _
    rw [map_smul,map_add,map_star,star_sub,show star (Y:A) = Y from Y.property]
    module
  rw [e,norm_smul,Real.norm_eq_abs,abs_of_pos (by norm_num : (0:ℝ) < 1/2)]
  have t := norm_add_le (j x-(Y:A)) (star (j x-(Y:A)))
  rw [norm_star] at t
  rw [dist_comm,dist_eq_norm] at m
  change ‖j x - (Y:A)‖ < ε at m
  linarith only [m,t]

variable [po : PartialOrder A] [so : StarOrderedRing A]
    (ω : State A) (P : Experiment E) (D : A)
    {G k L i : ℝ} (hg : 0 < G) (hk : 0 ≤ k)
    (hi : 0 < i) (law : ∀ H c, gain P H c = i)

def target (D : A) (hk : 0 ≤ k) (F : Six (selfAdjoint A)) (L : ℝ) (n : ℕ) :=
  wrap D (tap hk F L n - k • idOp A)

def actual (G i ε : ℝ) (z : selfAdjoint B) :=
  (averagePort (restrictState ω j) P i z - ε)/(8*π*G)

include hi law

theorem displayed (F : Six (selfAdjoint A)) (L : ℝ) (n : ℕ) :
    display ω P D G i hk F L n =
      ω.ev (target D hk F L n) / (8*π*G) := by
  rw [decoded ω P D hk F hi law]
  change _ = ω.ev (star D * ((tap hk F L n:A) - k • (1:A)) * D) / _
  rw [mul_sub,sub_mul,map_sub,← weighted,← weighted,scalar_weight]
  rfl

include hg po so

theorem range_test {Y : selfAdjoint A} {z : selfAdjoint B} {ε : ℝ}
    (e : ‖j (z:B) - (Y:A)‖ ≤ ε) :
    ω.ev Y / (8*π*G) - actual j ω P G i ε z ∈ Set.Icc 0 (2*ε/(8*π*G)) := by
  have q : IsSelfAdjoint (j (z:B) - (Y:A)) := by
    change star _ = _
    rw [star_sub,← map_star,show star (z:B) = z from z.property,
      show star (Y:A) = Y from Y.property]
  have h := abs_le.mp ((Response.contract_sa ω _ q).trans e)
  rw [map_sub] at h
  rw [actual,transfer _ P hi law,← sub_div]
  change (ω.ev (Y:A) - (ω.ev (j (z:B)) - ε)) / _ ∈ _
  have g : 0 < 8*π*G := by positivity
  exact ⟨div_nonneg (by linarith only [h.2]) g.le,
    div_le_div_of_nonneg_right (by linarith only [h.1]) g.le⟩

end SymmetryOrder.Intrinsic.Operator
