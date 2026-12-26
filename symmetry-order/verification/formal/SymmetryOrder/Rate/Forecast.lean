import SymmetryOrder.Rate.ClosedTotal

noncomputable section

open Real Set
open scoped ENNReal

namespace SymmetryOrder.Rate

open Radial Radial.ProperRound Radial.Kinetic

/-!
# Forecast a later detector setting from earlier particle records

The right side for the later even gain contains no later velocity,
gain or gravitational mass. Completeness of the two detector slices
and free tracking of occupations are different physical inputs.
-/

variable {A B D : Type*} [AddCommGroup A] [AddCommGroup B] [AddCommGroup D]
    [Module ℝ A] [Module ℝ B] [Module ℝ D]
    {P : Experiment A} {Q : Experiment B} {U : Experiment D}
    {ι : Type*} [Fintype ι] (b : Gas ι)
    {G r t : ℝ} {a : ℝ → ℝ}

theorem partition_bounds {G x y i p q : ℝ}
    (hg : 0 < G) (hx : 0 < x) (hy : 0 < y) (hi : 0 < i) (hp : 0 < p) (hq : 0 < q)
    (hl : x/y*massRead G x i p ≤ massRead G y i q)
    (hu : massRead G y i q ≤ massRead G x i p) :
    y/x*p ≤ q ∧ q ≤ (y/x)^2*p := by
  unfold massRead at hl hu
  constructor
  · field_simp at hu ⊢
    linarith
  · field_simp at hl ⊢
    linarith

theorem forecast (L : Link P Q U) (hg : 0 < G) (hr : b.source a G r) (ht : b.source a G t)
    (hs : b.stable r t) (ha : a r ≤ a t) (hp : 0 < reference Q (deriv a r)) :
    let i := reference Q (deriv a r)
    let ratio := a t / a r
    let M := b.forecast r (a t)
    let S := U.even (deriv a t)
    let S₀ := Q.even (deriv a r)
    0 < M ∧ S = a t*i/(2*G*M) ∧
    (deriv a t)^2 = 2*G*M/a t-1 ∧
    ratio*S₀ ≤ S ∧ S ≤ ratio^2*S₀ ∧ ratio ≤ 1+(deriv a r)^2 ∧
    variation ((metric a).mass G t) = 2*M := by
  dsimp only
  let L₀ : Link P Q Q := ⟨L.start,L.start,L.cost,L.initially,L.initially⟩
  have hs₀ := (L₀.decode hp (deriv a r)).1
  have hs₁ := (L.decode hp (deriv a t)).1
  have m₀ := (calibrated_equator L₀ hp hg hr.1 (standard G (a r))).2.1
  have m₁ := (calibrated_equator L hp hg ht.1 (standard G (a t))).2.1
  obtain ⟨_,hf,hl,hu,_⟩ := b.scale_law hg hr ht hs ha
  dsimp only at hf hl hu
  rw [← m₀,← m₁] at hl hu
  have e := m₁.trans hf
  obtain ⟨pl,pu⟩ := partition_bounds hg hr.1 ht.1 hp hs₀ hs₁ hl hu
  have htr := ht.1
  have hrr := hr.1
  have hm : 0 < b.forecast r (a t) := by rw [← e,massRead]; positivity
  refine ⟨hm,?_,?_,pl,pu,?_,?_⟩
  · rw [← e,massRead]
    field_simp
  · rw [← hf,equator ht.1,peak]
    field_simp
    ring
  · have hi : U.even (deriv a t) ≤ reference Q (deriv a r) := by
      rw [L.transport,(U.readings _).1,div_le_iff₀ (by positivity)]
      nlinarith [mul_nonneg U.bounds.1 (sq_nonneg (deriv a t))]
    apply le_of_mul_le_mul_right _ hs₀
    apply (pl.trans hi).trans
    rw [reference,Q.panel,(Q.readings _).1]
    field_simp
    exact le_rfl
  · rw [ProperRound.total hg ht.1,hf]

end SymmetryOrder.Rate
