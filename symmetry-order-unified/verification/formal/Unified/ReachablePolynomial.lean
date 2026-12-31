import Unified.TupleEnumeration
import Unified.SheetContinuation

/-!
The monic polynomial of the continued products. Multiplicities here
come from ordered accessible tuples. They do not require choosing a
global enumeration. We work with evaluations at arbitrary constants.
-/
noncomputable section
namespace Unified.Monodromy

open Filter Topology Metric BranchModel LogPeriods Polynomial Finset

variable {I : Type} [Fintype I]

def monomialValue (k : I → ℤ) (w : I → ℂ) := ∏ i, w i ^ k i

def branchPoly (P : I → Curve) (a : ℂ) (b : I → ℂ) (k : I → ℤ) (z : ℂ) : ℂ[X] :=
  ∏ j : Labels P a b z, (X - C (monomialValue k j.val))

def atValue (P : I → Curve) (a : ℂ) (b : I → ℂ) (k : I → ℤ) (v z : ℂ) :=
  eval v (branchPoly P a b k z)

variable {P : I → Curve} {a s t z : ℂ} {b l : I → ℂ}
    {Z : ℂ → ℂ} {U : Set ℂ} {L : Labels P a b (Z s) → I → ℂ → ℂ}

theorem monic_branches (k : I → ℤ) : (branchPoly P a b k z).Monic :=
  monic_prod_of_monic _ _ (fun _ _ => monic_X_sub_C _)

theorem atValue_eq (k : I → ℤ) (v : ℂ) :
    atValue P a b k v z = ∏ j : Labels P a b z, (v - monomialValue k j.val) := by
  simp only [atValue,branchPoly,eval_prod,eval_sub,eval_X,eval_C]

theorem vanishes (o : Origin P a b) (hr : Reg P z) (h : Chain P a b z l) (k : I → ℤ) :
    atValue P a b k (monomialValue k (vals l)) z = 0 := by
  let j : Labels P a b z := ⟨_,(mem_tuples o.root hr).mpr ⟨_,h,rfl⟩⟩
  rw [atValue_eq]
  exact prod_eq_zero (mem_univ j) (sub_self _)

theorem exponential (k : I → ℤ) (G : I → ℂ → ℂ) (t : ℂ) :
    monomialValue k (vals (logs G t)) = Complex.exp (height k G t) := by
  simp only [monomialValue,vals,logs,height,Complex.exp_sum,Complex.exp_int_mul]

theorem Frame.formula (f : Frame P a b Z U s L) (o : Origin P a b)
    (r : Region P Z U) (hs : s ∈ U) (ht : t ∈ U) (k : I → ℤ) (v : ℂ) :
    atValue P a b k v (Z t) =
      ∏ j, (v - Complex.exp (height k (L j) t)) := by
  rw [atValue_eq]
  exact (Fintype.prod_bijective _ (f.bij r o hs ht) _ _
    (fun j => congrArg (v - ·) (exponential k (L j) t).symm)).symm

theorem analytic_value (o : Origin P a b) (hr : Reg P z) (k : I → ℤ) (v : ℂ) :
    AnalyticAt ℂ (atValue P a b k v) z := by
  obtain ⟨δ,hδ,h⟩ := Metric.mem_nhds_iff.mp (o.good.open_reg.mem_nhds hr)
  have r : Region P id (ball z δ) :=
    ⟨isOpen_ball,convex_ball _ _,analyticOnNhd_id,fun _ hu => h hu⟩
  have hz := mem_ball_self (x := z) hδ
  obtain ⟨L,f⟩ := r.frame o hz
  have an : AnalyticAt ℂ (fun t => ∏ j, (v - Complex.exp (height k (L j) t))) z :=
    univ.analyticAt_fun_prod fun j _ => analyticAt_const.fun_sub
      (height_hol k (fun i => (f.sec j i).hol z hz)).cexp
  apply an.congr
  filter_upwards [ball_mem_nhds z hδ] with t ht
  exact (f.formula o r hz ht k v).symm

end Unified.Monodromy
