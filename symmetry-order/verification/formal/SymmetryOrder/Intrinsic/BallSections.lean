import SymmetryOrder.Intrinsic.ConeIntegral
import SymmetryOrder.Intrinsic.Euclidean

noncomputable section

open Set MeasureTheory Real Metric
open scoped Interval

namespace SymmetryOrder.Intrinsic.Balls.Cone

/-!
# Exact cross sections at both sides of the latitude of contact
-/

def cut (a : ℝ) : Set (ℝ × Three) :=
  box ∩ {p | 0 ≤ p.1 ∧ cos a ^ 2 * ‖p.2‖^2 ≤ (p.1*sin a)^2}

theorem measurable_cut (a : ℝ) : MeasurableSet (cut a) := by
  have e : MeasurableSet {p : ℝ × Three | cos a^2 * ‖p.2‖^2 ≤ (p.1*sin a)^2} :=
    measurableSet_le (by fun_prop) (by fun_prop)
  exact box_measurable.inter ((measurableSet_le measurable_const measurable_fst).inter e)

theorem in_box {x : ℝ} {y : Three} (p : (x,y) ∈ box) : x ∈ Icc (-1:ℝ) 1 := by
  change x^2+‖y‖^2 ≤ 1 at p
  constructor <;> nlinarith [sq_nonneg ‖y‖]

theorem box_section {x : ℝ} (h : x ∈ Icc (-1:ℝ) 1) :
    slices box x = round x * factor := by
  apply section_ball (sqrt_nonneg _)
  intro y
  change x^2 + ‖y‖^2 ≤ 1 ↔ _
  have l : 0 ≤ 1-x^2 := by nlinarith [h.1,h.2]
  rw [Real.le_sqrt (norm_nonneg _) l]
  constructor <;> intro h' <;> linarith only [h']

variable {a x : ℝ}

theorem inner_case (ha : a ∈ Balls.range) (c : 0 < cos a) (h : x ∈ Icc 0 (cos a)) :
    slices (cut a) x = linear a x * factor := by
  have hx := h.1
  have hs := sin_nonneg_of_nonneg_of_le_pi ha.1.le (ha.2.trans (by linarith [pi_pos]))
  apply section_ball (mul_nonneg hx (div_nonneg hs c.le))
  intro y
  change (x^2+‖y‖^2 ≤ 1 ∧ 0 ≤ x ∧ cos a^2*‖y‖^2 ≤ (x*sin a)^2) ↔ _
  rw [← mul_div_assoc,le_div_iff₀ c,← sq_le_sq₀ (mul_nonneg (norm_nonneg _) c.le)
    (mul_nonneg hx hs),mul_pow ‖y‖,mul_comm (‖y‖^2)]
  refine ⟨fun e => e.2.2,fun e => ⟨?_,hx,e⟩⟩
  have l := pow_le_pow_left₀ hx h.2 2
  apply le_of_mul_le_mul_left _ (sq_pos_of_pos c)
  rw [mul_pow] at e
  nlinarith only [l,e,congrArg (fun z => x^2*z) (sin_sq_add_cos_sq a)]

theorem outer_case (ha : a ∈ Balls.range) (h : x ∈ Icc (cos a) 1) :
    slices (cut a) x = round x * factor := by
  have hc : 0 ≤ cos a := cos_nonneg_of_mem_Icc
    ⟨le_trans (by linarith [pi_pos]) ha.1.le,ha.2⟩
  have hx := hc.trans h.1
  have l := pow_le_pow_left₀ hc h.1 2
  have sub : x ∈ Icc (-1:ℝ) 1 := ⟨by linarith,h.2⟩
  rw [← box_section sub]
  have eq : Prod.mk x ⁻¹' cut a = Prod.mk x ⁻¹' box := by
    ext y
    refine ⟨fun e => e.1,fun e => ⟨e,hx,?_⟩⟩
    change x^2+‖y‖^2 ≤ 1 at e
    change cos a ^2*‖y‖^2 ≤ (x*sin a)^2
    rw [mul_pow]
    nlinarith only [l,mul_le_mul_of_nonneg_left e (sq_nonneg (cos a)),
      congrArg (fun z => x^2*z) (sin_sq_add_cos_sq a)]
  rw [slices,slices,eq]

theorem localize {D : Set (ℝ × Three)} (m : MeasurableSet D) (s : D ⊆ box)
    {l u : ℝ} (h : l ≤ u) (support : ∀ x y, (x,y) ∈ D → x ∈ Icc l u) :
    (volume.prod volume).real D = ∫ x in l..u, slices D x := by
  rw [(disintegrate m s).2,intervalIntegral.integral_of_le h,← integral_Icc_eq_integral_Ioc,
    ← integral_indicator measurableSet_Icc]
  congr 1
  funext x
  by_cases hx : x ∈ Icc l u
  · rw [indicator_of_mem hx]
  rw [indicator_of_notMem hx]
  exact section_zero fun y e => hx (support x y e)

theorem volume_box :
    (volume.prod volume).real box = (∫ x in (-1:ℝ)..1, round x) * factor := by
  have b : (-1:ℝ) ≤ 1 := by norm_num
  rw [localize box_measurable (Subset.refl _) b (fun _ _ => in_box),
    ← intervalIntegral.integral_mul_const]
  apply intervalIntegral.integral_congr
  rw [uIcc_of_le b]
  exact fun _ => box_section

theorem volume_cut (ha : a ∈ Balls.range) :
    (volume.prod volume).real (cut a) = fraction a * (volume.prod volume).real box := by
  have hc : 0 ≤ cos a := cos_nonneg_of_mem_Icc
    ⟨le_trans (by linarith [pi_pos]) ha.1.le,ha.2⟩
  have hi := (disintegrate (measurable_cut a) inter_subset_left).1
  have l : (∫ x in (0:ℝ)..cos a, slices (cut a) x) =
      (∫ x in (0:ℝ)..cos a, linear a x) * factor := by
    by_cases eq : 0 = cos a
    · rw [← eq]; simp
    rw [← intervalIntegral.integral_mul_const]
    apply intervalIntegral.integral_congr
    rw [uIcc_of_le hc]
    exact fun _ => inner_case ha (hc.lt_of_ne eq)
  have u : (∫ x in cos a..1, slices (cut a) x) = (∫ x in cos a..1, round x) * factor := by
    rw [← intervalIntegral.integral_mul_const]
    apply intervalIntegral.integral_congr
    rw [uIcc_of_le (cos_le_one a)]
    exact fun _ => outer_case ha
  rw [localize (measurable_cut a) inter_subset_left zero_le_one
    (fun _ _ e => ⟨e.2.1,(in_box e.1).2⟩),
    ← intervalIntegral.integral_add_adjacent_intervals (hi.intervalIntegrable (a := 0) (b := cos a))
      hi.intervalIntegrable,l,u,← add_mul,ratio ha,volume_box,mul_assoc]

end SymmetryOrder.Intrinsic.Balls.Cone
