import Unified.BranchModel
import Unified.DirectionBasis
import Unified.GermLogarithm

/-!
A product of powers is an admissible replacement for the original
one-dimensional parameter if its time derivative does not vanish.
-/
noncomputable section
namespace Unified.ProductParameter

open Finset IntermediateField Germs Filter Topology

variable {I F : Type} [Fintype I] [Field F] [Algebra ℂ F]

theorem exchange {z H x : F} (ht : Transcendental ℂ H) (ha : IsAlgebraic ℂ⟮z⟯ H)
    (hx : IsAlgebraic ℂ⟮z⟯ x) : IsAlgebraic ℂ⟮H⟯ x := by
  have e := DirectionBasis.exchange ht ha
  letI := adjoin.finiteDimensional e.isIntegral
  have top : IsAlgebraic ℂ⟮H⟯⟮z⟯ x := by
    change IsAlgebraic (ℂ⟮H⟯⟮z⟯.restrictScalars ℂ) x
    rw [adjoin_simple_comm]
    exact hx.tower_top ℂ⟮z⟯⟮H⟯
  exact (isIntegral_trans (R := ℂ⟮H⟯) x top.isIntegral).isAlgebraic

theorem product_algebraic {z : F} {x : I → F} (hx : ∀ i, IsAlgebraic ℂ⟮z⟯ (x i))
    (k : I → ℤ) : IsAlgebraic ℂ⟮z⟯ (∏ i, x i ^ k i) := by
  apply mem_algebraicClosure_iff.mp
  exact prod_mem fun i _ => zpow_mem (mem_algebraicClosure_iff.mpr (hx i)) _

variable {a : ℝ} {f : I → ℝ → ℝ} {k : I → ℤ}

def coord (f : I → ℝ → ℝ) (k : I → ℤ) (t : ℝ) := ∏ i, f i t ^ k i

theorem coord_analytic (hf : ∀ i, AnalyticAt ℝ (f i) a) (hp : ∀ i, 0 < f i a)
    (k : I → ℤ) : AnalyticAt ℝ (coord f k) a :=
  univ.analyticAt_fun_prod (f := fun i => f i ^ k i)
    fun i _ => (hf i).zpow (hp i).ne'

theorem coord_pos (hp : ∀ i, 0 < f i a) (k : I → ℤ) : 0 < coord f k a :=
  prod_pos (fun i _ => zpow_pos (hp i) (k i))

theorem zpow_rep {x : G a} {g : ℝ → ℂ} (h : Rep x g) (n : ℤ) :
    Rep (x^n) (fun t => (g t)^n) := by
  cases n with
  | ofNat n => simp only [Int.ofNat_eq_natCast,zpow_natCast]; exact pow_rep h n
  | negSucc n => simp only [zpow_negSucc]; exact inv_rep (pow_rep h _)

theorem coord_rep (hf : ∀ i, AnalyticAt ℝ (f i) a) (k : I → ℤ) :
    Rep (∏ i, realGerm (hf i) ^ k i) (fun t => (coord f k t : ℂ)) := by
  simp only [coord,Complex.ofReal_prod,Complex.ofReal_zpow]
  exact prod_rep univ _ _ fun i => zpow_rep (Germs.value (hf i)) (k i)

theorem positive_ne {g : ℝ → ℝ} (h : AnalyticAt ℝ g a) (hp : 0 < g a) : realGerm h ≠ 0 := by
  intro e
  have h0 := local_identity (complex_analytic h) (analyticAt_const (v := (0 : ℂ))) e
  exact Complex.ofReal_ne_zero.mpr hp.ne' h0.eq_of_nhds

end Unified.ProductParameter
