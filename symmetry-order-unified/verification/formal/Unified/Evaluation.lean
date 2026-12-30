import Unified.LogEdge
import Mathlib.LinearAlgebra.Matrix.ToLinearEquiv

/-! A nonsingular evaluation matrix with prescribed total mass.
First replace rows of the identity while keeping the log coordinate.
Then vary two nodes with a fixed sum and use the logarithmic boundary. -/
noncomputable section
namespace Unified.Settings
open Finset Matrix Filter Topology

variable {I : Type} [Fintype I] [DecidableEq I]

def unit (j : I) : I → ℝ := Pi.single j 1
def spans (e : I) (v : ℝ → I → ℝ) : Prop :=
  ∀ δ : ℝ, 0 < δ → ∀ c : I → ℝ, c e = 0 →
    (∀ x ∈ Set.Ioo (0:ℝ) δ, ∑ j, c j * v x j = 0) → ∀ i, c i = 0

def rowForm (A : Matrix I I ℝ) (i : I) : (I → ℝ) →ₗ[ℝ] ℝ where
  toFun y := (A.updateRow i y).det
  map_add' := det_updateRow_add A i
  map_smul' := det_updateRow_smul A i

theorem coords (L : (I → ℝ) →ₗ[ℝ] ℝ) (u : I → ℝ) :
    L u = ∑ j, L (unit j) * u j := by
  conv_lhs => rw [← univ_sum_single u, map_sum]
  refine sum_congr rfl fun j _ => ?_
  rw [show Pi.single j (u j) = u j • unit j by
    unfold unit
    rw [← Pi.single_smul',smul_eq_mul,mul_one],map_smul,smul_eq_mul,mul_comm]

theorem replace_row {e : I} {v : ℝ → I → ℝ} (span : spans e v)
    {A : Matrix I I ℝ} (ok : A.det ≠ 0) (row : A e = unit e)
    {i : I} (h : e ≠ i) {δ : ℝ} (hd : 0 < δ) :
    ∃ x ∈ Set.Ioo (0:ℝ) δ, (A.updateRow i (v x)).det ≠ 0 := by
  by_contra! bad
  let L := rowForm A i
  have z : L (unit e) = 0 := by
    rw [← row]
    exact det_updateRow_eq_zero h
  have all := span δ hd (fun j => L (unit j)) z (fun x hx =>
    (coords L (v x)).symm.trans (bad x hx))
  have eq : L (A i) = 0 := by
    rw [coords]
    exact sum_eq_zero fun j _ => mul_eq_zero_of_left (all j) _
  change (A.updateRow i (A i)).det = 0 at eq
  exact ok (by simpa using eq)

/-- Values below δ may be chosen independently, one row at a time. -/
theorem initial_matrix {e : I} {v : ℝ → I → ℝ} (span : spans e v)
    {δ : ℝ} (hd : 0 < δ) (s : Finset I) (ne : e ∉ s) :
    ∃ A : Matrix I I ℝ, A.det ≠ 0 ∧ A e = unit e ∧
      ∀ i ∈ s, ∃ x ∈ Set.Ioo (0:ℝ) δ, A i = v x := by
  induction s using Finset.induction_on with
  | empty =>
    refine ⟨1,by simp,?_,by simp⟩
    funext i
    simp [unit,Pi.single_apply,Matrix.one_apply,eq_comm]
  | @insert i s hi ih =>
    have h := not_or.mp (mt mem_insert.mpr ne)
    obtain ⟨A,ok,row,entries⟩ := ih h.2
    obtain ⟨x,hx,hdet⟩ := replace_row span ok row h.1 hd
    refine ⟨A.updateRow i (v x), hdet,(updateRow_ne h.1).trans row,?_⟩
    intro j hj
    rcases mem_insert.mp hj with rfl|m
    · exact ⟨x,hx,updateRow_self⟩
    · rw [updateRow_ne (show j ≠ i from fun h => hi (h ▸ m))]
      exact entries j m

def evaluate (v : ℝ → I → ℝ) (p : I → ℝ) : Matrix I I ℝ := Matrix.of (fun i => v (p i))

theorem small_nodes {e : I} {v : ℝ → I → ℝ} (span : spans e v) :
    ∃ p : I → ℝ, (∀ i, 0 < p i) ∧ (∑ i, p i) < 1 ∧
      ((evaluate v p).updateRow e (unit e)).det ≠ 0 := by
  letI : Nonempty I := ⟨e⟩
  let δ : ℝ := (Fintype.card I : ℝ)⁻¹
  have hd : 0 < δ := by unfold δ; positivity
  obtain ⟨A,ok,row,entries⟩ := initial_matrix span hd (univ.erase e) (notMem_erase _ _)
  have choice (i : I) : ∃ x ∈ Set.Ioo (0:ℝ) δ, i ≠ e → A i = v x := by
    by_cases hi : i = e
    · exact ⟨δ/2,⟨half_pos hd,half_lt_self hd⟩,fun h => (h hi).elim⟩
    obtain ⟨x,hx,r⟩ := entries _ (mem_erase.mpr ⟨hi,mem_univ i⟩)
    exact ⟨x,hx,fun _ => r⟩
  choose p hp eq using choice
  refine ⟨p,fun i => (hp i).1,?_,?_⟩
  · calc
      _ < ∑ _ : I, δ := sum_lt_sum_of_nonempty univ_nonempty fun i _ => (hp i).2
      _ = 1 := by
        rw [sum_const,card_univ,nsmul_eq_mul]
        exact mul_inv_cancel₀ (by positivity)
  · have a : (evaluate v p).updateRow e (unit e) = A := by
      apply Matrix.ext
      intro i j
      by_cases hi : i = e
      · subst i
        rw [updateRow_self,row]
      · rw [updateRow_ne hi, eq i hi]
        rfl
    rwa [a]

theorem det_analytic {M : ℝ → Matrix I I ℝ} {x : ℝ}
    (h : ∀ i j, AnalyticAt ℝ (fun t => M t i j) x) :
    AnalyticAt ℝ (fun t => (M t).det) x := by
  simp only [Matrix.det_apply']
  apply Finset.analyticAt_fun_sum
  intro σ _
  exact analyticAt_const.mul (Finset.analyticAt_fun_prod _ fun i _ => h (σ i) i)

end Unified.Settings
