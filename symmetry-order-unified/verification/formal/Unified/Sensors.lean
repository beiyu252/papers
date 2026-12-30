import Unified.Poles
import Mathlib.Analysis.SpecialFunctions.Log.Deriv

/-! A joint list of trace, a distinguished logarithmic response and k shifted readings.
The smallest log shift b may be zero. Poles and logs may coincide. -/
noncomputable section
namespace Unified.Settings
open Finset Matrix Filter Topology
open scoped ContDiff

abbrev Axes (J : Type) := Option (Option J)
def index {J : Type} (j : J) : Axes J := some (some j)
def order (b : Bool) : ℕ := if b then 3 else 1
def coeff (b : Bool) : ℝ := if b then 2 else 1

structure Plan (J : Type) where
  b : ℝ
  nonneg : 0 ≤ b
  a : J → ℝ
  inv : J → Bool
  pos : ∀ j, 0 < a j
  first : ∀ j, inv j = false → b < a j
  unique : ∀ i j, a i = a j → inv i = inv j → i = j

variable {J : Type} (S : Plan J)

def response (j : J) (x : ℝ) :=
  if S.inv j then (x + S.a j)⁻¹ else (x + S.a j) * Real.log (x + S.a j)

def tangent (j : J) (x : ℝ) :=
  if S.inv j then -1 / (x + S.a j)^2 else Real.log (x + S.a j) + 1

def scalar (x : ℝ) : Axes J → ℝ
  | none => (x+S.b) * Real.log (x+S.b)
  | some none => x
  | some (some j) => response S j x

def vector (x : ℝ) : Axes J → ℝ
  | none => Real.log (x+S.b) + 1
  | some none => 1
  | some (some j) => tangent S j x

theorem tangent_analytic (j : J) {x : ℝ} (hx : 0 ≤ x) :
    AnalyticAt ℝ (tangent S j) x := by
  have h := add_pos_of_nonneg_of_pos hx (S.pos j)
  apply ContDiffAt.analyticAt
  unfold tangent
  split <;> fun_prop (disch := positivity)

theorem responses_analytic {x : ℝ} (hx : 0 < x) (k : Axes J) :
    ContDiffAt ℝ ω (fun y => scalar S y k) x := by
  rcases k with _|(_|j)
  · have h := add_pos_of_pos_of_nonneg hx S.nonneg
    simp only [scalar]
    fun_prop (disch := positivity)
  · simp only [scalar]
    exact contDiffAt_id
  · have h := add_pos hx (S.pos j)
    simp only [scalar,response]
    split <;> fun_prop (disch := positivity)

theorem vector_analytic (x : ℝ) (hx : 0 < x) (k : Axes J) :
    AnalyticAt ℝ (fun y => vector S y k) x := by
  rcases k with _|(_|j)
  · have h := add_pos_of_pos_of_nonneg hx S.nonneg
    apply ContDiffAt.analyticAt
    simp only [vector]
    fun_prop (disch := positivity)
  · exact analyticAt_const
  · exact tangent_analytic S j hx.le

theorem derivative {x : ℝ} (hx : 0 < x) (k : Axes J) :
    HasDerivAt (fun y => scalar S y k) (vector S x k) x := by
  rcases k with _|(_|j)
  · have h := add_pos_of_pos_of_nonneg hx S.nonneg
    simpa only [Function.comp_def,mul_one] using (Real.hasDerivAt_mul_log h.ne').comp x
      ((hasDerivAt_id' x).add_const S.b)
  · exact hasDerivAt_id' _
  · have h := (add_pos hx (S.pos j)).ne'
    have d := (hasDerivAt_id' x).add_const (S.a j)
    simp only [scalar,vector,tangent,response]
    split
    · exact d.inv h
    · simpa only [Function.comp_def,mul_one] using (Real.hasDerivAt_mul_log h).comp x d

theorem curvature (j : J) {x : ℝ} (hx : 0 < x) :
    HasDerivAt (tangent S j)
      (coeff (S.inv j) / (x+S.a j)^(order (S.inv j))) x := by
  have h := (add_pos hx (S.pos j)).ne'
  have d := (hasDerivAt_id' x).add_const (S.a j)
  unfold tangent coeff order
  split
  · convert (((d.pow 2).inv (pow_ne_zero _ h)).neg) using 1
    · ext y
      simp [div_eq_mul_inv]
    · norm_num
      field_simp
  · simpa only [Function.comp_def,one_div,mul_one,pow_one] using
      (((Real.hasDerivAt_log h).comp x d).add_const (1:ℝ))

variable [Fintype J] [DecidableEq J]

omit [DecidableEq J] in
theorem separating : spans none (vector S) := by
  intro δ positive c ce eq
  have z (x : ℝ) (h : x ∈ Set.Ioo (0:ℝ) δ) :
      c (some none) + ∑ j, c (index j) * tangent S j x = 0 := by
    simpa only [Fintype.sum_option,ce,zero_mul,zero_add,vector,mul_one,index] using eq x h
  have zero (x : ℝ) (hx : x ∈ Set.Ioo (0:ℝ) δ) :
      ∑ j, c (index j) * coeff (S.inv j) / (x+S.a j)^(order (S.inv j)) = 0 := by
    have d := HasDerivAt.fun_sum (u:=univ) (A:=fun j y => c (index j) * tangent S j y)
      (fun j _ => (curvature S j hx.1).const_mul (c (index j)))
    have h := (d.const_add (c (some none))).congr_of_eventuallyEq
      (f₁:=fun _ => 0) (Filter.eventually_of_mem (isOpen_Ioo.mem_nhds hx)
        (fun y hy => (z y hy).symm))
    simpa only [mul_div_assoc] using h.unique (hasDerivAt_const x 0)
  have ord (j : J) : 0 < order (S.inv j) := by unfold order; split <;> decide
  have one (i j : J) (a : S.a i = S.a j) (b : order (S.inv i) = order (S.inv j)) : i = j := by
    apply S.unique _ _ a
    revert b
    cases S.inv i <;> cases S.inv j <;> decide
  have nz := inverse_powers S.pos ord one positive
    (c:=fun j => c (index j) * coeff (S.inv j)) zero
  have rest (j : J) : c (index j) = 0 :=
    (mul_eq_zero.mp (nz j)).resolve_right (by unfold coeff; split <;> norm_num)
  rintro (_|(_|j))
  · exact ce
  · simpa only [rest,zero_mul,sum_const_zero,add_zero] using z _ ⟨half_pos positive,half_lt_self positive⟩
  · exact rest j

def clearing (x : ℝ) := ∏ j, (x+S.a j)^2

def remainder (x : ℝ) : Axes J → ℝ
  | none => clearing S x
  | some none => clearing S x
  | some (some j) =>
      if S.inv j then -(∏ i ∈ univ.erase j, (x+S.a i)^2)
      else clearing S x * (Real.log (x+S.a j) + 1)

omit [DecidableEq J] in
theorem clearing_analytic (x : ℝ) : AnalyticAt ℝ (clearing S) x :=
  Finset.analyticAt_fun_prod _ fun _ _ => (analyticAt_id.fun_add analyticAt_const).fun_pow _

omit [DecidableEq J] in
theorem clearing_positive (x : ℝ) (hx : 0 < x) : clearing S x ≠ 0 :=
  (prod_pos fun j _ => pow_pos (add_pos hx (S.pos j)) 2).ne'

theorem boundary_analytic (x : ℝ) (hx : -S.b ≤ x) (k : Axes J) :
    AnalyticAt ℝ (fun y => remainder S y k) x := by
  rcases k with _|(_|j)
  · exact clearing_analytic S x
  · exact clearing_analytic S x
  by_cases h : S.inv j = true
  · simp only [remainder,h,if_true]
    exact (Finset.analyticAt_fun_prod _ fun _ _ =>
      (analyticAt_id.fun_add analyticAt_const).fun_pow _).neg
  · have hf : S.inv j = false := Bool.eq_false_iff.mpr h
    have u : 0 < x + S.a j := by linarith [S.first j hf]
    simp only [remainder,h]
    apply (clearing_analytic S x).mul
    apply ContDiffAt.analyticAt
    fun_prop (disch := positivity)

theorem singular_split (x : ℝ) (hx : 0 < x) :
    clearing S x • vector S x =
      (clearing S x * Real.log (x+S.b)) • unit none + remainder S x := by
  funext i
  rcases i with _|(_|j)
  · simp [vector,remainder,unit,mul_add]
  · simp [vector,remainder,unit]
  by_cases h : S.inv j = true
  · have nz := add_pos hx (S.pos j)
    simp [vector,remainder,unit,tangent,h,clearing]
    rw [← prod_erase_mul _ _ (mem_univ j)]
    field_simp
  · simp [vector,remainder,unit,tangent,h]

theorem nonsingular_nodes :
    ∃ p : Axes J → ℝ, (∀ i, 0 < p i) ∧ (∑ i, p i) = 1 ∧
      (evaluate (vector S) p).det ≠ 0 :=
  probability_nodes (j:=some none) (by simp) S.nonneg (separating S)
    (vector_analytic S) (clearing_analytic S) (clearing_positive S)
    (boundary_analytic S) (singular_split S)

end Unified.Settings
