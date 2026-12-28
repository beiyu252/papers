import SymmetryOrder.Intrinsic.LogShell
import Mathlib.Analysis.SpecialFunctions.Pow.Deriv

noncomputable section

open Real Set Filter Topology

namespace SymmetryOrder.Intrinsic.Spherical.Dust

/-!
# A compactly supported dust profile with a regular centre

The two radial derivatives of the shape match at label 1. The
exterior is noncompact. The gradient vanishes there, but the
areal radius and the local sectional curvature continue to vary.
-/

def poly (x : ℝ) := x-(2/3)*x^3+(1/5)*x^5
def shape (x : ℝ) := if x ≤ 1 then poly x else 8/15
def slope (x : ℝ) := if x ≤ 1 then (1-x^2)^2 else 0
def bend (x : ℝ) := if x ≤ 1 then -4*x*(1-x^2) else 0

theorem join {f g : ℝ → ℝ} {a b : ℝ}
    (h : ∀ x : ℝ, HasDerivAt f (g x) x) (p : f 1 = a) (d : g 1 = 0) :
    HasDerivAt (fun x => if x ≤ 1 then f x else a) (if b ≤ 1 then g b else 0) b := by
  rcases lt_trichotomy b 1 with u|rfl|u
  · rw [if_pos u.le]
    apply (h b).congr_of_eventuallyEq
    filter_upwards [gt_mem_nhds u] with s hs
    exact if_pos hs.le
  · rw [if_pos le_rfl,d]
    rw [← hasDerivWithinAt_univ,← Iic_union_Ici (a := (1:ℝ))]
    apply HasDerivWithinAt.union
    · have t := h 1
      rw [d] at t
      apply t.hasDerivWithinAt.congr
      · exact fun x hx => if_pos hx
      exact if_pos le_rfl
    · apply (hasDerivAt_const (1:ℝ) a).hasDerivWithinAt.congr
      · intro x hx
        by_cases e : x ≤ 1
        · rw [le_antisymm e hx,if_pos le_rfl,p]
        exact if_neg e
      rw [if_pos le_rfl,p]
  rw [if_neg u.not_ge]
  apply (hasDerivAt_const b a).congr_of_eventuallyEq
  filter_upwards [lt_mem_nhds u] with s hs
  exact if_neg hs.not_ge

theorem profile (x : ℝ) : HasDerivAt shape (slope x) x := by
  refine join (f := poly) (g := fun y => (1-y^2)^2) ?_ (by norm_num [poly]) (by norm_num)
  intro y
  have q := hasDerivAt_id' y
  convert (q.sub ((q.pow 3).const_mul (2/3))).add ((q.pow 5).const_mul (1/5)) using 1
  ring

theorem matching (x : ℝ) : HasDerivAt slope (bend x) x := by
  refine join (f := fun y => (1-y^2)^2) (g := fun y => -4*y*(1-y^2))
    ?_ (by norm_num) (by norm_num)
  intro y
  convert (((hasDerivAt_id' y).pow 2).const_sub 1).pow 2 using 1
  simp only [Pi.pow_apply,Nat.cast_ofNat]
  ring

theorem slope_nonneg (x : ℝ) : 0 ≤ slope x := by
  unfold slope
  split <;> positivity

theorem shape_pos {x : ℝ} (h : 0 < x) : 0 < shape x := by
  rw [shape]
  split
  · have b : 0 < x*(8/15+(1-x^2)*(7-3*x^2)/15) := by
      have e : 0 ≤ 1-x^2 := by nlinarith
      have c : 0 ≤ 7-3*x^2 := by linarith
      positivity
    unfold poly
    linarith
  norm_num

def root (t x : ℝ) := (t+x^2)^((1:ℝ)/3)
def U (t x : ℝ) := 2/(3*(t+x^2))
def R (t x : ℝ) := shape x * root t x ^ 2
def A (t x : ℝ) := slope x * root t x ^ 2 + 2*x*R t x*U t x
def H (t x : ℝ) := U t x - 3*x*R t x*(U t x)^2/A t x
def B (t x : ℝ) := (R t x)⁻¹

variable {t x : ℝ} (h : 0 < t)

include h

theorem positive (x : ℝ) : 0 < root t x ∧ 0 < U t x := by
  unfold root U
  constructor <;> positivity

theorem cube (x : ℝ) : (root t x)^3 = t+x^2 := by
  rw [root,← rpow_mul_natCast (by positivity : 0 ≤ t+x^2)]
  norm_num

theorem geometry (k : 0 < x) : 0 < R t x ∧ 0 < A t x := by
  obtain ⟨p,q⟩ := positive h x
  have e := shape_pos k
  have l := slope_nonneg x
  have r : 0 < R t x := mul_pos e (sq_pos_of_pos p)
  exact ⟨r,by unfold A; positivity⟩

end SymmetryOrder.Intrinsic.Spherical.Dust
