import SymmetryOrder.Intrinsic.Rotate
import SymmetryOrder.Intrinsic.Spectral

noncomputable section

open Matrix

namespace SymmetryOrder.Intrinsic.Operator

open Prediction Directional
open Directional.Axes (Six Mat mat)

variable {A : Type*} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]

theorem wire_project (X : Six (selfAdjoint A)) (f : selfAdjoint A →ₗ[ℝ] ℝ) (i : Fin 6) :
    f (wires X 0 i) = 3 * Axes.read (project f X) i := by
  fin_cases i <;> simp [wires,Axes.read,project] <;> ring

theorem wire_square {R : Mat} {B B' : Six (selfAdjoint A)} (o : R * Rᵀ = 1)
    (r : Rot R B B') (f : selfAdjoint A →ₗ[ℝ] ℝ) :
    (∑ i, f (wires B' 0 i) ^ 2) = ∑ i, f (wires B 0 i) ^ 2 := by
  have h := (Axes.rotate o (r f)).2.2
  rw [Axes.square,Axes.square] at h
  simp_rw [wire_project,mul_pow,← Finset.mul_sum]
  linarith only [h]

theorem trace_rot {R : Mat} {B B' : Six (selfAdjoint A)} (o : R * Rᵀ = 1)
    (r : Rot R B B') : Filtered.trace B' = Filtered.trace B := by
  apply Operator.ext
  intro f
  have h := (Axes.rotate o (r f)).1
  simp only [Axes.theta,project] at h
  simp only [Filtered.trace,map_add]
  linarith only [h]

theorem sum_rot {R : Mat} {B B' : Six (selfAdjoint A)} (o : R * Rᵀ = 1)
    (r : Rot R B B') :
    (∑ i, circ (wires B' 0 i) (wires B' 0 i)) = ∑ i, circ (wires B 0 i) (wires B 0 i) := by
  classical
  let S := Finset.univ.image (wires B 0) ∪ Finset.univ.image (wires B' 0)
  obtain ⟨J,h,v,e,p⟩ := resolve S
  have d (X : Six (selfAdjoint A)) (m : ∀ i, wires X 0 i ∈ S) :
      (∑ i, circ (wires X 0 i) (wires X 0 i)) =
      ∑ j, (∑ i, v j (wires X 0 i) ^ 2) • e j := by
    have w (i) := (p _ (m i) _ (m i)).symm
    simp_rw [w,Finset.sum_smul,pow_two]
    exact Finset.sum_comm
  rw [d B (fun i => Finset.mem_union_left _ (Finset.mem_image_of_mem _ (Finset.mem_univ i))),
    d B' (fun i => Finset.mem_union_right _ (Finset.mem_image_of_mem _ (Finset.mem_univ i)))]
  simp_rw [wire_square o r]

section
variable {D : Type*} [CStarAlgebra D]
    {C C' H H' : Six (selfAdjoint D)} {R : Mat}

theorem power_rot {B B' : Six (selfAdjoint D)} (o : R * Rᵀ = 1) (r : Rot R B B') :
    power B' = power B := by
  have e := congrArg (selfAdjoint D).subtype (sum_rot o r)
  rw [map_sum,map_sum] at e
  have w (x : selfAdjoint D) : (selfAdjoint D).subtype (circ x x) = (x:D)^2 := square x
  simp_rw [w] at e
  rw [power,power,e]

theorem invariant (o : R * Rᵀ = 1) (c : Rot R C C') (r : Rot R H H') (k : ℝ) :
    load k (curvature C' H') = load k (curvature C H) := by
  have g := curvature_rot o c r
  rw [load,load,power_rot o g,trace_rot o g]

theorem frame (o : R * Rᵀ = 1) (c : Rot R C C') (r : Rot R H H') (ω : State D) (G k : ℝ) :
    density ω G k (curvature C' H') = density ω G k (curvature C H) := by
  simp only [density,voltage,invariant o c r]

end
end SymmetryOrder.Intrinsic.Operator
