import Unified.HalfBit

/-! Quantitative certificates directly on a decision subspace. One
unitary probe suffices for the lower bound. The upper bound uses the
weight of the actual input in the chosen reference. -/
noncomputable section
namespace Unified.Cosmos
open Set MeasureTheory
open scoped ENNReal

variable {A : Type*} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]
  (ω η : Input A) (S : Submodule ℝ A) {t : ℝ}

theorem probe_lower (one : (1:A) ∈ S) {y : A} (hy : y ∈ S)
    (l : star y * y = 1) (r : y * star y = 1) (ht : t ∈ Ioo (0:ℝ) 1) :
    t*(1-t)*(ω.read y - η.read y)^2 ≤ profile (quantum ω η) S t := by
  let x := t • (1:A)
  let d := t*(1-t)*(ω.read y - η.read y)
  have base : risk (quantum ω η) t x = t*(1-t) := by
    rw [risk_expansion]
    simp [x,form,ω.unit,η.unit]
    ring
  have q : form ω η t y y = 1 := by rw [form,l,r,ω.unit,η.unit]; ring
  have e : defect ω η t x y = d := by simp [d,defect,x,form]; ring
  have test := scalar_increment ω η t d x y
  rw [e,q,base] at test
  have ok : x + d • y ∈ S := S.add_mem (S.smul_mem _ one) (S.smul_mem _ hy)
  have h := bayes_le (quantum ω η) ht (S := (S : Set A)) ok
  rw [profile,le_sub_comm,div_le_iff₀ (normalizer ht)]
  unfold d at test h
  linarith

theorem reference_upper (one : (1:A) ∈ S) (ht : t ∈ Ioo (0:ℝ) 1) :
    profile (quantum ω (three_quarters ω η)) S t ≤ t/(3+t) := by
  have hp : 0 < 3+t := by linarith [ht.1]
  have lo : 3*t*(1-t)/(3+t) ≤ bayes (quantum ω (three_quarters ω η)) S t := by
    refine le_bayes (normalized ω _ (fun r => S.smul_mem r one)) fun z _ => ?_
    have hm := variance ω (1-z)
    rw [map_sub,ω.unit] at hm
    have ha := variance ω (star z)
    rw [ω.realStar] at ha
    have hb : 3/4 * (ω.read z)^2 ≤ square (three_quarters ω η) (star z) := by
      change _ ≤ (1/2:ℝ)*(square ω (star z) + 1/2*(square ω (star z) + square η (star z)))
      have he : 0 ≤ square η (star z) := η.positive _
      linarith
    apply le_trans _ (add_le_add (mul_le_mul_of_nonneg_left hm ht.1.le)
      (mul_le_mul_of_nonneg_left hb (sub_nonneg.mpr ht.2.le)))
    rw [div_le_iff₀ hp]
    nlinarith [sq_nonneg ((3+t)*ω.read z-4*t)]
  rw [profile,sub_le_comm,le_div_iff₀ (normalizer ht)]
  refine le_trans ?_ lo
  field_simp
  exact le_of_eq (by ring)

end Unified.Cosmos
