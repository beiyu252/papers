import Unified.ChordMinorant

/-! A bounded, nonconstant harmonic observation that vanishes
somewhere and fits the prescribed envelope throughout S. -/
noncomputable section
namespace Unified.Tolerance

open Set Filter Topology Matrix SymmetryOrderLaw Contact
open scoped Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I]
  {L : Mat I →ₗ[ℝ] Mat I} {A : ℝ → Mat I}
  {a c : ℝ} {f g ε : ℝ → ℝ} {J S : Set ℝ}


open Sampling Polynomial

theorem minorant (bd : Bornology.IsBounded S) (pos : ∀ t ∈ S, 0 ≤ ε t)
    (n : ¬ ∃ a, SmallAt S ε a) :
    ∃ p : ℂ[X], (∃ a, p.eval (unit a) = 0) ∧ (∃ b, p.eval (unit b) ≠ 0) ∧
      ∀ t ∈ S, ‖p.eval (unit t)‖ ≤ ε t := by
  obtain ⟨T,⟨a,ha⟩,N,fit⟩ := power_cover bd n
  obtain ⟨_,⟨b,rfl⟩,hb⟩ := unit_infinite.exists_notMem_finite (T.image unit).finite_toSet
  refine ⟨halfChord T ^ (N+1),⟨a,?_⟩,⟨b,?_⟩,fun t ht => ?_⟩
  · rw [eval_pow,(chord_zeros T a).mpr (Finset.mem_image_of_mem unit ha),zero_pow (by omega)]
  · rw [eval_pow]
    exact pow_ne_zero _ (mt (chord_zeros T b).mp hb)
  rw [eval_pow,norm_pow]
  obtain ⟨u,m,rfl|⟨k,hk,h⟩⟩ := fit t ht
  · rw [(chord_zeros T t).mpr (Finset.mem_image_of_mem unit m),norm_zero,zero_pow (by omega)]
    exact pos t ht
  have w := chord_factor m t
  exact (pow_le_pow_of_le_one (norm_nonneg _) (w.trans (chord_norm u t))
    (show k ≤ N+1 by omega)).trans
    ((pow_le_pow_left₀ (norm_nonneg _) (w.trans (chord_time u t)) k).trans h)

theorem small_clock (bd : Bornology.IsBounded S) (pos : ∀ t ∈ S, 0 ≤ ε t)
    (n : ¬ ∃ a, SmallAt S ε a) :
    ∃ m : ℕ, ∃ h : (Fin m → ℂ) →ₗ[ℝ] ℂ, (∀ t, ‖h (clock m t)‖ ≤ 1) ∧
      (∃ a, h (clock m a) = 0) ∧ (∃ b, h (clock m b) ≠ 0) ∧
      ∀ t ∈ S, ‖h (clock m t)‖ ≤ ε t := by
  obtain ⟨p,⟨a,ha⟩,⟨b,hb⟩,hit⟩ := minorant bd pos n
  refine ⟨_,observe p,observe_bound p,⟨a,?_⟩,⟨b,?_⟩,fun t ht => ?_⟩
  · rw [observe_eq,ha,zero_div]
  · rw [observe_eq]
    exact div_ne_zero hb (Complex.ofReal_ne_zero.mpr (normalizer_pos _).ne')
  rw [observe_eq,norm_div,Complex.norm_real,Real.norm_eq_abs,abs_of_pos (normalizer_pos p)]
  exact (div_le_self (norm_nonneg _) (le_add_of_nonneg_right
    (Finset.sum_nonneg fun _ _ => norm_nonneg _))).trans (hit t ht)

end Unified.Tolerance
