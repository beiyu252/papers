import Unified.FieldStates
import Unified.KosakiRisk

/-! Classical developments modulo gauge. A Cauchy datum is sufficient
when its fibers are the gauge classes. We also prove the converse for
all point preparations with bounded separating scores. -/
noncomputable section
namespace Unified.Histories
open Set Function MeasureTheory Cosmos
open scoped ENNReal

variable {H Q D A R : Type*} (q : H → Q) (data : H → D)

def CompleteData (q : H → Q) (data : H → D) : Prop :=
  ∀ x y, data x = data y ↔ q x = q y

def accessible (r : A → H → R) (data : H → D) (S : Set A) : Set A :=
  {z | z ∈ S ∧ (r z).FactorsThrough data}

theorem descends (ok : CompleteData q data) (f : H → R) :
    f.FactorsThrough data ↔ f.FactorsThrough q :=
  ⟨fun h _ _ e => h ((ok _ _).mpr e),fun h _ _ e => h ((ok _ _).mp e)⟩

theorem observer_eq (ok : CompleteData q data) (r : A → H → R) (S : Set A) :
    accessible r data S = accessible r q S := by
  ext z
  exact and_congr_right fun _ => descends q data ok (r z)

theorem development (ok : CompleteData q data) (r : A → H → R) (S : Set A)
    (E : Errors A) :
    profile E (accessible r data S) = profile E (accessible r q S) ∧
    (∀ ν, total E (accessible r data S) ν = total E (accessible r q S) ν) ∧
      kosaki E (accessible r data S) = kosaki E (accessible r q S) := by
  rw [observer_eq q data ok]
  exact ⟨rfl,fun _ => rfl,rfl⟩

theorem bounded_factor [NormedAddCommGroup R] (ok : CompleteData q data)
    {f : H → R} (invariant : f.FactorsThrough q)
    {C : ℝ} (pos : 0 ≤ C) (bound : ∀ x, ‖f x‖ ≤ C) :
    ∃ g : D → R, f = g ∘ data ∧ ∀ y, ‖g y‖ ≤ C := by
  have fac := (descends q data ok f).mpr invariant
  refine ⟨Function.extend data f 0,(fac.extend_comp _).symm,?_⟩
  intro y
  by_cases e : ∃ x, data x = y
  · obtain ⟨x,rfl⟩ := e
    change ‖(Function.extend data f 0 ∘ data) x‖ ≤ C
    rw [fac.extend_comp]
    exact bound x
  · rw [Function.extend_apply' _ _ _ e, Pi.zero_apply, norm_zero]
    exact pos

def point (x : H) : Input (H → ℝ) where
  read := LinearMap.proj x
  unit := rfl
  realStar _ := rfl
  positive f := mul_self_nonneg (f x)

def boundedScores (data : H → D) : Set (H → ℝ) :=
  {f | (∃ C, ∀ x, |f x| ≤ C) ∧ f.FactorsThrough data}

theorem constant_scores : Scalars (boundedScores data) := by
  intro r
  exact ⟨⟨|r|,fun x => by simp⟩,fun _ _ _ => rfl⟩

theorem point_cost (x y : H) (t : ℝ) (z : H → ℝ) :
    risk (quantum (point x) (point y)) t z =
      t * (1-z x)^2 + (1-t)*(z y)^2 := by
  rw [pow_two,pow_two]
  rfl

theorem point_profile (x y : H) {t : ℝ} (ht : t ∈ Ioo (0:ℝ) 1) :
    profile (quantum (point x) (point y)) (boundedScores data) t =
      @ite ℝ (data x = data y) (Classical.propDecidable _) 0 1 := by
  classical
  let E := quantum (point x) (point y)
  have ok := normalized (point x) (point y) (constant_scores data)
  obtain ⟨lo,hi⟩ := bayes_bounds ok ht
  by_cases eq : data x = data y
  · rw [if_pos eq]
    have lower : t*(1-t) ≤ bayes E (boundedScores data) t := by
      apply le_bayes ok
      intro z hz
      rw [point_cost,hz.2 eq]
      nlinarith [sq_nonneg (z y-t)]
    rw [profile,le_antisymm hi lower,div_self (normalizer ht).ne',sub_self]
  · rw [if_neg eq]
    let f : H → ℝ := fun h => if data h = data x then 1 else 0
    have mem : f ∈ boundedScores data := by
      refine ⟨⟨1,fun h => ?_⟩,?_⟩
      · unfold f
        split <;> norm_num
      · intro a b e
        simp only [f,e]
    have upper := bayes_le E ht mem
    rw [show E = quantum (point x) (point y) from rfl,point_cost] at upper
    simp [f,Ne.symm eq] at upper
    rw [profile,le_antisymm upper lo,zero_div,sub_zero]

theorem detects_gauge {t : ℝ} (ht : t ∈ Ioo (0:ℝ) 1) :
    CompleteData q data ↔
      ∀ x y, profile (quantum (point x) (point y)) (boundedScores data) t =
        profile (quantum (point x) (point y)) (boundedScores q) t := by
  classical
  constructor
  · intro ok x y
    rw [point_profile data x y ht,point_profile q x y ht]
    simp only [ok x y]
  · intro h x y
    have e := h x y
    rw [point_profile data x y ht,point_profile q x y ht] at e
    constructor
    · intro a
      by_contra b
      simp [a,b] at e
    · intro a
      by_contra b
      simp [a,b] at e

end Unified.Histories
