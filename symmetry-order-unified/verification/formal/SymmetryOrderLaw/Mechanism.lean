import SymmetryOrderLaw.Twirl

/-!
Link the physical hypotheses to the spectral test. All three histories use
one real-linear generator, defined globally for convenience. The theorem
does not ask this extension to be positive off the actual domain.
-/

namespace SymmetryOrderLaw

open Matrix Finset
open scoped Matrix.Norms.Operator

noncomputable section

variable {d : Type} [Fintype d] [DecidableEq d]

/-- Equations for an actual full-time history and a fixed readout. -/
def Follows (L : Mat d →ₗ[ℝ] Mat d) (ρ : ℝ → Mat d) : Prop :=
  ∀ s, HasDerivAt ρ (L (ρ s)) s

/-- At time t, two admissible histories have definite values, and their
weighted state reconstructs the input. No comparison of rates is assumed. -/
def InternalPair (L : Mat d →ₗ[ℝ] Mat d) (ρ : ℝ → Mat d)
    (P : Mat d) (t : ℝ) : Prop :=
  let r := reading P (ρ t)
  ∃ yes no : ℝ → Mat d,
    Follows L yes ∧ Follows L no ∧
    Probability (fun s => reading P (yes s)) ∧
    Probability (fun s => reading P (no s)) ∧
    reading P (yes t) = 1 ∧ reading P (no t) = 0 ∧
    ρ t = r • yes t + (1-r) • no t

omit [DecidableEq d] in
theorem reading_mixture (P X Y : Mat d) (r s : ℝ) :
    reading P (r • X + s • Y) = r * reading P X + s * reading P Y := by
  simp only [reading, mul_add, mul_smul_comm, trace_add, trace_smul,
    Complex.add_re, Complex.smul_re, smul_eq_mul]

theorem branch_test_of_pair {L : Mat d →ₗ[ℝ] Mat d} {ρ : ℝ → Mat d}
    {P : Mat d} {t : ℝ} (hρ : Follows L ρ)
    (hp : Probability (fun s => reading P (ρ s))) (h : InternalPair L ρ P t) :
    BranchTest (fun s => reading P (ρ s)) t := by
  obtain ⟨yes, no, hy, hn, py, pn, yy, nn, e⟩ := h
  have dy := reading_derivative P (hy t)
  have dn := reading_derivative P (hn t)
  have dp := reading_derivative P (hρ t)
  refine ⟨hp, .inr (.inr ⟨_, _, _, _, py, pn, yy, nn, dy, dn, ?_⟩)⟩
  have hvel := congrArg L e
  rw [map_add, map_smul, map_smul] at hvel
  rw [hvel, reading_mixture] at dp
  exact dp.hasDerivWithinAt

/-- Each pair may depend on both the instant and the spectral projection.
No requirement is made on a branch of conditional probability zero. -/
def HasPairs (L : Mat d →ₗ[ℝ] Mat d) (ρ : ℝ → Mat d)
    (hh : ∀ t, (ρ t).IsHermitian) : Prop :=
  ∀ t, ∀ a ∈ univ.image (hh t).eigenvalues,
    let P := block (hh t) a
    Probability (fun s => reading P (ρ s)) ∧
    (0 < reading P (ρ t) → reading P (ρ t) < 1 → InternalPair L ρ P t)

theorem pairs_suffice {L : Mat d →ₗ[ℝ] Mat d} {ρ : ℝ → Mat d}
    {hh : ∀ t, (ρ t).IsHermitian} (hρ : Follows L ρ) (hp : HasPairs L ρ hh) :
    Tested ρ hh := by
  intro t a ha
  obtain ⟨pr, h⟩ := hp t a ha
  rcases (pr t).1.eq_or_lt with e | h0
  · exact ⟨pr, .inl e.symm⟩
  rcases (pr t).2.eq_or_lt with e | h1
  · exact ⟨pr, .inr (.inl e)⟩
  exact branch_test_of_pair hρ pr (h h0 h1)

theorem law_of_internal_pairs {L : Mat d →ₗ[ℝ] Mat d} {ρ σ : ℝ → Mat d}
    (hh : ∀ t, (ρ t).IsHermitian) (hs : ∀ t, (σ t).IsHermitian)
    (hρ : Follows L ρ) (hp : HasPairs L ρ hh)
    (avg : ∀ t, MomentMatch (ρ t) (σ t)) (u v : ℝ) :
    symmetricInfo (hs u) + orderedInfo (hh u) (hs u) =
      symmetricInfo (hs v) + orderedInfo (hh v) (hs v) :=
  symmetry_order_law hh hs (fun t => (hρ t).differentiableAt)
    (pairs_suffice hρ hp) avg u v

end

end SymmetryOrderLaw
