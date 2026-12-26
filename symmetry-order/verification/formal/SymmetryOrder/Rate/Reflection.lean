import SymmetryOrder.Rate.Balanced
import Mathlib.Tactic.Module

noncomputable section

namespace SymmetryOrder.Rate

/-!
# A reflection on actual score pairs

The control switch is classical. The reflection acts on scores and
preserves their pooled quadratic cost. It need not be an automorphism
of the whole noncommutative algebra.
-/

variable {A : Type*} [AddCommGroup A] [Module ℝ A] {u w : ℝ}

def mix (u w : ℝ) (z : A × A) := (u • z.1 - w • z.2,w • z.1 + u • z.2)
def unmix (u w : ℝ) (z : A × A) :=
  ((u^2+w^2)⁻¹ • (u • z.1 + w • z.2),(u^2+w^2)⁻¹ • (u • z.2 - w • z.1))

theorem right (h : 0 < u^2+w^2) (z : A × A) : mix u w (unmix u w z) = z := by
  ext <;> simp only [mix,unmix] <;> match_scalars <;> field_simp <;> ring

theorem left (h : 0 < u^2+w^2) (z : A × A) : unmix u w (mix u w z) = z := by
  ext <;> simp only [mix,unmix] <;> match_scalars <;> field_simp <;> ring

def flip (u w : ℝ) (z : A × A) :=
  mix u w ((unmix u w z).1,-(unmix u w z).2)

theorem flip_mix (h : 0 < u^2+w^2) (a b : A) :
    flip u w (mix u w (a,b)) = mix u w (a,-b) := by
  rw [flip,left h]

theorem twice (h : 0 < u^2+w^2) : Function.Involutive (flip (A := A) u w) := by
  intro z
  obtain ⟨⟨a,b⟩,rfl⟩ : ∃ y, mix u w y = z := ⟨_,right h _⟩
  rw [flip_mix h,flip_mix h,neg_neg]

theorem fixed (h : 0 < u^2+w^2) (z : A × A) :
    flip u w z = z ↔ z ∈ Experiment.line A u w := by
  constructor
  · obtain ⟨⟨a,b⟩,rfl⟩ : ∃ y, mix u w y = z := ⟨_,right h _⟩
    intro e
    rw [flip_mix h] at e
    have he := congrArg (unmix u w) e
    rw [left h,left h] at he
    have hb : -b = b := congrArg Prod.snd he
    have h₂ : (2:ℝ) • b = 0 := by rw [two_smul]; exact neg_eq_iff_add_eq_zero.mp hb
    have hz : b = 0 := (smul_eq_zero.mp h₂).resolve_left (by norm_num)
    exact ⟨a,by simp [mix,hz]⟩
  · rintro ⟨a,rfl⟩
    rw [show (u • a,w • a) = mix u w (a,0) by simp [mix],flip_mix h,neg_zero]

def Polar (P : Experiment A) : Prop := ∀ (x y : A) (a b : ℝ),
  P.trial.cross (a • x) (b • y) = a*b*P.trial.cross x y

theorem cost_mix (P : Experiment A) (e : Polar P) (a b : A) :
    P.pair.cost (mix u w (a,b)) = (u^2+w^2)*(P.trial.cost a+P.trial.cost b)/2 := by
  change (P.trial.cost (u • a - w • b) + P.trial.cost (w • a + u • b))/2 = _
  rw [sub_eq_add_neg,← neg_smul,P.trial.sum,P.trial.sum,e,e,
    P.quadratic,P.quadratic,P.quadratic,P.quadratic]
  ring

theorem pooled_invariant (P : Experiment A) (e : Polar P) (h : 0 < u^2+w^2) (z : A × A) :
    P.pair.cost (flip u w z) = P.pair.cost z := by
  obtain ⟨⟨a,b⟩,rfl⟩ : ∃ y, mix u w y = z := ⟨_,right h _⟩
  rw [flip_mix h,cost_mix P e,cost_mix P e,← neg_one_smul ℝ b,P.quadratic]
  norm_num

end SymmetryOrder.Rate
