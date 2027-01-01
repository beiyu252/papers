import Unified.PriorLaws
import Mathlib.Analysis.NormedSpace.HahnBanach.Separation

/-! A sharp comparison in the plane of the two error costs. Randomization
is needed on the simulating side only. The comparison includes a uniform
additive defect in raw Bayes risk. -/
noncomputable section
namespace Unified.Cosmos
open Set MeasureTheory
open scoped ENNReal

variable {X Y : Type*} {E : Errors X} {F : Errors Y} {S : Set X} {U : Set Y}
  {δ : ℝ}

def upper (E : Errors X) (S : Set X) : Set (ℝ × ℝ) :=
  {p | ∃ x ∈ S, E.miss x ≤ p.1 ∧ E.alarm x ≤ p.2}

def Within (E : Errors X) (S : Set X) (F : Errors Y) (U : Set Y) (δ : ℝ) : Prop :=
  ∀ x ∈ S, ∀ ε : ℝ, 0 < ε → ∃ y ∈ U,
    F.miss y ≤ E.miss x + δ + ε ∧ F.alarm y ≤ E.alarm x + δ + ε

theorem zero_within : Within E S F U 0 ↔ Emulates E S F U := by
  simp only [Within,Emulates,add_zero]

theorem approximate_risk (ok : Calibrated E S) (sim : Within E S F U δ)
    {t : ℝ} (ht : t ∈ Ioo (0:ℝ) 1) :
    bayes F U t ≤ bayes E S t + δ := by
  apply sub_le_iff_le_add.mp
  refine le_bayes ok fun x hx => le_of_forall_pos_le_add fun ε he => ?_
  obtain ⟨y,hy,hm,ha⟩ := sim x hx ε he
  rw [sub_le_iff_le_add]
  apply (bayes_le F ht hy).trans
  unfold risk
  apply (add_le_add (mul_le_mul_of_nonneg_left hm ht.1.le)
    (mul_le_mul_of_nonneg_left ha (sub_nonneg.mpr ht.2.le))).trans_eq
  ring

theorem dual_pair (l : StrongDual ℝ (ℝ × ℝ)) (x y : ℝ) :
    l (x,y) = x * l (1,0) + y * l (0,1) := by
  have e : (x,y) = x • ((1,0) : ℝ × ℝ) + y • ((0,1) : ℝ × ℝ) := by
    ext <;> simp
  rw [e, map_add, map_smul, map_smul, smul_eq_mul, smul_eq_mul]

theorem positive_axes (ou : Calibrated F U) {l : StrongDual ℝ (ℝ × ℝ)}
    {p q c : ℝ} (hp : 0 ≤ p) (hq : 0 ≤ q) (small : l (p,q) < c)
    (large : ∀ b ∈ closure (upper F U), c < l b) : 0 < l (1,0) ∧ 0 < l (0,1) := by
  obtain ⟨a,ha,am,aa⟩ := ou 0
  obtain ⟨b,hb,bm,ba⟩ := ou 1
  have e := large (p+1,q) (subset_closure
    ⟨a,ha,show F.miss a ≤ p+1 by rw [am]; linarith,show F.alarm a ≤ q by rw [aa]; linarith⟩)
  have f := large (p,q+1) (subset_closure
    ⟨b,hb,show F.miss b ≤ p by rw [bm]; linarith,show F.alarm b ≤ q+1 by rw [ba]; linarith⟩)
  rw [dual_pair] at e f small
  constructor <;> linarith

theorem normalize_plane {l : StrongDual ℝ (ℝ × ℝ)}
    (pos : 0 < l (1,0) ∧ 0 < l (0,1)) :
    ∃ t ∈ Ioo (0:ℝ) 1, ∃ w : ℝ, 0 < w ∧
      ∀ a b : ℝ, l (a,b) = w * (t*a + (1-t)*b) := by
  have h := add_pos pos.1 pos.2
  refine ⟨l (1,0) / (l (1,0) + l (0,1)),
    ⟨div_pos pos.1 h,(div_lt_one h).mpr (lt_add_of_pos_right _ pos.2)⟩,_,h,?_⟩
  intro a b
  rw [dual_pair]
  field_simp
  ring

theorem error_closure (ou : Calibrated F U) (mix : Convex ℝ (upper F U))
    (hd : 0 ≤ δ) (bound : ∀ t ∈ Ioo (0:ℝ) 1, bayes F U t ≤ bayes E S t + δ)
    {x : X} (hx : x ∈ S) : (E.miss x + δ,E.alarm x + δ) ∈ closure (upper F U) := by
  by_contra bad
  obtain ⟨l,c,small,large⟩ := geometric_hahn_banach_point_closed mix.closure isClosed_closure bad
  obtain ⟨t,ht,w,hw,rep⟩ := normalize_plane
    (positive_axes ou (add_nonneg (E.left x) hd) (add_nonneg (E.right x) hd) small large)
  have low : c / w ≤ bayes F U t := by
    refine le_bayes ou fun y hy => (div_le_iff₀' hw).mpr ?_
    have e := large (F.miss y,F.alarm y) (subset_closure ⟨y,hy,le_rfl,le_rfl⟩)
    rw [rep] at e
    exact e.le
  have high := low.trans ((bound _ ht).trans (add_le_add_right (bayes_le E ht hx) δ))
  rw [rep] at small
  have f := (div_le_iff₀' hw).mp high
  unfold risk at f
  linarith

theorem sharp_comparison (ok : Calibrated E S) (ou : Calibrated F U)
    (mix : Convex ℝ (upper F U)) (hd : 0 ≤ δ) :
    Within E S F U δ ↔ ∀ t ∈ Ioo (0:ℝ) 1, bayes F U t ≤ bayes E S t + δ := by
  refine ⟨fun sim _ ht => approximate_risk ok sim ht,fun bound x hx ε he => ?_⟩
  have hm := error_closure ou mix hd bound hx
  rw [mem_closure_iff] at hm
  obtain ⟨_,⟨hm,ha⟩,y,hy,em,ea⟩ := hm _
    ((isOpen_lt continuous_fst (continuous_const (y := E.miss x + δ + ε))).inter
      (isOpen_lt continuous_snd (continuous_const (y := E.alarm x + δ + ε))))
    ⟨lt_add_of_pos_right _ he, lt_add_of_pos_right _ he⟩
  exact ⟨y,hy,em.trans hm.le,ea.trans ha.le⟩

theorem comparison (ok : Calibrated E S) (ou : Calibrated F U)
    (mix : Convex ℝ (upper F U)) :
    Emulates E S F U ↔ ∀ t ∈ Ioo (0:ℝ) 1, profile E S t ≤ profile F U t := by
  refine ⟨fun sim _ ht => processing ok sim ht, fun h => ?_⟩
  rw [← zero_within,sharp_comparison ok ou mix le_rfl]
  intro t ht
  rw [add_zero]
  exact (div_le_div_iff_of_pos_right (normalizer ht)).mp (sub_le_sub_iff_left _ |>.mp (h t ht))

theorem recovery_iff (ok : Calibrated E S) (ou : Calibrated F U)
    (mix : Convex ℝ (upper E S)) (sim : Emulates E S F U)
    {ν : Measure ℝ} [Measure.IsOpenPosMeasure ν] (fin : total E S ν ≠ ∞) :
    total E S ν = total F U ν ↔ Emulates F U E S := by
  rw [one_finite ok ou sim fin]
  exact ⟨fun e => (comparison ou ok mix).mpr fun _ ht => (e ht).ge,
    fun b => (two_way ok ou sim b).1⟩

end Unified.Cosmos
