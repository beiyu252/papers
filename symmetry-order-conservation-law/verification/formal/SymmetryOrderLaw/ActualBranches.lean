import SymmetryOrderLaw.FullRank

/-!
An actual-history version of the spectral branch theorem. Closedness
is explicit here because the trials allow arbitrary approximation. The two
histories chosen by the theorem belong to the input family. Ignoring the
result reconstructs the full original trajectory, hence every first-order
probability. No physical implementation of a universal instrument is claimed.
-/

namespace SymmetryOrderLaw

open Matrix Finset
open scoped Matrix.Norms.Operator ComplexOrder

noncomputable section

variable {d : Type} [Fintype d] [DecidableEq d]
variable {Γ : Set (ℝ → Mat d)} {K : Set (Mat d)} {ρ σ : ℝ → Mat d}

omit [DecidableEq d] in
theorem follows_translation {L : Mat d →ₗ[ℝ] Mat d} (h : Follows L ρ) (u : ℝ) :
    Follows L (fun s => ρ (s+u)) := by
  intro t
  have h1 : HasDerivAt (fun s : ℝ => s+u) 1 t := (hasDerivAt_id' t).add_const u
  simpa only [Function.comp_def, one_smul] using (h (t+u)).scomp t h1

theorem follows_same {L : Mat d →ₗ[ℝ] Mat d} (h : Follows L ρ) (g : Follows L σ)
    {t : ℝ} (he : ρ t = σ t) : ρ = σ := by
  have h1 := solution_eq_linearFlow (follows_translation h t)
  have h2 := solution_eq_linearFlow (follows_translation g t)
  rw [zero_add, he] at h1
  rw [zero_add] at h2
  funext s
  simpa only [sub_add_cancel] using congrFun (h1.trans h2.symm) (s-t)

theorem HistoryData.at_time (h : HistoryData Γ K) (t : ℝ) (X : Mat d) (hx : X ∈ K) :
    ∃ γ ∈ Γ, γ t = X := by
  obtain ⟨η,hη,rfl⟩ := h.through X hx
  obtain ⟨γ,hγ,h0⟩ := h.through _ (h.inside η hη (-t))
  obtain ⟨L,all⟩ := h.generator ⟨η,hη⟩
  have he := follows_same (all γ hγ) (follows_translation (all η hη) (-t))
    (t := 0) (by simp only [zero_add,h0])
  exact ⟨γ,hγ,by rw [he]; simp⟩

/-- An actual split at one time with identity of the entire mixed histories. -/
def CompleteSplit (Γ : Set (ℝ → Mat d)) (ρ : ℝ → Mat d)
    (P Y : Mat d) (t : ℝ) : Prop :=
  let r := reading P (ρ t)
  ∃ yes ∈ Γ, ∃ no ∈ Γ,
    yes t = Y ∧ reading P (yes t) = 1 ∧ reading P (no t) = 0 ∧
    (∀ s, ρ s = r • yes s + (1-r) • no s) ∧
    deriv ρ t = r • deriv yes t + (1-r) • deriv no t

theorem actual_split (h : HistoryData Γ K) (hρ : ρ ∈ Γ) (t : ℝ)
    (P Y N : Mat d) (hy : Y ∈ K) (hn : N ∈ K)
    (py : reading P Y = 1) (pn : reading P N = 0)
    (mix : ρ t = reading P (ρ t) • Y + (1-reading P (ρ t)) • N) :
    CompleteSplit Γ ρ P Y t := by
  obtain ⟨yes,yes_mem,rfl⟩ := h.at_time t Y hy
  obtain ⟨no,no_mem,rfl⟩ := h.at_time t N hn
  obtain ⟨L,all⟩ := h.generator ⟨ρ,hρ⟩
  let r := reading P (ρ t)
  have comb : Follows L (fun s => r • yes s + (1-r) • no s) := by
    intro s
    rw [map_add, map_smul, map_smul]
    exact ((all yes yes_mem s).const_smul r).add ((all no no_mem s).const_smul (1-r))
  refine ⟨yes,yes_mem,no,no_mem,rfl,py,pn,congrFun (follows_same (all ρ hρ) comb mix),?_⟩
  rw [(all ρ hρ t).deriv,(all yes yes_mem t).deriv,(all no no_mem t).deriv]
  have e := congrArg L mix
  rwa [map_add,map_smul,map_smul] at e

theorem actual_spectral_branches (h : HistoryData Γ K) (hρ : ρ ∈ Γ)
    (closed : IsClosed K) (rich : ∃ A ∈ K, A.PosDef) (low : MinimumApprox K)
    (t : ℝ) (hh : (ρ t).IsHermitian) {a : ℝ} (ha : a ∈ levels hh)
    (hp : reading (block hh a) (ρ t) < 1) :
    CompleteSplit Γ ρ (block hh a) (normalized hh a) t := by
  have hk := (compact_closure_of_states h.valid).1
  have lo := closure_trials hk (low_trials_of_eigenvalues h.valid low)
  rw [closed.closure_eq] at hk lo
  have layers (b : ℝ) (hb : b ∈ levels hh) :=
    all_layers hk h.convex h.valid (fun _ hU => hU.1) (full_rank_dense h.convex h.valid rich)
      lo hh (h.inside _ hρ t) hb
  have hs := h.valid _ (h.inside _ hρ t)
  obtain ⟨N,hn,pn,e⟩ := binary_complement h.convex hh hs layers ha hp
  have py : reading (block hh a) (normalized hh a) = 1 := by
    rw [block_read hh ha, if_pos rfl]
  exact actual_split h hρ t _ _ _ (layers a ha) hn py pn e

end

end SymmetryOrderLaw
