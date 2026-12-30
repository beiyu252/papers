import Unified.Twirl

/-! A genuine Trial in the first paper's original sense, now at arbitrary
prior and for two possibly noncommuting density matrices. -/
noncomputable section
namespace Unified
open Matrix SymmetryOrderLaw
open SymmetryOrder.Prediction (Trial)
open scoped ComplexOrder

def labelPos (t : ℝ) := Real.sqrt (t*(1-t)) / t
def labelNeg (t : ℝ) := -Real.sqrt (t*(1-t)) / (1-t)

theorem standardized {t : ℝ} (ht : t ∈ Set.Ioo (0:ℝ) 1) :
    t * labelPos t = Real.sqrt (t*(1-t)) ∧
    (1-t) * labelNeg t = -Real.sqrt (t*(1-t)) ∧
    t * labelPos t + (1-t) * labelNeg t = 0 ∧
    t * (labelPos t)^2 + (1-t) * (labelNeg t)^2 = 1 := by
  have ha : 0 < t := ht.1
  have hb : 0 < 1-t := sub_pos.mpr ht.2
  unfold labelPos labelNeg
  rw [mul_div_cancel₀ _ ha.ne', mul_div_cancel₀ _ hb.ne', div_pow, div_pow, neg_sq,
    Real.sq_sqrt (mul_pos ha hb).le]
  refine ⟨rfl, rfl, by ring, ?_⟩
  field_simp
  ring

variable {ι : Type} [Fintype ι] [DecidableEq ι] {A B : Mat ι} {t : ℝ}

def squareLoss (A Y : Mat ι) (z : ℝ) :=
  reading A ((z • (1 : Mat ι) - Y) * (z • (1 : Mat ι) - Y))

theorem loss_expand (ha : State A) (Y : Mat ι) (z : ℝ) :
    squareLoss A Y z = z^2 - 2*z*reading A Y + reading A (Y*Y) := by
  simp only [squareLoss,reading,sub_mul,mul_sub,smul_mul_assoc,mul_smul_comm,
    Matrix.one_mul,Matrix.mul_one,trace_sub,trace_smul,Complex.sub_re,Complex.smul_re,
    smul_eq_mul,ha.2]
  ring

theorem loss_nonnegative (ha : State A) (Y : selfAdjoint (Mat ι)) (z : ℝ) :
    0 ≤ squareLoss A Y.val z := by
  let Z := z • (1 : Mat ι) - Y.val
  have hy : Y.valᴴ = Y.val := Y.property
  have hz : Zᴴ = Z := by simp [Z,hy]
  have h := (Complex.nonneg_iff.mp (ha.1.mul_mul_conjTranspose_same Z).trace_nonneg).1
  rw [hz, trace_mul_cycle, trace_mul_cycle, Matrix.mul_assoc] at h
  exact h

def pairValue (A B : Mat ι) (t : ℝ) (Y : Mat ι) :=
  2 * Real.sqrt (t*(1-t)) * (reading A Y - reading B Y) -
    (t * reading A (Y*Y) + (1-t) * reading B (Y*Y))

theorem pair_risk (ha : State A) (hb : State B) (ht : t ∈ Set.Ioo (0:ℝ) 1)
    (Y : Mat ι) :
    1 - pairValue A B t Y = t * squareLoss A Y (labelPos t) +
      (1-t) * squareLoss B Y (labelNeg t) := by
  obtain ⟨hp,hn,_,hs⟩ := standardized ht
  rw [loss_expand ha, loss_expand hb, pairValue]
  linear_combination 2 * reading A Y * hp + 2 * reading B Y * hn - hs

def binaryTrial (ha : State A) (hb : State B) (ht : t ∈ Set.Ioo (0:ℝ) 1) :
    Trial (selfAdjoint (Mat ι)) where
  signal := {
    toFun Y := Real.sqrt (t*(1-t)) * (reading A Y.val - reading B Y.val)
    map_zero' := by simp [reading]
    map_add' X Y := by
      simp only [AddSubgroup.coe_add,reading,mul_add,trace_add,Complex.add_re]
      ring }
  cost Y := t * reading A (Y.val*Y.val) + (1-t) * reading B (Y.val*Y.val)
  cross X Y := (t * reading A (X.val*Y.val+Y.val*X.val) +
    (1-t) * reading B (X.val*Y.val+Y.val*X.val))/2
  zero := by simp [reading]
  sum X Y := by
    simp only [AddSubgroup.coe_add,reading,add_mul,mul_add,trace_add,Complex.add_re]
    ring
  risk Y := by
    change 2 * (Real.sqrt (t*(1-t)) * (reading A Y.val - reading B Y.val)) - _ ≤ 1
    rw [← mul_assoc, ← sub_nonneg]
    change 0 ≤ 1 - pairValue A B t Y.val
    rw [pair_risk ha hb ht]
    exact add_nonneg (mul_nonneg ht.1.le (loss_nonnegative ha Y _))
      (mul_nonneg (sub_nonneg.mpr ht.2.le) (loss_nonnegative hb Y _))

theorem binary_gain (ha : State A) (hb : State B) (ht : t ∈ Set.Ioo (0:ℝ) 1)
    (Y : selfAdjoint (Mat ι)) :
    (binaryTrial ha hb ht).gain Y = pairValue A B t Y.val := by
  unfold Trial.gain
  change 2 * (Real.sqrt (t*(1-t)) * (reading A Y.val - reading B Y.val)) - _ = _
  rw [← mul_assoc]
  rfl

theorem pair_rotate {V : Mat ι} (hv : Vᴴ * V = 1) (X Z Y : Mat ι) (t : ℝ) :
    pairValue (rot V X) (rot V Z) t (rot V Y) = pairValue X Z t Y := by
  have tr (C : Mat ι) : (rot V C).trace = C.trace := SymmetryOrder.Kraus.trace_rotate V hv C
  simp only [pairValue,reading,rot_prod hv,tr]

theorem pair_conservation {V : Mat ι} (hv : Vᴴ * V = 1) (hw : V * Vᴴ = 1)
    (ha : State A) (hb : State B) (hx : State (rot V A)) (hz : State (rot V B))
    (ht : t ∈ Set.Ioo (0:ℝ) 1) (P Q : AddSubgroup (selfAdjoint (Mat ι))) :
    let T := binaryTrial ha hb ht
    let R := binaryTrial hx hz ht
    T.sym P + T.ord P = R.sym Q + R.ord Q := by
  dsimp only
  rw [Trial.decompose, Trial.decompose]
  apply le_antisymm
  · apply Trial.sym_le
    intro Y _
    let Z : selfAdjoint (Mat ι) := ⟨rot V Y.val, rot_hermitian V Y.property⟩
    have e := (binaryTrial hx hz ht).universal Z
    rw [binary_gain, show Z.val = rot V Y.val from rfl, pair_rotate hv] at e
    rwa [binary_gain]
  · apply Trial.sym_le
    intro Y _
    let Z : selfAdjoint (Mat ι) := ⟨rot Vᴴ Y.val, rot_hermitian Vᴴ Y.property⟩
    have e := (binaryTrial ha hb ht).universal Z
    have hh : (Vᴴ)ᴴ * Vᴴ = 1 := by rw [conjTranspose_conjTranspose, hw]
    have hY : rot V Z.val = Y.val := by
      simpa only [Z,conjTranspose_conjTranspose] using rot_back hh Y.val
    rw [binary_gain, ← pair_rotate hv, hY] at e
    rwa [binary_gain]

end Unified
