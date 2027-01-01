import Unified.PaperWindow

/-!
## 单侧采样 · One-sided samples (§21.1)

在 verification/formal 构建后运行下列命令。
After the build, run this from verification/formal.

    lake env lean -DwarningAsError=true ../OneSidedCheck.lean

两端均不赋值。微分方程给出开区间上的连续性。
合法性和等熵只用于下面的采样序列。结论中的 B 是同一方程的唯一延拓。

Neither endpoint is prescribed. The differential equation gives continuity
on the open interval. Validity and equality of entropy are used only on
the sequence below. The solution extension B follows the same equation.
-/
noncomputable section
open Set Filter Topology Matrix SymmetryOrderLaw Unified Unified.Contact Unified.Window
open scoped Matrix.Norms.Operator
namespace OneSidedCheck
variable {I : Type} [Fintype I] [DecidableEq I] [Nonempty I]
    {L : Mat I →ₗ[ℝ] Mat I} {A : ℝ → Mat I} {a b c : ℝ}

def time (a b : ℝ) (n : ℕ) : ℝ := a + (b-a)/((n : ℝ) + 2)

theorem sample (lt : a < b) (ode : ∀ t ∈ Ioo a b, HasDerivAt A (L (A t)) t)
    (v : ∀ n, State (A (time a b n)))
    (e : ∀ n, entropyRead _ (v n) = c) :
    ∃! B, Follows L B ∧ EqOn A B (Ioo a b) ∧ (∀ t, Reading (B t) c) ∧ Rigid B := by
  have d : Solves L A (Ioo a b) := ⟨ordConnected_Ioo,
    fun t ht => (ode t ht).continuousAt.continuousWithinAt, by
      rw [isOpen_Ioo.interior_eq]
      exact ode⟩
  have h : 0 < b-a := sub_pos.mpr lt
  have inc : range (time a b) ⊆ Ioo a b := by
    rintro _ ⟨n,rfl⟩
    have k : (1:ℝ) < n + 2 := by linarith [Nat.cast_nonneg (α := ℝ) n]
    constructor
    · exact lt_add_of_pos_right _ (div_pos h (by positivity))
    · have r := div_lt_self h k
      unfold time
      linarith
  have anti : StrictAnti (time a b) := by
    intro m n mn
    unfold time
    apply add_lt_add_left
    apply div_lt_div_of_pos_left h (by positivity)
    exact add_lt_add_right (Nat.cast_lt.mpr mn) _
  apply Paper.T39_bounded d inc
    (isCompact_Icc.isBounded.subset (inc.trans Ioo_subset_Icc_self))
    (infinite_range_of_injective anti.injective)
  rintro _ ⟨n,rfl⟩
  exact ⟨v n,e n⟩

#print axioms sample
end OneSidedCheck
