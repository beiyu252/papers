import Unified.ObservationHits

/-! A globally physical orbit and a globally rigid orbit. At each
sample their matrices and velocities coincide. Their generators may
differ. The first orbit alone passes both sample tests. -/
noncomputable section
namespace Unified.Sampling

open Set Filter Topology Matrix SymmetryOrderLaw Contact
open scoped ComplexOrder Matrix.Norms.Operator

variable {N : Type}

variable [Fintype N] [DecidableEq N] {x : ℝ → N → ℂ}
  {D : (N → ℂ) →ₗ[ℝ] (N → ℂ)} {f : (N → ℂ) →ₗ[ℝ] ℂ} {s t : ℝ}

theorem distinct (hx : ∀ t i, ‖x t i‖ = 1)
    (hz : f (x s) = 0) (hn : f (x t) ≠ 0) : ¬ Rigid (path x f) := by
  rintro ⟨v,h⟩
  have e := necessary (v := v s) (u := v t) (z := attach f (x s)) (w := attach f (x t))
    (h s t)
  rw [Fintype.sum_option,Fintype.sum_option] at e
  change ‖f (x s)‖ ^ 2 + ∑ i, ‖x s i‖ ^ 2 =
    ‖f (x t)‖ ^ 2 + ∑ i, ‖x t i‖ ^ 2 at e
  simp only [hx,hz,norm_zero,ne_eq,OfNat.ofNat_ne_zero,not_false_eq_true,zero_pow] at e
  exact (pow_ne_zero 2 (norm_ne_zero_iff.mpr hn)) (add_right_cancel e).symm

def Witness (I : Type) [Fintype I] [DecidableEq I] (S : Set ℝ) : Prop :=
  ∃ (L M : Mat I →ₗ[ℝ] Mat I) (A B : ℝ → Mat I) (c : ℝ),
    Follows L A ∧ Follows M B ∧ (∀ t, State (A t) ∧ (A t).PosDef) ∧
    Rigid B ∧ ¬ Rigid A ∧
    ∀ t ∈ S, A t = B t ∧ deriv A t = deriv B t ∧
      Reading (A t) c ∧ Stationary L (A t)

theorem witness {S : Set ℝ} (hd : ∀ t, HasDerivAt x (D (x t)) t)
    (hx : ∀ t i, ‖x t i‖ = 1) (hf : ∀ t, ‖f (x t)‖ ≤ 1)
    (hits : ∀ u ∈ S, f (x u) = 0 ∧ HasDerivAt (fun v => f (x v)) 0 u)
    (hz : f (x s) = 0) (hn : f (x t) ≠ 0) : Witness (Space N) S := by
  have r := reference hx
  have d := dynamics hd f
  have m := dynamics hd 0
  refine ⟨_,_,_,_,entropyRead _ (r.choose 0),d,m,definite hx hf,r,distinct hx hz hn,?_⟩
  intro u hu
  obtain ⟨e,g⟩ := hits u hu
  have eq : path x f u = path x 0 u := congrArg pack (at_zero e)
  refine ⟨eq,?_,?_,tangency hd hx e g⟩
  · rw [(d u).deriv,(m u).deriv,equal_velocity hd g]
  · rw [eq]
    exact constant_of_rigid r 0 u

end Unified.Sampling
