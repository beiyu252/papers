import Unified.SignalOrbit

/-! The amplitude changes a trace-zero diagonal pair. An isotropic
background, chosen once, keeps the entire orbit full rank. -/
noncomputable section
namespace Unified.Lower

open Set Filter Topology Matrix SymmetryOrderLaw Contact Module Incidence
open scoped Matrix.Norms.Operator ComplexOrder

variable {I : Type} [Fintype I] [DecidableEq I]

variable {a b : I} {X : Mat I} {C w t z : ℝ}

variable [Nonempty I]

omit [DecidableEq I] in
theorem weight_pos (h : 0 < C) : 0 < weight I C := by
  unfold weight
  have hn : 0 < Fintype.card I := Fintype.card_pos
  positivity

theorem normalized (h : ∀ i, X i i = 0) (p : 0 < C) (a b : I) (t z : ℝ) :
    (sampleState a b X C t z).trace.re = 1 := by
  have tr : (spin t X).trace = 0 := by simp [trace,spin_diag,h]
  have nz : (Fintype.card I : ℝ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  simp only [sampleState,base,trace_smul,trace_add,contrast_trace,tr,smul_zero,add_zero,
    trace_one,Complex.smul_re,smul_eq_mul,Complex.natCast_re,weight]
  exact inv_mul_cancel₀ (mul_ne_zero p.ne' nz)

theorem safe (h : X.IsHermitian) (diag : ∀ i, X i i = 0) (w : ℝ) (a b : I) :
    ∃ C : ℝ, 0 < C ∧ (∀ t, State (reference X C t)) ∧
      ∀ t, State (orbit a b X C w t) ∧ (orbit a b X C w t).PosDef := by
  obtain ⟨r,pr,hr⟩ := shifted_spin h
  obtain ⟨K,pK,hK⟩ := amplitude_bound X w
  let C := 1 + r + K
  have p : 0 < C := by unfold C; positivity
  have good (t z : ℝ) (q : |z| ≤ K) :
      State (sampleState a b X C t z) ∧ (sampleState a b X C t z).PosDef := by
    have e : (1 : Mat I) + (r • (1 : Mat I) + spin t X) +
        (K • (1 : Mat I) + z • contrast a b) = base X C t + z • contrast a b := by
      rw [base,show C = 1+r+K from rfl,add_smul,add_smul,one_smul]
      abel
    have u := (PosDef.one.add_posSemidef (hr t)).add_posSemidef (contrast_shift a b pK q)
    rw [e] at u
    have v : (sampleState a b X C t z).PosDef := u.smul (weight_pos p)
    exact ⟨⟨v.posSemidef,normalized diag p _ _ _ _⟩,v⟩
  refine ⟨C,p,?_,fun t => good t _ (hK t)⟩
  intro t
  have v := (good t 0 (by rwa [abs_zero])).1
  rwa [sampleState,zero_smul,add_zero] at v

omit [Nonempty I] in
theorem reference_rigid (v : ∀ t, State (reference X C t)) : Rigid (reference X C) := by
  have e : (fun t => spin t (weight I C • (C • (1 : Mat I) + X))) = reference X C := by
    funext t
    rw [map_smul,map_add,map_smul,spin_one]
    rfl
  rw [← e] at v ⊢
  exact rigid_spin v

end Unified.Lower
