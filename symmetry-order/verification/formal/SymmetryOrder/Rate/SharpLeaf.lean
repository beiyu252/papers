import SymmetryOrder.Rate.FaceBound
import SymmetryOrder.Rate.VolumeBias
import SymmetryOrder.Rate.HalfLeaf

noncomputable section

open Real Set MeasureTheory Filter Topology
open scoped ENNReal

namespace SymmetryOrder.Rate.Shape.Sharp

/-!
# A sharp lower bound at a volume separator

The sampling laws are angular and tubular data on the original and
mapped regions. No isoperimetric bound or minimizing surface is an input.
-/

open Lens

theorem absorb {A B F L δ : ℝ} (a : 1 ≤ A) (l : 1 ≤ L) (t : L ≤ 2)
    (m : A ≤ F) (n : L*B ≤ F)
    (gap : |δ| ≤ √(A-1)/2)
    (area : 4*((1+δ)/2)*(1-(1+δ)/2) ≤ B) : L ≤ √A * F := by
  have sa : 1 ≤ √A := by simpa using sqrt_le_sqrt a
  by_cases h : 2 ≤ A
  · exact (t.trans (h.trans m)).trans (le_mul_of_one_le_left (by linarith) sa)
  have e : δ^2 ≤ (A-1)/4 := by
    have r := pow_le_pow_left₀ (abs_nonneg _) gap 2
    rw [sq_abs,div_pow,Real.sq_sqrt (sub_nonneg.mpr a)] at r
    linarith
  have hB : 1-(A-1)/4 ≤ B := by nlinarith
  have sum : √A+1 ≤ 3 := by nlinarith [Real.sq_sqrt (show 0 ≤ A by linarith)]
  have eq : (√A-1)*(√A+1) = A-1 := by nlinarith [Real.sq_sqrt (show 0 ≤ A by linarith)]
  have i : √A*(√A+1) ≤ 4 := by nlinarith [Real.sq_sqrt (show 0 ≤ A by linarith)]
  have j := mul_le_mul_of_nonneg_left i (sub_nonneg.mpr sa)
  have k : 1 ≤ √A * B := by
    have u := mul_le_mul_of_nonneg_left hB (Real.sqrt_nonneg A)
    nlinarith only [j,u,congrArg (fun x => √A*x) eq]
  calc
    _ ≤ L*(√A*B) := le_mul_of_one_le_right (by linarith) k
    _ = √A*(L*B) := by ring
    _ ≤ _ := mul_le_mul_of_nonneg_left n (Real.sqrt_nonneg _)

variable {X : Type*} [MeasurableSpace X] (w : Rates) (s : Leaf X)

def weighted (k : ℝ) := ∫ t, w.curvature k (s.frame t) ∂s.face
def transformed := ∫ t, w.faceJac (s.frame t) ∂s.face
def mass (C k : ℝ) := C * √s.area * weighted w s k

structure Chart : Prop where
  finite : Integrable (fun _ => (1:ℝ)) s.face
  change : Integrable (fun t => w.faceJac (s.frame t)) s.face
  curvature : ∀ k ∈ [(1:ℝ),-1], Integrable (fun t => w.curvature k (s.frame t)) s.face
  sample : s.volume = 1/2 → ∃ μ : Measure X, ∃ _ : IsProbabilityMeasure μ,
    ∃ t : Sampling μ s.area, Ripple.sampled ((1+t.bias w)/2) (transformed w s)

variable {w s} (c : Chart w s)
include c

theorem compare_averages :
    s.area ≤ weighted w s 1 ∧
    w.target*transformed w s ≤ weighted w s 1 ∧
    w.reverse*s.area ≤ weighted w s (-1) := by
  unfold weighted transformed
  refine ⟨integral_mono c.finite (c.curvature 1 (by simp)) (fun t => w.floor_one (s.frame t)),?_,?_⟩
  · rw [← integral_const_mul]
    exact integral_mono (c.change.const_mul _) (c.curvature 1 (by simp))
      (fun t => w.compare (s.frame t))
  · rw [Leaf.area,← Leaf.zeroth]
    have u : Integrable (fun _ => w.reverse) s.face := by simpa using c.finite.const_mul w.reverse
    exact integral_mono u (c.curvature _ (by simp)) (fun t => w.negative (s.frame t))

theorem separator (hs : s.volume = 1/2) {C : ℝ} (h : 0 < C) :
    C*w.target ≤ mass w s C 1 ∧ C*w.reverse ≤ mass w s C (-1) := by
  obtain ⟨μ,prob,t,test⟩ := c.sample hs
  letI := prob
  obtain ⟨f,g,l⟩ := compare_averages c
  have b := t.area
  have p := absorb b w.sizes.1 w.sizes.2 f g (t.bias_bound w) (Ripple.sampled_bound test)
  have a : 1 ≤ √s.area := by simpa using sqrt_le_sqrt b
  have x : 0 ≤ w.reverse := by unfold Rates.reverse; positivity
  have r := (le_mul_of_one_le_right x b).trans l
  have q := r.trans (le_mul_of_one_le_left (x.trans r) a)
  simp only [mass,mul_assoc]
  exact ⟨mul_le_mul_of_nonneg_left p h.le,mul_le_mul_of_nonneg_left q h.le⟩

end SymmetryOrder.Rate.Shape.Sharp
