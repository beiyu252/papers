import SymmetryOrder.Quantum.SingularValues

noncomputable section

open Filter Set MeasureTheory Matrix
open scoped Topology ENNReal NNReal BigOperators ComplexOrder ComplexConjugate

namespace SymmetryOrder

namespace Kraus

/-!
# Completeness of the operator-sum representation

A completely positive, trace-preserving linear map is presented first as a
map on matrices. Applying it to one half of an unnormalized maximally
entangled vector and factoring the resulting matrix gives a Kraus family.
-/

universe u
variable {ι : Type u} {α : Type*} [Fintype ι] [Fintype α]

def CPTP (E : Mat ι → Mat ι) : Prop :=
  (∀ X Y, E (X+Y) = E X + E Y) ∧ (∀ (z : ℂ) X, E (z • X) = z • E X) ∧
  (∀ (β : Type u) [Fintype β] (X : Mat (ι × β)), X.PosSemidef → (amplify E X).PosSemidef) ∧
  (∀ X, trace (E X) = trace X)

variable [DecidableEq ι]

theorem cptp_of_tp {K : α → Mat ι} (tp : TP K) : CPTP (channel K) := by
  refine ⟨additive K,linear K,?_,tr_eq _ tp⟩
  intro β _ X hx
  classical
  rw [amplify_channel]
  exact channel_pos _ hx

lemma trace_tp (K : α → Mat ι) (h : ∀ X, trace (channel K X) = trace X) : TP K := by
  have e (X : Mat ι) : trace ((∑ i, (K i)ᴴ*K i) * X) = trace (1*X) := by
    rw [Matrix.one_mul,← h X,channel,Matrix.sum_mul,trace_sum,trace_sum]
    exact Finset.sum_congr rfl fun a _ => (trace_mul_cycle _ _ _).symm
  unfold TP
  ext i j
  simpa only [Matrix.trace_mul_single,MulOpposite.op_one,one_smul] using e (Matrix.single j i 1)

omit [Fintype ι] in
lemma bell_block (i j : ι) :
    let v : ι × ι → ℂ := fun p => if p.1 = p.2 then 1 else 0
    block (vecMulVec v (star v)) i j = Matrix.single i j 1 := by
  intro v
  ext a b
  by_cases ha : i = a <;> by_cases hb : j = b <;>
    simp [block,vecMulVec,v,Matrix.single,ha,hb,eq_comm]

lemma sandwich_single (A B : Mat ι) (i j a b : ι) :
    (A * Matrix.single i j (1:ℂ) * B) a b = A a i * B j b := by
  rw [Matrix.mul_apply]
  rw [Finset.sum_eq_single j]
  · rw [Matrix.mul_single_apply_same,mul_one]
  · intro k _ hk
    rw [Matrix.mul_single_apply_of_ne _ _ _ _ _ hk,zero_mul]
  · simp

theorem representation {E : Mat ι → Mat ι} (h : CPTP E) :
    ∃ K : ι × ι → Mat ι, TP K ∧ E = channel K := by
  let v : ι × ι → ℂ := fun p => if p.1 = p.2 then 1 else 0
  have hp := h.2.2.1 ι _ (Matrix.posSemidef_vecMulVec_self_star v)
  obtain ⟨x,V,hx,_,hv⟩ := psd_decompose hp
  let D := diag (fun j => Real.sqrt (x j))
  let B := D * Vᴴ
  have hB : amplify E (vecMulVec v (star v)) = Bᴴ * B := by
    have hd : Dᴴ*D = diag x := by
      unfold D
      rw [diag_adj,diag_mul]
      exact congrArg diag (funext fun i => Real.mul_self_sqrt (hx i))
    unfold B
    rw [hv,rotate,conjTranspose_mul,conjTranspose_conjTranspose,← Matrix.mul_assoc,
      Matrix.mul_assoc V Dᴴ D,hd]
  let K := fun k : ι × ι => Matrix.of fun a i => star (B k (a,i))
  have hu (i j : ι) : E (Matrix.single i j 1) = channel K (Matrix.single i j 1) := by
    ext a b
    have he := congrArg (fun M : Mat (ι × ι) => M (a,i) (b,j)) hB
    change E (block (vecMulVec v (star v)) i j) a b = _ at he
    rw [show block (vecMulVec v (star v)) i j = _ from bell_block i j] at he
    simp only [channel,Matrix.sum_apply,sandwich_single]
    simpa only [K,Matrix.mul_apply,Matrix.conjTranspose_apply,Matrix.of_apply,star_star] using he
  let F : Mat ι →ₗ[ℂ] Mat ι := ⟨⟨E,h.1⟩,h.2.1⟩
  let G : Mat ι →ₗ[ℂ] Mat ι := ⟨⟨channel K,additive K⟩,linear K⟩
  have hall : E = channel K := by
    funext X
    change F X = G X
    rw [Matrix.matrix_eq_sum_single X]
    simp only [map_sum]
    refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
    have e : (Matrix.single i j (X i j) : Mat ι) = X i j • Matrix.single i j 1 := by
      rw [Matrix.smul_single,smul_eq_mul,mul_one]
    rw [e,map_smul,map_smul]
    exact congrArg (fun Y : Mat ι => X i j • Y) (hu i j)
  exact ⟨K,trace_tp _ (hall ▸ h.2.2.2),hall⟩

open Probe

theorem CPTP.state {E : Mat ι → Mat ι} (h : CPTP E) {X : Mat ι} (hx : State X) :
    State (E X) := by
  obtain ⟨K,tp,rfl⟩ := representation h
  exact channel_state K tp hx

theorem theorem2 [Nonempty ι] {E : Mat ι → Mat ι} (h : CPTP E)
    {p : ι → ℝ} (hp : Prob p) (hi : Function.Injective p)
    {c : ℝ} (hc : 0 ≤ c) (ht : c ≤ 4/3) :
    (three p c E ↔ conjugation E) ∧ (conjugation E ↔ allScales E) := by
  obtain ⟨K,tp,rfl⟩ := representation h
  exact three_iff _ tp hp hi hc ht

theorem theorem3 [Nontrivial ι] {E : Mat ι → Mat ι} (h : CPTP E)
    {p : ι → ℝ} (hp : Prob p) {g : ℝ} (hg : 0 < g)
    (sep : ∀ i j, i ≠ j → g ≤ |p i-p j|) {c eu ed ep : ℝ}
    (hc : 0 ≤ c) (ht : c ≤ 4/3)
    (hu : |detector c (E (mixed ι)) - detector c (mixed ι)| ≤ eu)
    (hd : |detector c (E (diag p)) - detector c (diag p)| ≤ ed)
    (hb : |detector c (E (plus ι)) - detector c (plus ι)| ≤ ep) :
    ∃ U : Mat ι, Uᴴ*U = 1 ∧ U*Uᴴ = 1 ∧
      diamond E (rotate U) ≤ min 2 (6*totalBudget c (dim ι) g eu ed ep) := by
  obtain ⟨K,tp,rfl⟩ := representation h
  exact eq12 tp hp hg sep hc ht hu hd hb

end Kraus

end SymmetryOrder

end
