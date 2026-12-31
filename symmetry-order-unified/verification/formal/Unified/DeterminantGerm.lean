import Unified.OrbitModes
import Mathlib.LinearAlgebra.Matrix.Spectrum

/-!
The determinant on representatives is the representative of the determinant.
A root identity on an accumulating set therefore gives an algebraic element
of the germ field, with a monic polynomial over the field of entry germs.
-/
noncomputable section
namespace Unified.DeterminantGerm

open Filter Topology Finset Matrix Polynomial Germs SymmetryOrderLaw
open scoped Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I] {a : ℝ}

theorem det_analytic {A : ℝ → Mat I}
    (h : ∀ i j, AnalyticAt ℝ (fun t => A t i j) a) :
    AnalyticAt ℝ (fun t => (A t).det) a := by
  simp only [Matrix.det_apply']
  exact univ.analyticAt_fun_sum (fun σ _ => analyticAt_const.fun_mul
    (univ.analyticAt_fun_prod (fun i _ => h (σ i) i)))

theorem det_rep {M : Matrix I I (G a)} {A : ℝ → Mat I}
    (h : ∀ i j, Rep (M i j) (fun t => A t i j)) :
    Rep M.det (fun t => (A t).det) := by
  have ic (z : ℤ) : Rep (z : G a) (fun _ => (z : ℂ)) := by
    simpa only [map_intCast] using const_rep a (z : ℂ)
  simp only [Matrix.det_apply']
  exact sum_rep univ _ _ (fun σ => mul_rep (ic _) (prod_rep univ _ _
    (fun i => h (σ i) i)))

theorem root_det {A : Mat I} (h : A.IsHermitian) (i : I) :
    (Matrix.scalar I (h.eigenvalues i : ℂ) - A).det = 0 := by
  rw [← eval_charpoly,h.charpoly_eq,eval_prod]
  apply prod_eq_zero (mem_univ i)
  rw [eval_sub,eval_X,eval_C]
  exact sub_self _

theorem continues {A : ℝ → Mat I} {M : Matrix I I (G a)}
    {f : ℝ → ℂ} {u : G a} (ha : ∀ i j, AnalyticAt ℝ (fun t => A t i j) a)
    (hf : AnalyticAt ℝ f a) (hm : ∀ i j, Rep (M i j) (fun t => A t i j)) (hu : Rep u f)
    (he : ∃ᶠ t in 𝓝[≠] a, (Matrix.scalar I (f t) - A t).det = 0) :
    (Matrix.scalar I u - M).det = 0 := by
  let W (t : ℝ) := Matrix.scalar I (f t) - A t
  have hw (i j : I) : AnalyticAt ℝ (fun t => W t i j) a := by
    simp only [W,sub_apply,Matrix.scalar_apply,diagonal_apply]
    by_cases hij : i = j
    · simp only [if_pos hij]
      exact hf.fun_sub (ha i j)
    · simp only [if_neg hij]
      exact analyticAt_const.fun_sub (ha i j)
  have rep (i j : I) : Rep ((Matrix.scalar I u - M) i j) (fun t => W t i j) := by
    simp only [W,sub_apply,Matrix.scalar_apply,diagonal_apply]
    by_cases hij : i = j
    · simp only [if_pos hij]
      exact sub_rep hu (hm i j)
    · simp only [if_neg hij]
      exact sub_rep (zero_rep _) (hm i j)
  have eq := ((det_analytic hw).frequently_eq_iff_eventually_eq (analyticAt_const (v := 0))).mp he
  exact (rep_iff (det_rep rep) (zero_rep a)).mpr (eq.filter_mono nhdsWithin_le_nhds)

theorem algebraic {A : ℝ → Mat I} (ha : AnalyticAt ℝ A a) {f : ℝ → ℝ}
    (hf : AnalyticAt ℝ f a) (B : IntermediateField ℂ (G a))
    (mem : ∀ i j, analytic (Observations.entry ha i j) ∈ B)
    (he : ∃ᶠ t in 𝓝[≠] a, (Matrix.scalar I (f t : ℂ) - A t).det = 0) :
    IsAlgebraic B (realGerm hf) := by
  let M : Matrix I I B := fun i j => ⟨_,mem i j⟩
  refine ⟨M.charpoly,M.charpoly_monic.ne_zero,?_⟩
  rw [aeval_def,← eval_map,← Matrix.charpoly_map,eval_charpoly]
  exact continues (Observations.entry ha) (complex_analytic hf)
    (fun i j => analytic_rep (Observations.entry ha i j)) (Germs.value hf) he

end Unified.DeterminantGerm
