import Unified.Control
import Unified.Mixture

/-! The two physical readings at a labelled fraction are affine
rescalings of a reciprocal sum or a shifted x log x sum. -/
noncomputable section
namespace Unified.Settings
open Finset

abbrev Label := Bool × ℝ
def valid (l : Label) := l.2 ∈ Set.Ioc (0:ℝ) 1
def offset (a : ℝ) (l : Label) := shift a (if l.1 then l.2/2 else l.2)
def term (a : ℝ) (l : Label) (x : ℝ) :=
  if l.1 then (x + offset a l)⁻¹ else (x + offset a l)*Real.log (x + offset a l)

theorem half {r : ℝ} (hr : r ∈ Set.Ioc (0:ℝ) 1) : r/2 ∈ Set.Ioo (0:ℝ) 1 :=
  ⟨half_pos hr.1, by linarith [hr.2]⟩

theorem shift_nonneg {a t : ℝ} (ha : 0 < a) (ht : t ∈ Set.Ioc (0:ℝ) 1) :
    0 ≤ shift a t := div_nonneg (mul_nonneg ha.le (sub_nonneg.mpr ht.2)) ht.1.le

theorem shift_decreases {a r s : ℝ} (ha : 0 < a)
    (hr : 0 < r) (hs : 0 < s) (lt : r < s) : shift a s < shift a r := by
  apply (div_lt_div_iff₀ hs hr).mpr
  linarith [mul_lt_mul_of_pos_left lt ha]

theorem offset_inj {a : ℝ} (ha : 0 < a) {l k : Label} (hl : valid l) (hk : valid k)
    (e : offset a l = offset a k) (h : l.1 = k.1) : l = k := by
  refine Prod.ext h ?_
  unfold offset at e
  rw [h] at e
  by_cases u : k.1 = true
  · simp only [u,if_true] at e
    linarith [shift_inj ha (half hl) (half hk) e]
  · simp only [u] at e
    rcases lt_trichotomy l.2 k.2 with t|t|t
    · exact False.elim ((shift_decreases ha hl.1 hk.1 t).ne e.symm)
    · exact t
    · exact False.elim ((shift_decreases ha hk.1 hl.1 t).ne e)

variable {I : Type} [Fintype I] [Nonempty I] {p q : I → ℝ}
def sample (p : I → ℝ) (l : Label) :=
  if l.1 then gain (dilute p l.2) (1/2) else bits (dilute p l.2)

theorem dilute_mass (m : ∑ i, p i = 1) (r : ℝ) :
    ∑ i, dilute p r i = 1 := by
  have hw : (Fintype.card I : ℝ) * weight I = 1 :=
    mul_inv_cancel₀ (by positivity)
  simp only [dilute,sum_add_distrib,← mul_sum,m,sum_const,card_univ,nsmul_eq_mul]
  rw [hw]
  ring

theorem log_sample (hp : ∀ i, 0 < p i) (m : ∑ i, p i = 1)
    {r : ℝ} (hr : r ∈ Set.Ioc (0:ℝ) 1) :
    ∑ i, dilute p r i * Real.log (dilute p r i) =
    Real.log r + r * ∑ i, term (weight I) (false,r) (p i) := by
  let z := shift (weight I) r
  have pos (i : I) : 0 < p i + z :=
    add_pos_of_pos_of_nonneg (hp i) (shift_nonneg (weight_pos _) hr)
  have e (i : I) : dilute p r i = r*(p i+z) := by
    have h := hr.1
    unfold dilute z shift
    field_simp
  calc
    _ = ∑ i, (dilute p r i * Real.log r + r * term (weight I) (false,r) (p i)) := by
      apply sum_congr rfl
      intro i _
      rw [e, Real.log_mul hr.1.ne' (pos i).ne']
      change _ = _ + r * ((p i+z)*Real.log (p i+z))
      ring
    _ = _ := by rw [sum_add_distrib,← sum_mul,← mul_sum,dilute_mass m,one_mul]

theorem sample_iff (hp : ∀ i, 0 < p i) (hq : ∀ i, 0 < q i)
    (mp : ∑ i, p i = 1) (mq : ∑ i, q i = 1) {l : Label} (hl : valid l) :
    sample p l = sample q l ↔
    ∑ i, term (weight I) l (p i) = ∑ i, term (weight I) l (q i) := by
  rcases l with ⟨b,r⟩
  change r ∈ Set.Ioc (0:ℝ) 1 at hl
  cases b
  · change bits (dilute p r) = bits (dilute q r) ↔ _
    have h : 0 < Real.log 2 := Real.log_pos (by norm_num)
    unfold bits
    rw [log_sample hp mp hl,log_sample hq mq hl,div_left_inj' h.ne',
      add_right_inj,add_right_inj,mul_right_inj' hl.1.ne']
  · have ap (i : I) := (hp i).le
    have aq (i : I) := (hq i).le
    have ne : r/(2-r) ≠ 0 := div_ne_zero hl.1.ne' (by linarith [hl.2])
    change gain (dilute p r) (1/2) = gain (dilute q r) (1/2) ↔ _
    rw [dilution ap hl,dilution aq hl,mul_right_inj' ne]
    simp only [term,offset,if_true,← one_div]
    constructor
    · exact recover_shift ap aq mp mq (half hl)
    · intro h
      rw [gain_shift ap mp (half hl),gain_shift aq mq (half hl)]
      rw [h]

end Unified.Settings
