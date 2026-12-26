import SymmetryOrder.Prediction.States

noncomputable section

namespace SymmetryOrder.Prediction

namespace State

variable {A : Type*} [Ring A] [StarRing A]

theorem optimum (p q : State A) (b : selfAdjoint A)
    (he : ∀ x, (trial p q).signal x = (trial p q).cross b x) :
    (trial p q).total = (trial p q).signal b := by
  let P := trial p q
  have hn (x : selfAdjoint A) : 0 ≤ P.cost x :=
    div_nonneg (add_nonneg (p.quadratic x) (q.quadratic x)) (by norm_num)
  have h0 : P.cost b = P.cross b b := by
    simp only [P,trial,map_add]
    ring
  have hg : P.gain b = P.signal b := by
    change 2 * (trial p q).signal b - P.cost b = (trial p q).signal b
    rw [he b,h0]
    dsimp only [P]
    ring
  change P.total = P.signal b
  rw [← hg]
  apply P.witness (V := ⊤) (by trivial)
  intro x _
  have h := P.residual_gain b (x-b)
  rw [add_sub_cancel] at h
  have hz : P.residual b (x-b) ≤ 0 := by
    have hl : P.signal (x-b) = P.cross b (x-b) := he _
    rw [Trial.residual,hl]
    linarith [hn (x-b)]
  linarith

end State

namespace Trial

variable {A B : Type*} [AddCommGroup A] [AddCommGroup B]

/-- Equality in the processing bound, with no assumption that either
of the optima is attained. -/
theorem sufficient (P : Trial A) (Q : Trial B) (f : B → A)
    (l : ∀ b, P.signal (f b) = Q.signal b) (q : ∀ b, P.cost (f b) ≤ Q.cost b) :
    P.total = Q.total ↔ ∀ ε : ℝ, 0 < ε → ∃ b,
      P.total - P.gain (f b) < ε ∧ Q.cost b - P.cost (f b) < ε := by
  constructor
  · intro h ε hε
    by_contra hn
    have he : Q.total ≤ P.total - ε := by
      apply Q.sym_le
      intro b _
      obtain ⟨a,c,d⟩ := P.loss Q f l q b
      by_cases ht : P.total - P.gain (f b) < ε
      · have h' : ε ≤ Q.cost b - P.cost (f b) := le_of_not_gt fun k => hn ⟨b,ht,k⟩
        linarith
      · linarith
    linarith
  · intro h
    apply le_antisymm _ (P.processing Q f l q)
    by_contra! hh
    obtain ⟨b,hb,hb'⟩ := h ((P.total-Q.total)/2) (by linarith)
    linarith [(P.loss Q f l q b).2.2,Q.universal b]

end Trial

end SymmetryOrder.Prediction
