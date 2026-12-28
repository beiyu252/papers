import SymmetryOrder.Reaction.BranchPower

noncomputable section

open Real Set Topology Filter

namespace SymmetryOrder.Reaction.Cell.Ensemble

open Pauli

/-!
# Preparation independence and a measurable gap at nonzero time

The contradiction concerns single-copy density-matrix sufficiency
together with deterministic, branch-resolved mean-field sourcing.
It requires neither spacelike separation nor entanglement.
-/

def quarters := (√2)/2
def startState {J : Set ℝ} (F : Family Twin.D J Bool) :=
  mixed (fun i => F.path i 0)

def click (f : ℝ → Phase) (t : ℝ) : ℝ :=
  if 1 < statistic f t then 1 else 0

def frequency {J : Set ℝ} (F : Family Twin.D J Bool) (t : ℝ) :=
  (click (F.path true) t+click (F.path false) t)/2

theorem orientations {J : Set ℝ} {d z : ℝ} (F : Family Twin.D J Bool) (h : (0:ℝ) ∈ J)
    (e : ∀ i, F.path i 0 = tag d z i) :
    startState F = stateMatrix 0 ∧
    (∀ i, cost (F.path i 0) = 9/√5) ∧
    ∀ i, Tendsto (statistic (F.path i)) (𝓝[≠] (0:ℝ)) (𝓝 (5*d^2)) := by
  have f : F.path false 0 = init (-d) (-z) := e false
  have g : F.path true 0 = init d z := e true
  have w := approach F h f
  rw [neg_sq] at w
  refine ⟨?_,?_,?_⟩
  · rw [startState,show (fun i => F.path i 0) = tag d z from funext e,indistinguishable]
  · intro i
    cases i
    · exact (progression F h f).1
    exact (progression F h g).1
  intro i
  cases i
  · exact w
  exact approach F h g

theorem gap :
    ∃ U V : Set ℝ, ∃ F : Family Twin.D U Bool, ∃ L : Family Twin.D V Bool,
      0 ∈ U ∩ V ∧ startState F = startState L ∧
      (∀ i j, (F.path i 0).1 = (L.path j 0).1 ∧
        (F.path i 0).2.1 = (L.path j 0).2.1 ∧ cost (F.path i 0) = cost (L.path j 0)) ∧
      (∀ t ∈ U, F.visibility t) ∧ (∀ t ∈ V, L.visibility t) ∧
      ∀ᶠ t in 𝓝[≠] (0:ℝ), t ∈ U ∩ V ∧ frequency F t = 0 ∧ frequency L t = 1 := by
  have k : quarters^2 = 1/2 := by
    rw [quarters,div_pow,sq_sqrt (by norm_num : (0:ℝ) ≤ 2)]
    norm_num
  obtain ⟨U,F,h,f,p⟩ := solutions (d := 0) (z := 1) (by norm_num)
  obtain ⟨V,L,j,l,q⟩ := solutions (d := quarters) (z := 0) (by rw [k]; norm_num)
  obtain ⟨x,a,g⟩ := orientations F h f
  obtain ⟨y,b,r⟩ := orientations L j l
  refine ⟨U,V,F,L,⟨h,j⟩,x.trans y.symm,?_,p,q,?_⟩
  · intro i m
    refine ⟨?_,?_,(a i).trans (b m).symm⟩ <;> rw [f,l] <;> cases i <;> cases m <;> rfl
  have s : 5*(0:ℝ)^2 < 1 := by norm_num
  have t : 1 < 5*quarters^2 := by rw [k]; norm_num
  filter_upwards [mem_nhdsWithin_of_mem_nhds (F.region.mem_nhds h),
    mem_nhdsWithin_of_mem_nhds (L.region.mem_nhds j),
    (g true).eventually (gt_mem_nhds s),(g false).eventually (gt_mem_nhds s),
    (r true).eventually (lt_mem_nhds t),(r false).eventually (lt_mem_nhds t)]
    with u hu hv s₁ s₂ t₁ t₂
  refine ⟨⟨hu,hv⟩,?_,?_⟩
  · norm_num [frequency,click,not_lt.mpr (le_of_lt s₁),not_lt.mpr (le_of_lt s₂)]
  norm_num [frequency,click,t₁,t₂]

theorem minimax (predict : Q → ℝ → ℝ) :
    ∃ U V : Set ℝ, ∃ F : Family Twin.D U Bool, ∃ L : Family Twin.D V Bool,
      startState F = startState L ∧
      ∀ᶠ t in 𝓝[≠] (0:ℝ), t ∈ U ∩ V ∧
        1/2 ≤ max |predict (startState F) t-frequency F t|
          |predict (startState L) t-frequency L t| := by
  obtain ⟨U,V,F,L,_,e,_,_,_,w⟩ := gap
  refine ⟨U,V,F,L,e,?_⟩
  filter_upwards [w] with t m
  refine ⟨m.1,?_⟩
  rw [m.2.1,m.2.2,e,sub_zero,le_max_iff]
  by_cases h : 1/2 ≤ predict (startState L) t
  · exact Or.inl (h.trans (le_abs_self _))
  exact Or.inr (le_trans (by linarith) (neg_le_abs _))

end SymmetryOrder.Reaction.Cell.Ensemble
