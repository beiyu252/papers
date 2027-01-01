import Unified.ApproximateStates

/-! Each negative eigenvalue of a Hermitian matrix costs at least
its modulus in distance to a state. A finite list of analytic slots
has a common lower bound in powers of the time difference away from zero. -/
noncomputable section
namespace Unified.Nearby

open Set Filter Topology Matrix SymmetryOrderLaw Contact Tolerance
open scoped ComplexOrder Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I]
  {L : Mat I →ₗ[ℝ] Mat I} {A : ℝ → Mat I} {X Y : Mat I}
  {a c δ : ℝ} {f g ε : ℝ → ℝ} {J S : Set ℝ}

theorem negative (h : X.IsHermitian) (s : Sample X c δ) {i : I} (e : h.eigenvalues i < 0) :
    |h.eigenvalues i| ≤ δ := by
  have p := s.nonneg
  obtain ⟨Y,b,r⟩ := s
  let k := r.choose.1.1
  let U := overlap h k
  let z (u v : I) := weight U u v * (h.eigenvalues u - k.eigenvalues v)^2
  have nn (u v : I) : 0 ≤ z u v := mul_nonneg (sq_nonneg _) (sq_nonneg _)
  have low (j : I) : weight U i j * (h.eigenvalues i)^2 ≤ z i j := by
    apply mul_le_mul_of_nonneg_left _ (sq_nonneg _)
    have y : 0 ≤ k.eigenvalues j := r.choose.1.eigenvalues_nonneg j
    nlinarith [mul_nonpos_of_nonpos_of_nonneg e.le y,sq_nonneg (k.eigenvalues j)]
  have l := Finset.sum_le_sum (s := Finset.univ) (fun j _ => low j)
  rw [← Finset.sum_mul,weight_row,one_mul] at l
  have t : (∑ j, z i j) ≤ ∑ u, ∑ j, z u j :=
    Finset.single_le_sum (f := fun u => ∑ j, z u j)
      (fun u _ => Finset.sum_nonneg (fun v _ => nn u v)) (Finset.mem_univ i)
  rw [distance_formula h k] at b
  have u : h.eigenvalues i ^ 2 ≤ δ^2 := l.trans (t.trans b)
  rw [abs_of_neg e]
  nlinarith

omit [DecidableEq I] in
theorem power_gap {u : I → ℝ → ℝ} (ha : ∀ i, AnalyticAt ℝ (u i) a) :
    ∃ k : ℕ, ∀ᶠ t in 𝓝[≠] a, ∀ i, u i t ≠ 0 → |t-a|^k < |u i t| := by
  have w (i : I) : ∃ n : ℕ, ∀ᶠ t in 𝓝[≠] a, u i t ≠ 0 → |t-a|^n < |u i t| := by
    by_cases h : ∀ᶠ t in 𝓝 a, u i t = 0
    · exact ⟨0,(h.filter_mono nhdsWithin_le_nhds).mono fun _ e ne => (ne e).elim⟩
    obtain ⟨n,b⟩ := minimum_power (ha i) h
    exact ⟨n,b.mono fun _ h _ => h⟩
  choose n b using w
  refine ⟨∑ i, n i,?_⟩
  filter_upwards [Filter.eventually_all.mpr b,unit_distance a] with t ht u1 i ne
  exact lt_of_le_of_lt (pow_le_pow_of_le_one (abs_nonneg _) u1
    (Finset.single_le_sum (fun j _ => Nat.zero_le (n j)) (Finset.mem_univ i))) (ht i ne)

end Unified.Nearby
