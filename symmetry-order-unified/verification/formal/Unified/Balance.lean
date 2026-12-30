import Unified.Interpolation

/-! Tests for equality as cancellation of gains and losses of the
positive-part sums on the common spectrum grid. -/
noncomputable section
namespace Unified.Cuts
open Finset
open SymmetryOrder.Prediction.MatrixStates (term)

def logAtom (x : ℝ) := x * Real.log x
def gainAtom (a : ℝ) := atom a (1/2)

theorem log_bend (g : Grid) {i : ℕ} (hi : i ∈ range g.n) :
    0 < bend g logAtom i := by
  have h := mem_range.mp hi
  exact sub_pos.mpr (Real.strictConvexOn_mul_log.slope_strict_mono_adjacent
    (g.nn i (by omega)) (g.nn (i+1+1) (by omega))
    (g.inc _ _ (by omega) (by omega)) (g.inc _ _ (by omega) (by omega)))

theorem gain_secant {a : ℝ} (ha : 0 < a) (g : Grid) {i : ℕ} (hi : i ≤ g.n) :
    secant g (gainAtom a) i = 1/2 - 2*a^2/((g.x i + a)*(g.x (i+1) + a)) := by
  have u := add_pos_of_nonneg_of_pos (g.nn i (by omega)) ha
  have v := add_pos_of_nonneg_of_pos (g.nn (i+1) (by omega)) ha
  have h := sub_pos.mpr (g.inc i (i+1) (by omega) (by omega))
  unfold secant gainAtom
  rw [half_atom,half_atom]
  unfold term
  field_simp
  ring

theorem gain_bend {a : ℝ} (ha : 0 < a) (g : Grid) {i : ℕ} (hi : i ∈ range g.n) :
    0 < bend g (gainAtom a) i := by
  have h := mem_range.mp hi
  rw [bend,gain_secant ha g (by omega),gain_secant ha g (by omega)]
  apply sub_pos.mpr
  apply sub_lt_sub_left
  have u := add_pos_of_nonneg_of_pos (g.nn i (by omega)) ha
  have v := add_pos_of_nonneg_of_pos (g.nn (i+1) (by omega)) ha
  apply div_lt_div_of_pos_left (by positivity) (mul_pos u v)
  rw [mul_comm (g.x i + a)]
  exact mul_lt_mul_of_pos_left (add_lt_add_right (g.inc i (i+1+1) (by omega) (by omega)) a) v

variable {ι : Type} [Fintype ι] {p q : ι → ℝ}

/-- The positive and negative parts of the discrepancies balance. -/
def balanced (g : Grid) (f : ℝ → ℝ) (p q : ι → ℝ) : Prop :=
  (∑ i ∈ range g.n, bend g f i * max (gap g p q i) 0) =
  ∑ i ∈ range g.n, bend g f i * max (-gap g p q i) 0

theorem cancel_iff (g : Grid) (f : ℝ → ℝ) (p q : ι → ℝ) :
    balanced g f p q ↔ test g f p q = 0 := by
  unfold balanced test
  rw [← sub_eq_zero,← sum_sub_distrib]
  have a (x : ℝ) : max x 0 - max (-x) 0 = x := by
    rcases le_total 0 x with h|h
    · rw [max_eq_left h,max_eq_right (neg_nonpos.mpr h),sub_zero]
    · rw [max_eq_right h,max_eq_left (neg_nonneg.mpr h),zero_sub,neg_neg]
  simp_rw [← mul_sub, a]

theorem unsigned (g : Grid) (f : ℝ → ℝ)
    (strict : ∀ i ∈ range g.n, 0 < bend g f i) (one : ∀ i ∈ range g.n, 0 ≤ gap g p q i)
    (zero : test g f p q = 0) : ∀ i ∈ range g.n, gap g p q i = 0 := by
  intro i hi
  have nn (j : ℕ) (hj : j ∈ range g.n) := mul_nonneg (strict j hj).le (one j hj)
  exact (mul_eq_zero.mp ((sum_eq_zero_iff_of_nonneg nn).mp zero i hi)).resolve_left
    (strict i hi).ne'

variable [DecidableEq ι] [Nonempty ι] {X Y : Snapshot ι}

def common (g : Grid) (X Y : Snapshot ι) : Prop :=
  fits g (levelsOf X) ∧ fits g (levelsOf Y)

omit [Nonempty ι] in
theorem common_grid (X Y : Snapshot ι) : ∃ g : Grid, common g X Y :=
  exists_grid (levels_prob X).1 (levels_prob Y).1

theorem deltas {g : Grid} (m : common g X Y) :
    predValue X - predValue Y = test g (gainAtom (weight ι)) (levelsOf X) (levelsOf Y) ∧
    (entValue X - entValue Y) * Real.log 2 = test g logAtom (levelsOf X) (levelsOf Y) := by
  rw [(values X).1,(values Y).1,(values X).2,(values Y).2]
  have mass := (levels_prob X).2.trans (levels_prob Y).2.symm
  refine ⟨difference g _ m.1 m.2 mass,?_⟩
  rw [← difference g _ m.1 m.2 mass]
  unfold bits logAtom
  rw [← sub_div,div_mul_cancel₀ _ (Real.log_pos (by norm_num : (1:ℝ) < 2)).ne']
  ring

theorem balances {g : Grid} (m : common g X Y) :
    (balanced g (gainAtom (weight ι)) (levelsOf X) (levelsOf Y) ↔ predValue X = predValue Y) ∧
    (balanced g logAtom (levelsOf X) (levelsOf Y) ↔ entValue X = entValue Y) := by
  rw [cancel_iff,cancel_iff,← (deltas m).1,← (deltas m).2,
    mul_eq_zero,or_iff_left (Real.log_pos (by norm_num : (1:ℝ) < 2)).ne', sub_eq_zero,sub_eq_zero]
  exact ⟨Iff.rfl,Iff.rfl⟩

omit [Nonempty ι] in
theorem all_cuts {g : Grid} (m : common g X Y) :
    (∀ i ∈ range g.n, gap g (levelsOf X) (levelsOf Y) i = 0) ↔ sameSpectrum X Y := by
  constructor
  · intro h a
    have eq := difference g (fun x => if x = a then (1:ℝ) else 0) m.1 m.2
      ((levels_prob X).2.trans (levels_prob Y).2.symm)
    have e : test g (fun x => if x = a then (1:ℝ) else 0) (levelsOf X) (levelsOf Y) = 0 :=
      sum_eq_zero fun i hi => by rw [h i hi, mul_zero]
    rw [e,sub_eq_zero,← sum_filter,← sum_filter,sum_const,sum_const,nsmul_eq_mul,nsmul_eq_mul,
      mul_one,mul_one,Nat.cast_inj] at eq
    exact eq
  · intro h i _
    exact sub_eq_zero.mpr (SymmetryOrderLaw.all_statistics
      (SymmetryOrderLaw.powers_of_multiplicity _ _ h) (hinge (g.x (i+1))))

def dominates (X Y : Snapshot ι) : Prop :=
  ∀ x : ℝ, (∑ j, hinge x (levelsOf Y j)) ≤ ∑ j, hinge x (levelsOf X j)

theorem ordered_test (h : dominates X Y) :
    (predValue X = predValue Y ↔ sameSpectrum X Y) ∧
    (entValue X = entValue Y ↔ sameSpectrum X Y) := by
  obtain ⟨g,m⟩ := common_grid X Y
  have one (i : ℕ) (_ : i ∈ range g.n) : 0 ≤ gap g (levelsOf X) (levelsOf Y) i :=
    sub_nonneg.mpr (h _)
  constructor
  · exact ⟨fun e => (all_cuts m).mp (unsigned g _ (fun _ => gain_bend (weight_pos ι) g)
      one ((deltas m).1.symm.trans (sub_eq_zero.mpr e))),fun h => (same_values h).1⟩
  · refine ⟨fun e => (all_cuts m).mp (unsigned g _ (fun _ => log_bend g) one ?_),
      fun h => (same_values h).2⟩
    rw [← (deltas m).2, e,sub_self,zero_mul]

end Unified.Cuts
