import Mathlib.Analysis.Polynomial.CauchyBound
import Mathlib.Analysis.Complex.RemovableSingularity
import Mathlib.Analysis.Meromorphic.Order
import Mathlib.Tactic.Linarith

/-!
Scale the Cauchy root bound by a power of the local parameter. The
power can be taken strictly larger than every pole order of the finitely
many normalized coefficients. The scaled root then tends to zero.
-/
noncomputable section
namespace Unified.Monodromy

open Filter Topology Polynomial Finset Metric

theorem scaled_cauchy {p : ℂ[X]} (hp : p ≠ 0) {w : ℂ} (hw : p.IsRoot w)
    {c : ℂ} {ε : ℝ} (hc : ‖c‖ ≤ ε)
    (h : ∀ i ∈ range p.natDegree, ‖c * (p.coeff i / p.leadingCoeff)‖ ≤ ε) :
    ‖c * w‖ ≤ ε + ε := by
  have e := mul_le_mul_of_nonneg_left (IsRoot.norm_lt_cauchyBound hp hw).le
    (show (0 : NNReal) ≤ ‖c‖₊ from zero_le _)
  rw [cauchyBound,mul_add,mul_one] at e
  rw [norm_mul]
  have u := NNReal.coe_le_coe.mpr e
  rw [NNReal.coe_mul,coe_nnnorm,coe_nnnorm,NNReal.coe_add,coe_nnnorm] at u
  refine u.trans (add_le_add ?_ hc)
  rcases (range p.natDegree).eq_empty_or_nonempty with h0|hne
  · rw [h0,sup_empty]
    simpa using (norm_nonneg c).trans hc
  obtain ⟨i,hi,eq⟩ := exists_mem_eq_sup _ hne (fun i => ‖p.coeff i‖₊)
  rw [eq,← nnnorm_div,← nnnorm_mul,coe_nnnorm]
  exact h i hi

theorem scale_zero {g : ℂ → ℂ} {n m : ℕ}
    (h : AnalyticAt ℂ (fun z => z ^ n * g z) 0) (lt : n < m) :
    Tendsto (fun z => z ^ m * g z) (𝓝 (0:ℂ)) (𝓝 0) := by
  have e : (fun z => z ^ m * g z) = fun z => z ^ (m-n) * (z ^ n * g z) :=
    funext fun z => by rw [← mul_assoc,← pow_add,Nat.sub_add_cancel lt.le]
  rw [e]
  have c := ((analyticAt_id.fun_pow (m-n)).fun_mul h).continuousAt.tendsto
  simpa only [id,zero_pow (Nat.sub_ne_zero_of_lt lt),zero_mul] using c

theorem common_exponent (d : ℕ) (g : ℕ → ℂ → ℂ) (hm : ∀ i, MeromorphicAt (g i) 0) :
    ∃ m : ℕ, 0 < m ∧ ∀ i ∈ range d, Tendsto (fun z => z ^ m * g i z) (𝓝 (0:ℂ)) (𝓝 0) := by
  choose n h using hm
  refine ⟨(range d).sup n + 1,Nat.succ_pos _,?_⟩
  intro i hi
  exact scale_zero (n := n i) (by simpa only [sub_zero,smul_eq_mul] using h i)
    (Nat.lt_succ_of_le (le_sup hi))

end Unified.Monodromy
