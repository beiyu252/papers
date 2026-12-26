import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse
import SymmetryOrder.Gravity.Matter

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Radial.Round

/-!
# The round distance used on the sphere and cylinder (§§18 and 20)

Use the angle in the ambient Euclidean space. The original subtype
topology is proved to be the topology of the intrinsic distance.
-/

open Real

abbrev Unit (n : ℕ) := Metric.sphere (0 : EuclideanSpace ℝ (Fin n)) 1

variable {n : ℕ}

def arc (x y : Unit n) := arccos (inner ℝ x.val y.val)

lemma unit (x : Unit n) : ‖x.val‖ = 1 := by simp

lemma range (x y : Unit n) : inner ℝ x.val y.val ∈ Icc (-1:ℝ) 1 := by
  have h := abs_real_inner_le_norm x.val y.val
  rw [unit,unit,one_mul] at h
  exact abs_le.mp h

lemma cosine (x y : Unit n) : cos (arc x y) = inner ℝ x.val y.val :=
  cos_arccos (range x y).1 (range x y).2

lemma self (x : Unit n) : arc x x = 0 := by
  rw [arc,real_inner_self_eq_norm_sq,unit,one_pow,arccos_one]

lemma symmetry (x y : Unit n) : arc x y = arc y x := by rw [arc,arc,real_inner_comm]

def perpendicular (x y : Unit n) := x.val - (inner ℝ y.val x.val) • y.val

lemma sine (x y : Unit n) : sin (arc x y) = ‖perpendicular x y‖ := by
  rw [symmetry,arc,sin_arccos,← sqrt_sq (norm_nonneg (perpendicular _ _))]
  congr 1
  rw [perpendicular,norm_sub_sq_real,real_inner_smul_right,norm_smul,Real.norm_eq_abs,
    unit,unit,mul_one,sq_abs,real_inner_comm x.val y.val]
  ring

theorem triangle (x y z : Unit n) : arc x z ≤ arc x y + arc y z := by
  have hp : arc x z ≤ π := arccos_le_pi _
  rcases le_total π (arc x y + arc y z) with h|h
  · exact hp.trans h
  have hn : 0 ≤ arc x y + arc y z := add_nonneg (arccos_nonneg _) (arccos_nonneg _)
  rw [← arccos_cos hn h]
  apply arccos_le_arccos
  rw [cos_add,cosine,cosine,sine,symmetry y z,sine]
  have hh := (abs_le.mp (abs_real_inner_le_norm (perpendicular x y) (perpendicular z y))).1
  simp only [perpendicular,inner_sub_left,inner_sub_right,real_inner_smul_left,
    real_inner_smul_right,real_inner_self_eq_norm_sq,unit,one_pow] at hh
  rw [real_inner_comm x.val y.val] at hh
  unfold perpendicular
  rw [real_inner_comm x.val y.val]
  linarith

lemma chord (x y : Unit n) : dist x y ≤ arc x y := by
  have h : dist x y ^ 2 = (2*sin (arc x y/2))^2 := by
    change dist x.val y.val ^ 2 = _
    rw [dist_eq_norm,norm_sub_sq_real,unit,unit,← cosine]
    have ht := cos_two_mul (arc x y/2)
    rw [mul_div_cancel₀ _ (by norm_num : (2:ℝ) ≠ 0)] at ht
    nlinarith only [ht,sin_sq_add_cos_sq (arc x y/2)]
  have a : 0 ≤ arc x y := arccos_nonneg _
  have b : arc x y ≤ π := arccos_le_pi _
  have h0 : 0 ≤ sin (arc x y/2) := sin_nonneg_of_nonneg_of_le_pi (by linarith) (by linarith)
  have h1 := sin_le (show 0 ≤ arc x y/2 by linarith)
  nlinarith

variable {a : ℝ}

theorem open_iff (ha : 0 < a) (s : Set (Unit n)) :
    IsOpen s ↔ ∀ x ∈ s, ∃ ε > 0, ∀ y, a * arc x y < ε → y ∈ s := by
  constructor
  · intro h x hx
    obtain ⟨ε,hε,hs⟩ := Metric.isOpen_iff.mp h x hx
    refine ⟨a*ε,mul_pos ha hε,fun y hy => hs ?_⟩
    rw [Metric.mem_ball,dist_comm]
    exact (chord x y).trans_lt ((mul_lt_mul_iff_right₀ ha).mp hy)
  · intro h
    apply isOpen_iff_mem_nhds.mpr
    intro x hx
    obtain ⟨ε,hε,hs⟩ := h x hx
    have hc : Continuous (fun y : Unit n => a * arc x y) :=
      continuous_const.mul (continuous_arccos.comp
        (continuous_const.inner continuous_subtype_val))
    exact Filter.mem_of_superset (hc.continuousAt.preimage_mem_nhds
      (gt_mem_nhds (by simp [self,hε]))) (fun y hy => hs y hy)

def intrinsic (n : ℕ) (ha : 0 < a) : MetricSpace (Unit n) :=
  MetricSpace.ofDistTopology (fun x y => a * arc x y)
    (fun x => by simp only [self,mul_zero])
    (fun x y => by dsimp only; rw [symmetry])
    (fun x y z => by rw [← mul_add];exact mul_le_mul_of_nonneg_left (triangle x y z) ha.le)
    (open_iff ha)
    (fun x y e => dist_le_zero.mp ((chord x y).trans
      ((mul_eq_zero.mp e).resolve_left ha.ne').le))

theorem compact (n : ℕ) (ha : 0 < a) :
    @CompactSpace (Unit n) (intrinsic n ha).toPseudoMetricSpace.toUniformSpace.toTopologicalSpace :=
  isCompact_iff_compactSpace.mp (isCompact_sphere _ _)

end Radial.Round

end SymmetryOrder

end
