import Unified.Profile

/-! No three distinct characteristic polynomials on one line can
have the same entropy deficit at any fixed positive dilution. -/
noncomputable section
namespace Unified.Hybrid
open Finset Polynomial Sampling
open SymmetryOrder.Probe (Prob)

variable {I : Type} [Fintype I] [Nonempty I] {p q w : I → ℝ}

theorem strict_polynomial (hp : Prob p) (hq : Prob q) (hw : Prob w)
    {a b : ℝ} (ha : 0 < a) (hb : 0 < b) (ab : a+b = 1)
    (mix : poly w univ = a • poly p univ + b • poly q univ)
    {v : ℝ} (hv : v ∈ Set.Ioc (0:ℝ) 1)
    (u : alongEntropy w v = alongEntropy p v)
    (z : alongEntropy w v = alongEntropy q v) :
    poly p univ = poly q univ := by
  let F (r : ℝ) := alongEntropy w r - a*alongEntropy p r - b*alongEntropy q r
  let D (r : ℝ) := alongSlope w r - a*alongSlope p r - b*alongSlope q r
  have c : Continuous F := ((along_continuous w).sub
    (continuous_const.mul (along_continuous p))).sub (continuous_const.mul (along_continuous q))
  have at_zero (x : I → ℝ) : alongEntropy x 0 = bits (fun _ : I => weight I) := by
    unfold alongEntropy dilute
    simp
  have cancel (x : ℝ) : x-a*x-b*x=0 := by linarith [congrArg (fun r => r*x) ab]
  have h0 : F 0 = 0 := by unfold F; rw [at_zero,at_zero,at_zero,cancel]
  have h1 : F v = 0 := by unfold F; rw [← u,← z,cancel]
  have d (r : ℝ) (h : r ∈ Set.Ico (0:ℝ) 1) : HasDerivAt F (D r) r :=
    ((slope_entropy hw.1 h).fun_sub ((slope_entropy hp.1 h).const_mul a)).fun_sub
      ((slope_entropy hq.1 h).const_mul b)
  have d0 : HasDerivAt F 0 0 := by
    have e : D 0 = 0 := by
      unfold D
      rw [slope_zero hw.2,slope_zero hp.2,slope_zero hq.2,cancel]
    simpa only [e] using d 0 ⟨le_rfl,zero_lt_one⟩
  have inter {r : ℝ} (h : r ∈ Set.Ioo 0 v) : r ∈ Set.Ico (0:ℝ) 1 :=
    ⟨h.1.le,h.2.trans_le hv.2⟩
  have test (r : ℝ) (h : r ∈ Set.Ioo 0 v) :
      0 ≤ F r - r*D r ∧ (F r - r*D r = 0 → product p r = product q r) := by
    have eq : product w r = a*product p r + b*product q r := by
      rw [product_eval w h.1,product_eval p h.1,product_eval q h.1,mix,
        eval_add,eval_smul,eval_smul,smul_eq_mul,smul_eq_mul]
      ring
    let L := Real.log (product w r) - a*Real.log (product p r) - b*Real.log (product q r)
    have g : 0 ≤ L ∧ (L = 0 → product p r = product q r) :=
      log_gap (product_pos hp (inter h)) (product_pos hq (inter h)) ha hb ab eq
    have id : F r - r*D r = (weight I / Real.log 2) * L := by
      have f := entropy_product hw (inter h)
      have j := entropy_product hp (inter h)
      have k := entropy_product hq (inter h)
      have m := cancel (Real.log (Fintype.card I) / Real.log 2)
      unfold F D L
      linear_combination f - a*j - b*k + m
    rw [id]
    have pos := div_pos (weight_pos I) (Real.log_pos (by norm_num : (1:ℝ)<2))
    exact ⟨mul_nonneg pos.le g.1,fun e => g.2 ((mul_eq_zero.mp e).resolve_left pos.ne')⟩
  have e := quotient_rigidity hv.1 c h0 h1 d0 (fun r h => d r (inter h))
    (fun r h => (test r h).1)
  exact product_unique hv fun r h => (test r h).2 (e r h)

end Unified.Hybrid
