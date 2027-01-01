import Unified.FiniteExcitation

/-! Failure of unitary implementation from a tail of commuting probes.
This argument does not invoke a Fock implementability criterion. -/
noncomputable section
namespace Unified.Coherent
open Slab Filter Set
open scoped ComplexInnerProductSpace

variable {I H : Type*} {d : I → ℝ} [NormedAddCommGroup H] [InnerProductSpace ℂ H]
  (G : Family d H)

theorem uniform_bound (u : Phase I) (v y : H) :
    ‖⟪v,G.W u v⟫ - ⟪y,G.W u y⟫‖ ≤ ‖v-y‖*(‖v‖+‖y‖) := by
  have e : ⟪v,G.W u v⟫ - ⟪y,G.W u y⟫ =
      ⟪v-y,G.W u v⟫ + ⟪y,G.W u (v-y)⟫ := by
    rw [inner_sub_left,map_sub,inner_sub_right]
    ring
  rw [e]
  exact (norm_add_le _ _).trans ((add_le_add (norm_inner_le_norm _ _)
    (norm_inner_le_norm _ _)).trans_eq (by rw [Weyl_norm,Weyl_norm]; ring))

theorem tail_frequent (hd : ∀ i, 0 < d i) (b : ℝ) (v : H) (z : ℂ)
    (all : ∃ᶠ i in cofinite, ⟪v,G.W (kick d b i) v⟫ = z) :
    z = gauss b * ⟪v,v⟫ := by
  let A := {y : H | ‖z - gauss b * ⟪y,y⟫‖ ≤ ‖v-y‖*(‖v‖+‖y‖)}
  have closed : IsClosed A := isClosed_le (by fun_prop) (by fun_prop)
  have sub : (finiteVectors G : Set H) ⊆ A := by
    intro y hy
    obtain ⟨i,hi,he⟩ := (all.and_eventually (finite_coeff G hd b hy hy)).exists
    have h := uniform_bound G (kick d b i) v y
    rw [hi,he] at h
    exact h
  have last : ‖z - gauss b * ⟪v,v⟫‖ ≤ ‖v-v‖*(‖v‖+‖v‖) :=
    closure_minimal sub closed (G.total v)
  simpa [sub_eq_zero] using last

theorem gauss_diff {b : ℝ} (hb : 1 < b) : gauss 1 ≠ gauss b := by
  intro h
  have e := congrArg Complex.re h
  rw [gauss,gauss,Complex.exp_ofReal_re,Complex.exp_ofReal_re,Real.exp_eq_exp] at e
  nlinarith

theorem no_intertwiner (hd : ∀ i, 0 < d i) {b : ℝ} (hb : 1 < b) :
    ¬∃ U : H →ₗᵢ[ℂ] H, ∃ᶠ i in cofinite,
      G.W (kick d b i) (U (G.ket 0)) = U (G.W (kick d 1 i) (G.ket 0)) := by
  rintro ⟨U,h⟩
  have e : ∃ᶠ i in cofinite, ⟪U (G.ket 0),G.W (kick d b i) (U (G.ket 0))⟫ = gauss 1 := by
    refine h.mono fun i hi => ?_
    rw [hi,U.inner_map_map,vacuum,amplitude,kick_size hd,gauss]
  have eq := tail_frequent G hd b (U (G.ket 0)) (gauss 1) e
  rw [U.inner_map_map,G.overlap,diagonal,mul_one] at eq
  exact gauss_diff hb eq

theorem no_spatial_unitary (hd : ∀ i, 0 < d i) {b : ℝ} (hb : 1 < b)
    (T : Phase I → Phase I) (squeeze : ∃ᶠ i in cofinite, T (kick d 1 i) = kick d b i) :
    ¬∃ U : H ≃ₗᵢ[ℂ] H, ∀ v x, G.W (T x) (U v) = U (G.W x v) := by
  rintro ⟨U,h⟩
  apply no_intertwiner G hd hb
  refine ⟨U.toLinearIsometry,squeeze.mono fun i hi => ?_⟩
  rw [← hi]
  exact h _ _

end Unified.Coherent
