import Unified.Approximate
import Unified.Cost
import Mathlib.RingTheory.Real.Irrational

/-! Keep the original history and the irrational points on its open
ray towards white. This dense choice admits no uniform shrink step. -/
noncomputable section
namespace Unified.Rays
open Matrix SymmetryOrderLaw
open Limits Settings
open SymmetryOrder.Kraus (mixed)
open scoped ComplexOrder Matrix.Norms.Operator ContDiff

abbrev Rate := Set.Icc (0:ℝ) 1
def allowed (r : ℝ) : Prop := r = 1 ∨ (r ∈ Set.Ioo (0:ℝ) 1 ∧ Irrational r)

theorem interior {r : ℝ} (h : allowed r) : r ∈ Set.Ioc (0:ℝ) 1 := by
  rcases h with rfl|⟨p,_⟩
  · exact ⟨zero_lt_one,le_rfl⟩
  · exact ⟨p.1,p.2.le⟩

theorem dense : Dense {r : Rate | allowed r.val} := by
  intro x
  apply Metric.mem_closure_iff.mpr
  intro ε h
  have a := x.2.1
  have b := x.2.2
  have lt : max 0 (x.val-ε) < min 1 (x.val+ε) := by
    rw [max_lt_iff,lt_min_iff,lt_min_iff]
    constructor <;> constructor <;> linarith
  obtain ⟨y,hy,l,u⟩ := exists_irrational_btwn lt
  obtain ⟨p,i⟩ := max_lt_iff.mp l
  obtain ⟨q,j⟩ := lt_min_iff.mp u
  refine ⟨⟨y,⟨p.le,q.le⟩⟩,.inr ⟨⟨p,q⟩,hy⟩,?_⟩
  change dist x.val y < ε
  rw [Real.dist_eq,abs_lt]
  constructor <;> linarith

theorem forbidden {s : ℝ} (hs : s ∈ Set.Ioo (0:ℝ) 1) :
    ∃ r, allowed r ∧ ¬allowed (s*r) := by
  by_cases h : Irrational s
  · obtain ⟨q,hq,l⟩ := exists_rat_btwn hs.1
    have nq : q ≠ 0 := fun e => by simp [e] at hq
    have a : (q:ℝ)/s < 1 := (div_lt_one hs.1).mpr l
    refine ⟨q/s,.inr ⟨⟨div_pos hq hs.1,a⟩,h.ratCast_div nq⟩,?_⟩
    rw [mul_div_cancel₀ _ hs.1.ne']
    rintro (eq|⟨_,w⟩)
    · exact (l.trans hs.2).ne eq
    · exact w.ne_rat q rfl
  · exact ⟨1,.inl rfl,by rw [mul_one]; exact fun t => t.elim hs.2.ne (fun x => h x.2)⟩

variable {I : Type} [Fintype I] [DecidableEq I]
variable {γ : ℝ → Mat I}

def family (γ : ℝ → Mat I) : Paths I :=
  {ρ | ∃ r, allowed r ∧ ρ = testPath γ r}

theorem contains (γ : ℝ → Mat I) : γ ∈ family γ := by
  refine ⟨1,.inl rfl,?_⟩
  funext t
  simp [testPath,blend]

theorem blend_inj {X : Mat I} (hne : X ≠ mixed I) : Function.Injective (blend X) := by
  intro r s eq
  have z : (r-s) • (X - mixed I) = (0 : Mat I) := by
    unfold blend at eq
    calc
      _ = (r • X + (1-r) • mixed I) - (s • X + (1-s) • mixed I) := by module
      _ = 0 := sub_eq_zero.mpr eq
  exact sub_eq_zero.mp ((smul_eq_zero.mp z).resolve_right (sub_ne_zero.mpr hne))

theorem no_step (hne : γ 0 ≠ mixed I) {s : ℝ} (hs : s ∈ Set.Ioo (0:ℝ) 1) :
    ¬one_step (family γ) s := by
  obtain ⟨r,hr,h⟩ := forbidden hs
  intro a
  obtain ⟨q,hq,e⟩ := a (testPath γ r) ⟨r,hr,rfl⟩
  have x : blend (blend (γ 0) r) s = blend (γ 0) q := congrFun e 0
  have b : blend (γ 0) (s*r) = blend (γ 0) q := by
    rw [← x]
    simp only [blend,smul_add,smul_smul,add_assoc,← add_smul]
    rw [show s*(1-r)+(1-s)=1-s*r by ring]
  exact h ((blend_inj hne b).symm ▸ hq)

end Unified.Rays
