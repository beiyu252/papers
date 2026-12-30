import Unified.Law
import Mathlib.Analysis.SpecialFunctions.Log.NegMulLog

/-! Curvature of entropy on the line to the completely mixed state.
The first and second derivatives are only used below r=1. -/
noncomputable section
namespace Unified
open Finset SymmetryOrderLaw

/-- Each zero in (0,1] provides a distinct derivative zero strictly
to its left, since zero itself is a known additional root. -/
theorem rolle_anchored {s : Finset ℝ} {f g : ℝ → ℝ}
    (hs : ∀ x ∈ s, x ∈ Set.Ioc (0:ℝ) 1)
    (hc : ∀ x ∈ s, ContinuousOn f (Set.Icc 0 x))
    (hd : ∀ x ∈ Set.Ioo (0:ℝ) 1, HasDerivAt f (g x) x)
    (h0 : f 0 = 0) (hz : ∀ x ∈ s, f x = 0) :
    ∃ r : Finset ℝ, r.card = s.card ∧ (∀ x ∈ r, x ∈ Set.Ioo (0:ℝ) 1) ∧
      ∀ x ∈ r, g x = 0 := by
  have step (x : ℝ) (hx : x ∈ s) :
      ∃ z : ℝ, z ∈ Set.Ioo (0:ℝ) x ∧ g z = 0 ∧ ∀ y ∈ s, y < x → y < z := by
    let a := (insert (0:ℝ) s).filter (fun y => y < x)
    have ha : a.Nonempty := ⟨0,mem_filter.mpr ⟨mem_insert_self _ _, (hs x hx).1⟩⟩
    let b := a.max' ha
    have hb := mem_filter.mp (show b ∈ a from a.max'_mem ha)
    have hb0 : 0 ≤ b := a.le_max' 0 (mem_filter.mpr ⟨mem_insert_self _ _, (hs x hx).1⟩)
    have hbz : f b = 0 := by
      rcases mem_insert.mp hb.1 with e|e
      · exact e.symm ▸ h0
      · exact hz b e
    obtain ⟨z,hz',he⟩ := exists_hasDerivAt_eq_zero (f' := g) hb.2
      ((hc x hx).mono (Set.Icc_subset_Icc hb0 le_rfl)) (hbz.trans (hz x hx).symm)
      (fun y hy => hd y ⟨hb0.trans_lt hy.1, hy.2.trans_le (hs x hx).2⟩)
    refine ⟨z, ⟨hb0.trans_lt hz'.1,hz'.2⟩, he, fun y hy hyx => ?_⟩
    exact lt_of_le_of_lt (a.le_max' y (mem_filter.mpr ⟨mem_insert_of_mem hy,hyx⟩)) hz'.1
  choose! w hw using step
  have inc : StrictMonoOn w (s : Set ℝ) := by
    intro x hx y hy hxy
    exact (hw x hx).1.2.trans ((hw y hy).2.2 x hx hxy)
  refine ⟨s.image w,card_image_of_injOn inc.injOn,?_,?_⟩
  · intro z hz'
    obtain ⟨x,hx,rfl⟩ := mem_image.mp hz'
    exact ⟨(hw x hx).1.1,(hw x hx).1.2.trans_le (hs x hx).2⟩
  · intro z hz'
    obtain ⟨x,hx,rfl⟩ := mem_image.mp hz'
    exact (hw x hx).2.1

variable {ι : Type} [Fintype ι] [Nonempty ι]

def alongEntropy (p : ι → ℝ) (r : ℝ) := bits (dilute p r)
def alongSlope (p : ι → ℝ) (r : ℝ) :=
  (∑ i, (Real.log (dilute p r i)+1) * (p i-weight ι)) / Real.log 2
def alongCurvature (p : ι → ℝ) (r : ℝ) :=
  (∑ i, (p i-weight ι)^2 / dilute p r i) / Real.log 2

omit [Nonempty ι] in
theorem along_continuous (p : ι → ℝ) : Continuous (alongEntropy p) := by
  unfold alongEntropy bits dilute
  refine (continuous_const.add (continuous_finset_sum _ (fun i _ => ?_))).div_const _
  exact Real.Continuous.mul_log (by fun_prop)

theorem dilute_positive {p : ι → ℝ} (hp : ∀ i, 0 ≤ p i)
    {r : ℝ} (hr : r ∈ Set.Ico (0:ℝ) 1) (i : ι) : 0 < dilute p r i :=
  add_pos_of_nonneg_of_pos (mul_nonneg hr.1 (hp i))
    (mul_pos (sub_pos.mpr hr.2) (weight_pos ι))

omit [Nonempty ι] in
theorem dilute_deriv (p : ι → ℝ) (r : ℝ) (i : ι) :
    HasDerivAt (fun x => dilute p x i) (p i-weight ι) r := by
  have d := hasDerivAt_id' r
  simpa [dilute,sub_eq_add_neg] using
    (d.mul_const (p i)).add ((d.const_sub 1).mul_const (weight ι))

theorem slope_entropy {p : ι → ℝ} (hp : ∀ i, 0 ≤ p i)
    {r : ℝ} (hr : r ∈ Set.Ico (0:ℝ) 1) :
    HasDerivAt (alongEntropy p) (alongSlope p r) r := by
  have d (i : ι) (_ : i ∈ univ) :
      HasDerivAt (fun x => dilute p x i * Real.log (dilute p x i))
        ((Real.log (dilute p r i)+1)*(p i-weight ι)) r :=
    by
      have e := (Real.hasDerivAt_mul_log (dilute_positive hp hr i).ne').comp r
        (dilute_deriv p r i)
      exact e
  exact ((HasDerivAt.fun_sum d).const_add (Real.log (Fintype.card ι))).div_const _

theorem curvature_entropy {p : ι → ℝ} (hp : ∀ i, 0 ≤ p i)
    {r : ℝ} (hr : r ∈ Set.Ico (0:ℝ) 1) :
    HasDerivAt (alongSlope p) (alongCurvature p r) r := by
  have d (i : ι) (_ : i ∈ univ) :
      HasDerivAt (fun x => (Real.log (dilute p x i)+1)*(p i-weight ι))
        ((p i-weight ι)^2 / dilute p r i) r := by
    convert (((dilute_deriv p r i).log
      (dilute_positive hp hr i).ne').add_const 1).mul_const (p i-weight ι) using 1
    ring
  exact (HasDerivAt.fun_sum d).div_const _

omit [Nonempty ι] in
theorem gain_curvature (p : ι → ℝ) (r : ℝ) :
    gain p r = r*(1-r) * Real.log 2 * alongCurvature p r := by
  have hl : 0 < Real.log 2 := Real.log_pos (by norm_num)
  unfold alongCurvature
  rw [mul_assoc, mul_div_cancel₀ _ hl.ne', mul_sum]
  refine sum_congr rfl (fun i _ => ?_)
  rw [atom, dilute, mul_div_assoc]

theorem slope_zero {p : ι → ℝ} (hn : ∑ i, p i = 1) : alongSlope p 0 = 0 := by
  have hcard : (Fintype.card ι : ℝ) ≠ 0 := by positivity
  simp only [alongSlope, dilute, zero_mul, sub_zero, one_mul, zero_add, ← mul_sum,
    sum_sub_distrib, hn, sum_const, card_univ, nsmul_eq_mul, weight,
    mul_inv_cancel₀ hcard, sub_self, mul_zero, zero_div]

end Unified
