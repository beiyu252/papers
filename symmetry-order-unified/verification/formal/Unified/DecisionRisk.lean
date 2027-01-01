import Unified.Integral
import Mathlib.Analysis.Convex.Continuous

/-! Two error costs, with no finiteness or compactness assumption on the
decision class. The operational quantity uses the infimum of unscaled risk.
Its concavity supplies all the measurability needed for arbitrary priors. -/
noncomputable section
namespace Unified.Cosmos
open Set Filter Topology MeasureTheory
open scoped ENNReal

structure Errors (X : Type*) where
  miss : X → ℝ
  alarm : X → ℝ
  left : ∀ x, 0 ≤ miss x
  right : ∀ x, 0 ≤ alarm x

variable {X Y : Type*} {E : Errors X} {F : Errors Y} {S T : Set X} {U : Set Y}
  {t : ℝ}

def Calibrated (E : Errors X) (S : Set X) : Prop :=
  ∀ t : ℝ, ∃ x ∈ S, E.miss x = (1-t)^2 ∧ E.alarm x = t^2

theorem inhabited (ok : Calibrated E S) : S.Nonempty := by
  obtain ⟨x,hx,_⟩ := ok 0
  exact ⟨x,hx⟩

def risk (E : Errors X) (t : ℝ) (x : X) : ℝ :=
  t * E.miss x + (1-t) * E.alarm x

def bayes (E : Errors X) (S : Set X) (t : ℝ) : ℝ :=
  sInf (risk E t '' S)

def profile (E : Errors X) (S : Set X) (t : ℝ) : ℝ :=
  1 - bayes E S t / (t * (1-t))

def total (E : Errors X) (S : Set X) (ν : Measure ℝ) : ℝ≥0∞ :=
  ∫⁻ t in Ioo (0:ℝ) 1, ENNReal.ofReal (profile E S t / t) ∂ν

theorem risk_pos (E : Errors X) (ht : t ∈ Ioo (0:ℝ) 1) (x : X) :
    0 ≤ risk E t x :=
  add_nonneg (mul_nonneg ht.1.le (E.left _))
    (mul_nonneg (sub_nonneg.mpr ht.2.le) (E.right _))

theorem bayes_le (E : Errors X) (ht : t ∈ Ioo (0:ℝ) 1) {x : X} (hx : x ∈ S) :
    bayes E S t ≤ risk E t x := by
  refine csInf_le ⟨0, ?_⟩ (mem_image_of_mem _ hx)
  rintro _ ⟨y,_,rfl⟩
  exact risk_pos E ht y

theorem le_bayes (ok : Calibrated E S) {b : ℝ}
    (hb : ∀ x ∈ S, b ≤ risk E t x) : b ≤ bayes E S t := by
  refine le_csInf ((inhabited ok).image _) ?_
  rintro _ ⟨x,hx,rfl⟩
  exact hb x hx

theorem bayes_bounds (ok : Calibrated E S) (ht : t ∈ Ioo (0:ℝ) 1) :
    0 ≤ bayes E S t ∧ bayes E S t ≤ t*(1-t) := by
  obtain ⟨x,hx,hm,ha⟩ := ok t
  refine ⟨le_bayes ok (fun x _ => risk_pos _ ht x), (bayes_le E ht hx).trans_eq ?_⟩
  rw [risk,hm,ha]
  ring

theorem normalizer (ht : t ∈ Ioo (0:ℝ) 1) : 0 < t*(1-t) :=
  mul_pos ht.1 (sub_pos.mpr ht.2)

theorem unit_profile (ok : Calibrated E S) (ht : t ∈ Ioo (0:ℝ) 1) :
    profile E S t ∈ Icc (0:ℝ) 1 := by
  obtain ⟨lo,hi⟩ := bayes_bounds ok ht
  exact ⟨sub_nonneg.mpr ((div_le_one (normalizer ht)).mpr hi),
    sub_le_self _ (div_nonneg lo (normalizer ht).le)⟩

theorem concave (ok : Calibrated E S) :
    ConcaveOn ℝ (Ioo (0:ℝ) 1) (bayes E S) := by
  refine ⟨convex_Ioo _ _, ?_⟩
  intro s hs u hu a b ha hb hsum
  simp only [smul_eq_mul]
  refine le_bayes ok fun x hx => ?_
  apply (add_le_add (mul_le_mul_of_nonneg_left (bayes_le E hs hx) ha)
    (mul_le_mul_of_nonneg_left (bayes_le E hu hx) hb)).trans_eq
  unfold risk
  linear_combination E.alarm x * hsum

theorem continuous_profile (ok : Calibrated E S) :
    ContinuousOn (profile E S) (Ioo (0:ℝ) 1) := by
  exact continuousOn_const.sub (((concave ok).continuousOn isOpen_Ioo).div
    (show ContinuousOn (fun t : ℝ => t*(1-t)) _ from by fun_prop)
    (fun _ ht => (normalizer ht).ne'))

/-- A single implementation may depend on the decision and precision.
No channel on preparations and no common inverse are required. -/
def Emulates (E : Errors X) (S : Set X) (F : Errors Y) (U : Set Y) : Prop :=
  ∀ x ∈ S, ∀ ε : ℝ, 0 < ε → ∃ y ∈ U,
    F.miss y ≤ E.miss x + ε ∧ F.alarm y ≤ E.alarm x + ε

theorem processing (ok : Calibrated E S) (sim : Emulates E S F U)
    (ht : t ∈ Ioo (0:ℝ) 1) : profile E S t ≤ profile F U t := by
  have h : bayes F U t ≤ bayes E S t := by
    refine le_bayes ok fun x hx => le_of_forall_pos_le_add fun ε he => ?_
    obtain ⟨y,hy,hm,ha⟩ := sim x hx ε he
    apply (bayes_le F ht hy).trans
    unfold risk
    apply (add_le_add (mul_le_mul_of_nonneg_left hm ht.1.le)
      (mul_le_mul_of_nonneg_left ha (sub_nonneg.mpr ht.2.le))).trans_eq
    ring
  exact sub_le_sub_left (div_le_div_of_nonneg_right h (normalizer ht).le) _

theorem subset_simulation (E : Errors X) (h : S ⊆ T) : Emulates E S E T := by
  intro x hx ε he
  exact ⟨x,h hx,le_add_of_nonneg_right he.le,le_add_of_nonneg_right he.le⟩

theorem profile_mono (ok : Calibrated E S) (h : S ⊆ T)
    (ht : t ∈ Ioo (0:ℝ) 1) : profile E S t ≤ profile E T t :=
  processing ok (subset_simulation _ h) ht

theorem total_congr (h : EqOn (profile E S) (profile F U) (Ioo 0 1)) (ν : Measure ℝ) :
    total E S ν = total F U ν :=
  setLIntegral_congr_fun measurableSet_Ioo fun t ht => by rw [h ht]

theorem two_way (ok : Calibrated E S) (ou : Calibrated F U)
    (a : Emulates E S F U) (b : Emulates F U E S) :
    EqOn (profile E S) (profile F U) (Ioo 0 1) ∧
      ∀ ν, total E S ν = total F U ν := by
  have h : EqOn (profile E S) (profile F U) (Ioo 0 1) :=
    fun _ ht => le_antisymm (processing ok a ht) (processing ou b ht)
  exact ⟨h,total_congr h⟩

end Unified.Cosmos
