import SymmetryOrder.Reaction.SpectrumLaw

noncomputable section

open Set Real Topology Filter

namespace SymmetryOrder.Reaction.Spectrum

open Closed Directional.Berger

/-!
# Deriving the spatial equation on moving arcs

The virtual pressure is obtained at fixed quantum state. Only
where the speed is nonzero can it be checked by differentiating
the normal constraint without a separate spatial field equation.
-/

set_option maxHeartbeats 750000 in
theorem tensor_value {a : ℝ} (h : 0 < a) (v b : ℝ) :
    let w := -(1+v^2+2*a*b)/a^2
    atJet a v b = Directional.Berger.diagonal (3*(1+v^2)/a^2) w w := by
  dsimp only
  funext i j
  cases i <;> cases j <;> simp only [atJet,tensor,Directional.Berger.diagonal] <;>
    try (field_simp; ring)

namespace Path

variable {J : Set ℝ} {g : ℝ → ℝ} (P : Path g J) {t b : ℝ}

theorem reduced (ht : t ∈ J) (d : DifferentiableAt ℝ g (P.a t))
    (acc : HasDerivAt P.v b t) (m : P.v t ≠ 0) :
    3*(1+(P.v t)^2+2*P.a t*b) = deriv g (P.a t)*(3+(P.r t).2.2) := by
  have e : (fun s => 3*P.a s*(1+(P.v s)^2)) =ᶠ[𝓝 t]
      (fun s => g (P.a s)*(3+(P.r t).2.2)) := by
    filter_upwards [P.op.mem_nhds ht] with s hs
    rw [P.balance hs,← P.recover ht hs 0 1 0,P.recover ht ht]
  have h := ((P.kin t ht).const_mul 3).mul ((acc.pow 2).const_add 1)
  have k := (d.hasDerivAt.comp t (P.kin t ht)).mul_const (3+(P.r t).2.2)
  have z := h.unique (k.congr_of_eventuallyEq e)
  simp only [Pi.pow_apply] at z
  apply mul_right_cancel₀ m
  linear_combination z

theorem einstein (ht : t ∈ J) (d : DifferentiableAt ℝ g (P.a t))
    (acc : HasDerivAt P.v b t) (m : P.v t ≠ 0) :
    let ρ := (density g (P.a t)).mean (P.r t)
    let p := (stress g (P.a t)).mean (P.r t)
    atJet (P.a t) (P.v t) b = Directional.Berger.diagonal ρ p p := by
  have v := P.reduced ht d acc m
  have s := P.size t ht
  dsimp only
  rw [tensor_value s, P.normal t ht,(values _ _ _).2.1,← v]
  have w : -(1+(P.v t)^2+2*P.a t*b)/(P.a t)^2 =
      -(3*(1+(P.v t)^2+2*P.a t*b))/(3*(P.a t)^2) := by
    field_simp
  rw [w]

end Path

end SymmetryOrder.Reaction.Spectrum
