import SymmetryOrder.Rate.Minimax

noncomputable section

namespace SymmetryOrder.Rate.Tomography

open Prediction Margin

/-!
# An experimentally interpretable lower bound for a missed contrast

An observation of range L with a uniform RMS obstruction r yields
two histories with common slice statistics. Irrespective of the two
rate settings, the slice loses at least r²/(2L²) of total gain.
-/

variable {A B : Type*} [Ring A] [StarRing A] [Algebra ℝ A] [StarModule ℝ A]
    [Ring B] [StarRing B] [Algebra ℝ B] [StarModule ℝ B]

theorem visible (p q : State A) (x : selfAdjoint A) {r L : ℝ}
    (gap : p.ev x - q.ev x = 2*r)
    (hl : 0 < L) (hx : window (cone A) (unit A) x L) :
    r^2/(2*L^2) ≤ (observe p q).I := by
  let P := observe p q
  have hq : P.trial.cost x ≤ L^2 := by
    change (Test.noise p x + Test.noise q x)/2 ≤ _
    linarith [interval p hl hx,interval q hl hx]
  have hs : P.trial.signal x = r := by
    change (p.ev x - q.ev x)/2 = _
    linarith
  let t := r / L^2
  have a := P.trial.universal (t • x)
  rw [Trial.gain,P.linear,P.quadratic,hs] at a
  have e : r^2/(2*L^2) = (2*(t*r)-t^2*L^2)/2 := by
    dsimp [t]
    field_simp
    ring
  rw [e]
  change _ ≤ P.trial.total/2
  linarith [mul_le_mul_of_nonneg_left hq (sq_nonneg t)]

omit [StarModule ℝ A] in
theorem invisible {j : B →⋆ₐ[ℝ] A} {p q : State A} (ha : agree j p q) :
    (observe (restrictState p j) (restrictState q j)).I = 0 := by
  let P := observe (restrictState p j) (restrictState q j)
  refine le_antisymm ?_ P.bounds.1
  have hz : P.trial.total ≤ 0 := by
    apply Trial.sym_le
    intro b _
    have e : P.trial.signal b = 0 := by
      change (p.ev (j (b:B)) - q.ev (j (b:B)))/2 = _
      rw [ha b,sub_self,zero_div]
    rw [Trial.gain,e]
    linarith [P.positive b]
  change P.trial.total / 2 ≤ 0
  linarith

theorem failure (j : B →⋆ₐ[ℝ] A) (h : bounded A) (x : selfAdjoint A)
    {r L : ℝ} (hr : 0 < r) (ho : obstruction j x r)
    (hl : 0 < L) (hx : window (cone A) (unit A) x L) :
    ∃ p q : State A, agree j p q ∧ ∀ u v : ℝ,
      let P := observe p q
      let Q := observe (restrictState p j) (restrictState q j)
      r^2/(2*L^2) ≤ P.even u + P.odd u ∧ Q.even v + Q.odd v = 0 := by
  obtain ⟨p,q,ha,gap⟩ := (minimax j x r h hr).1.mp ho
  refine ⟨p,q,ha,fun u v => ?_⟩
  dsimp only
  rw [Experiment.panel,Experiment.panel]
  exact ⟨visible p q x gap hl hx,invisible ha⟩

end SymmetryOrder.Rate.Tomography
