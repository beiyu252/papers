import Unified.FiniteTranslates

/-!
An elementary form of the simultaneous phase approximation theorem.
Integral coordinates of the original frequencies give finitely many
circle directions. Constancy on the translated circles suffices.
-/
noncomputable section
namespace Unified.Phases

open Finset ProductParameter

variable {J : Type} [Fintype J] {ω : J → ℝ} {k : J → ℤ}

theorem reaches (hk : Perp ω k) (b : ℝ) : direction k b ∈ joint ω := by
  by_contra hn
  let F (z : J → ℂ) := peak (z * direction k (-b))
  have fc : Continuous F := (peak_cont J).comp (continuous_id.mul continuous_const)
  obtain ⟨x,hx,mx⟩ := (joint_compact ω).exists_isMaxOn ⟨_,one_mem ω⟩ fc.continuousOn
  have norm (i) : ‖(x * direction k (-b)) i‖ = 1 := by
    rw [Pi.mul_apply,norm_mul,joint_norm hx,one_mul]
    exact angle_norm _
  have diff : x * direction k (-b) ≠ 1 := by
    intro e
    have eq : x = direction k b := by
      have pair : direction k (-b) * direction k b = 1 := by
        rw [direction,direction,← orbit_add,neg_add_cancel,orbit_zero]
      rw [← one_mul (direction k b),← e,mul_assoc,pair,mul_one]
    exact hn (eq ▸ hx)
  exact impossible hk (peak_pos norm) (peak_lt norm diff) (-b)
    (fun t => mx (orbit_mem ω t))

theorem product_form (ω : J → ℝ) :
    ∃ (d : ℕ) (r : Fin d → ℝ) (k : Fin d → J → ℤ),
      (∀ i, Perp ω (k i)) ∧
      ∀ t, orbit ω t = ∏ i, direction (k i) (r i * t) := by
  obtain ⟨d,r,k,eq,hk⟩ := decompose ω
  refine ⟨d,r,k,hk,fun t => ?_⟩
  funext j
  simp only [orbit,direction,Finset.prod_apply,angle]
  rw [eq j,sum_mul,Complex.ofReal_sum,sum_mul,Complex.exp_sum]
  apply prod_congr rfl
  intro i _
  rw [zsmul_eq_mul,mul_assoc]

theorem transfer {α : Type} (H : (J → ℂ) → α)
    (hc : ∀ k : J → ℤ, Perp ω k → ∀ z ∈ joint ω, ∀ s, H (z * direction k s) = H z)
    (t : ℝ) : H (orbit ω t) = H 1 := by
  obtain ⟨d,r,k,hk,e⟩ := product_form ω
  let y (i) := direction (k i) (r i * t)
  have step (s : Finset (Fin d)) : (∏ i ∈ s, y i) ∈ joint ω ∧ H (∏ i ∈ s, y i) = H 1 := by
    induction s using Finset.induction_on with
    | empty => rw [prod_empty]; exact ⟨one_mem _,rfl⟩
    | @insert i s hi ih =>
      rw [prod_insert hi,mul_comm]
      exact ⟨joint_mul ih.1 (reaches (hk i) _),(hc _ (hk i) _ ih.1 _).trans ih.2⟩
  rw [e]
  exact (step univ).2

end Unified.Phases
