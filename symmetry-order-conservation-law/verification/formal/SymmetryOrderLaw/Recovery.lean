import SymmetryOrderLaw.Lowest

/-!
From a dense set of minimum-overlap trials to internal conditional histories,
preservation of the full spectral multiset, and conservation of the sum.
The compact set K may be the closure of the actual slices. In that case
the complete histories through K are limiting histories.
-/

namespace SymmetryOrderLaw

open Matrix Finset
open scoped Matrix.Norms.Operator ComplexOrder InnerProductSpace

noncomputable section

variable {d : Type} [Fintype d] [DecidableEq d]
variable {A B : Mat d}

variable {K D : Set (Mat d)}

omit [DecidableEq d] in
theorem read_sum_right {ι : Type} (X : Mat d) (f : ι → Mat d) (s : Finset ι) :
    reading X (∑ i ∈ s, f i) = ∑ i ∈ s, reading X (f i) := by
  simp only [reading, Finset.mul_sum, trace_sum, Complex.re_sum]

theorem normal_expansion (ha : A.IsHermitian) :
    A = ∑ b ∈ levels ha, (b * sizeOfBlock ha b) • normalized ha b := by
  have h := block_expansion ha 1
  simp only [pow_one] at h
  refine h.trans (Finset.sum_congr rfl (fun b hb => ?_))
  rw [normalized, smul_smul, mul_assoc, mul_inv_cancel₀ (size_positive ha hb).ne', mul_one]
  ext i j
  simp only [Matrix.smul_apply, Complex.real_smul, smul_eq_mul]

theorem block_weight (ha : A.IsHermitian) {a : ℝ} (ha' : a ∈ levels ha) :
    reading (block ha a) A = a * sizeOfBlock ha a := by
  have e := congrArg (reading (block ha a)) (normal_expansion ha)
  rw [read_sum_right] at e
  refine e.trans ?_
  rw [Finset.sum_eq_single_of_mem a ha' (fun b hb hn => by
    rw [read_right, block_read ha hb, if_neg (Ne.symm hn), mul_zero])]
  rw [read_right, block_read ha ha', if_pos rfl, mul_one]

theorem spectral_mixture (ha : A.IsHermitian) :
    A = ∑ b ∈ levels ha, reading (block ha b) A • normalized ha b :=
  (normal_expansion ha).trans (Finset.sum_congr rfl (fun b hb => by rw [block_weight ha hb]))

/-- Reconstruct the input from two actual states at the original probabilities. -/
theorem binary_complement (hv : Convex ℝ K) (ha : A.IsHermitian) (hs : State A)
    (layers : ∀ b ∈ levels ha, normalized ha b ∈ K)
    {a : ℝ} (ha' : a ∈ levels ha) (hp : reading (block ha a) A < 1) :
    let r := reading (block ha a) A
    ∃ N ∈ K, reading (block ha a) N = 0 ∧ A = r • normalized ha a + (1-r) • N := by
  let p := fun b => reading (block ha b) A
  let s := (levels ha).erase a
  let q := 1 - p a
  have hq : 0 < q := sub_pos.mpr hp
  have he : ∑ b ∈ s, p b = q := by
    have h := Finset.add_sum_erase (levels ha) p ha'
    change p a + ∑ b ∈ s, p b = ∑ b ∈ levels ha, p b at h
    have h1 : ∑ b ∈ levels ha, p b = 1 := level_sum ha hs
    unfold q
    linarith
  let N := ∑ b ∈ s, (p b / q) • normalized ha b
  have hn : N ∈ K := by
    apply hv.sum_mem (w := fun b => p b / q) (z := normalized ha) (t := s)
    · intro b _
      exact div_nonneg (block_nonneg ha b hs) hq.le
    · rw [← Finset.sum_div, he, div_self hq.ne']
    · exact fun b hb => layers _ (Finset.mem_of_mem_erase hb)
  refine ⟨N,hn,?_,?_⟩
  · unfold N
    rw [read_sum_right]
    apply Finset.sum_eq_zero
    intro b hb
    obtain ⟨hne,hb'⟩ := Finset.mem_erase.mp hb
    rw [read_right, block_read ha hb', if_neg (Ne.symm hne), mul_zero]
  · change A = p a • normalized ha a + q • N
    have e := spectral_mixture ha
    rw [← Finset.add_sum_erase _ _ ha'] at e
    refine e.trans (congrArg (p a • normalized ha a + ·) ?_)
    unfold N
    rw [Finset.smul_sum]
    apply Finset.sum_congr rfl
    intro b _
    rw [smul_smul, mul_div_cancel₀ _ hq.ne']

theorem binary_pair (hv : Convex ℝ K) (ha : A.IsHermitian) (hs : State A)
    (layers : ∀ b ∈ levels ha, normalized ha b ∈ K)
    {a : ℝ} (ha' : a ∈ levels ha) (hp : reading (block ha a) A < 1) :
    let r := reading (block ha a) A
    ∃ Y ∈ K, ∃ N ∈ K, reading (block ha a) Y = 1 ∧ reading (block ha a) N = 0 ∧
      A = r • Y + (1-r) • N := by
  obtain ⟨N,hn,pn,e⟩ := binary_complement hv ha hs layers ha' hp
  have py : reading (block ha a) (normalized ha a) = 1 := by
    rw [block_read ha ha', if_pos rfl]
  exact ⟨normalized ha a,layers a ha',N,hn,py,pn,e⟩

/-- The same equation on the whole real time axis through each slice in K. -/
def CompleteOn (L : Mat d →ₗ[ℝ] Mat d) (K : Set (Mat d)) : Prop :=
  ∀ A ∈ K, ∀ t : ℝ, ∃ γ : ℝ → Mat d, γ t = A ∧ (∀ s, γ s ∈ K) ∧ Follows L γ

variable {L : Mat d →ₗ[ℝ] Mat d} {ρ σ : ℝ → Mat d}

theorem pairs_from_minimum (hk : IsCompact K) (hv : Convex ℝ K)
    (states : ∀ X ∈ K, State X) (sub : D ⊆ K) (dense : K ⊆ closure D)
    (low : LowTrials K D) (hist : CompleteOn L K)
    (hh : ∀ t, (ρ t).IsHermitian) (mem : ∀ s, ρ s ∈ K) : HasPairs L ρ hh := by
  intro t a ha
  refine ⟨fun s => level_bound (hh t) ha (states _ (mem s)), ?_⟩
  intro _ h1
  have layers (b) (hb : b ∈ levels (hh t)) :=
    all_layers hk hv states sub dense low (hh t) (mem t) hb
  obtain ⟨Y,hy,N,hn,ey,en,eq⟩ := binary_pair hv (hh t) (states _ (mem t)) layers ha h1
  obtain ⟨yes, atY, my, fy⟩ := hist Y hy t
  obtain ⟨no, atN, mn, fnn⟩ := hist N hn t
  refine ⟨yes, no, fy, fnn, fun s => level_bound _ ha (states _ (my s)),
    fun s => level_bound _ ha (states _ (mn s)), ?_, ?_, ?_⟩
  · rwa [atY]
  · rwa [atN]
  · rwa [atY, atN]

/-- The compact minimum theorem. It assumes no spectral test, preexisting
conditional pair, positive extension or common Hamiltonian. -/
theorem law_from_minimum (hk : IsCompact K) (hv : Convex ℝ K)
    (states : ∀ X ∈ K, State X) (sub : D ⊆ K) (dense : K ⊆ closure D)
    (low : LowTrials K D) (hist : CompleteOn L K)
    (hh : ∀ t, (ρ t).IsHermitian) (hs : ∀ t, (σ t).IsHermitian)
    (mem : ∀ s, ρ s ∈ K) (hρ : Follows L ρ)
    (avg : ∀ t, MomentMatch (ρ t) (σ t)) (u v : ℝ) :
    (∀ a : ℝ, (univ.filter (fun i => (hh u).eigenvalues i = a)).card =
      (univ.filter (fun i => (hh v).eigenvalues i = a)).card) ∧
    symmetricInfo (hs u) + orderedInfo (hh u) (hs u) =
      symmetricInfo (hs v) + orderedInfo (hh v) (hs v) := by
  have pairs := pairs_from_minimum hk hv states sub dense low hist hh mem
  exact ⟨isospectral hh (fun t => (hρ t).differentiableAt) (pairs_suffice hρ pairs) u v,
    law_of_internal_pairs hh hs hρ pairs avg u v⟩

end

end SymmetryOrderLaw
