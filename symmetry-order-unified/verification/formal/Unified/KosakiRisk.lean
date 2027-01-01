import Unified.DecisionRisk
import Mathlib.MeasureTheory.Function.JacobianOneDim

/-! The positive variational integral in nats. Changing variables before
taking any improper differences keeps singular pairs within the statement. -/
noncomputable section
namespace Unified.Cosmos
open Set MeasureTheory
open scoped ENNReal

variable {X : Type*} {E : Errors X} {S : Set X}

def parallelCost (E : Errors X) (S : Set X) (r : ℝ) : ℝ :=
  sInf ((fun x => E.miss x / r + E.alarm x) '' S)

def kosaki (E : Errors X) (S : Set X) : ℝ≥0∞ :=
  ∫⁻ r in Ioi (0:ℝ), ENNReal.ofReal ((1+r)⁻¹ - parallelCost E S r)

def priorAt (r : ℝ) : ℝ := (1+r)⁻¹

theorem prior_interior {r : ℝ} (hr : 0 < r) : priorAt r ∈ Ioo (0:ℝ) 1 := by
  unfold priorAt
  exact ⟨by positivity,inv_lt_one_of_one_lt₀ (by linarith)⟩

theorem prior_range : priorAt '' Ioi (0:ℝ) = Ioo 0 1 := by
  ext t
  constructor
  · rintro ⟨r,hr,rfl⟩
    exact prior_interior hr
  · intro ht
    refine ⟨t⁻¹ - 1,sub_pos.mpr ((one_lt_inv₀ ht.1).mpr ht.2),?_⟩
    simp [priorAt]

theorem prior_injective : InjOn priorAt (Ioi (0:ℝ)) := by
  intro x _ y _ h
  exact add_left_cancel (inv_injective h)

theorem prior_derivative {r : ℝ} (hr : 0 < r) :
    HasDerivWithinAt priorAt (-(priorAt r)^2) (Ioi 0) r := by
  have h := ((hasDerivAt_id' r).const_add 1).inv (by linarith : 1+r ≠ 0)
  unfold priorAt
  simpa only [inv_pow, neg_div, one_div] using h.hasDerivWithinAt (s := Ioi 0)

theorem parallel_eq (ok : Calibrated E S) {r : ℝ} (hr : 0 < r) :
    parallelCost E S r = bayes E S (priorAt r) / (1-priorAt r) := by
  have ht := prior_interior hr
  have hu := sub_pos.mpr ht.2
  have factor (x : X) : risk E (priorAt r) x =
      (E.miss x / r + E.alarm x) * (1-priorAt r) := by
    unfold risk priorAt
    field_simp
    ring
  apply le_antisymm
  · apply (le_div_iff₀ hu).mpr
    refine le_bayes ok fun x hx => ?_
    rw [factor]
    apply mul_le_mul_of_nonneg_right _ hu.le
    refine csInf_le ⟨0, ?_⟩ (mem_image_of_mem _ hx)
    rintro _ ⟨y,_,rfl⟩
    exact add_nonneg (div_nonneg (E.left y) hr.le) (E.right y)
  · refine le_csInf ((inhabited ok).image _) ?_
    rintro _ ⟨x,hx,rfl⟩
    exact (div_le_iff₀ hu).mpr ((bayes_le E ht hx).trans_eq (factor x))

theorem parallel_integrand (ok : Calibrated E S) {r : ℝ} (hr : 0 < r) :
    (1+r)⁻¹ - parallelCost E S r = (priorAt r)^2 *
      (profile E S (priorAt r) / priorAt r) := by
  have ht := prior_interior hr
  have hp := ht.1
  have hu := sub_pos.mpr ht.2
  rw [parallel_eq ok hr, profile]
  change priorAt r - _ = _
  field_simp

theorem kosaki_identity (ok : Calibrated E S) :
    kosaki E S = total E S volume := by
  unfold total
  rw [← prior_range, lintegral_image_eq_lintegral_abs_deriv_mul
    (f' := fun r => -(priorAt r)^2) measurableSet_Ioi
    (fun _ hr => prior_derivative hr) prior_injective]
  apply setLIntegral_congr_fun measurableSet_Ioi
  intro r hr
  dsimp only
  rw [parallel_integrand ok hr, abs_neg, abs_of_nonneg (sq_nonneg _),
    ENNReal.ofReal_mul (sq_nonneg _)]

end Unified.Cosmos
