import Unified.PurityReturn

/-! Calibrations can be chosen from an arbitrarily small contraction of
the state body. Full span of the indefinitely reachable part is an
intrinsic condition and one needs at most d squared probes. -/
noncomputable section
namespace Unified.Prehistory
open Set Matrix SymmetryOrderLaw
open scoped ComplexOrder Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I] {F : Mat I →L[ℂ] Mat I}

theorem span_hermitian {X : Mat I} (hx : X.IsHermitian) :
    X ∈ Submodule.span ℂ (states I) := by
  let V : Mat I := hx.eigenvectorUnitary
  have hv : Vᴴ*V=1 := hx.eigenvectorUnitary.property.1
  have h : (∑ j, hx.eigenvalues j • ray V j) = X :=
    (frame_mix V _).trans hx.spectral_theorem.symm
  rw [← h]
  exact Submodule.sum_mem _ fun j _ =>
    Submodule.smul_of_tower_mem _ _ (Submodule.subset_span (frame_state hv j))

theorem state_span (I : Type) [Fintype I] [DecidableEq I] :
    Submodule.span ℂ (states I) = ⊤ := by
  apply Submodule.eq_top_iff'.mpr
  intro X
  let D := Submodule.span ℂ (states I)
  have hx := span_hermitian (Matrix.isHermitian_add_transpose_self X)
  have hi := span_hermitian (Matrix.isHermitian_add_transpose_self (Complex.I • X))
  have eq : (2:ℂ)⁻¹ • ((X+Xᴴ) - Complex.I • (Complex.I • X + (Complex.I • X)ᴴ)) = X := by
    rw [conjTranspose_smul,Complex.star_def,Complex.conj_I,smul_add,smul_smul,smul_smul,
      mul_neg,Complex.I_mul_I,neg_neg,one_smul,neg_one_smul]
    rw [add_sub_add_right_eq_sub,sub_neg_eq_add,← two_smul ℂ,inv_smul_smul₀ (by norm_num)]
  exact eq ▸ D.smul_mem (2:ℂ)⁻¹ (D.sub_mem hx (D.smul_mem Complex.I hi))

theorem dilute_span {B : Mat I} (hb : State B) {r : ℝ} (hr : 0 < r) :
    Submodule.span ℂ ((fun x => (1-r) • B + r • x) '' states I) = ⊤ := by
  let S := (fun x => (1-r) • B + r • x) '' states I
  have first : B ∈ S := ⟨B,hb,by dsimp only; rw [← add_smul,sub_add_cancel,one_smul]⟩
  rw [eq_top_iff,← state_span I]
  apply Submodule.span_le.mpr
  intro x hx
  have hx' := Submodule.subset_span (R := ℂ) (mem_image_of_mem
    (fun x => (1-r) • B + r • x) hx)
  have h := (Submodule.span ℂ S).sub_mem hx'
    ((Submodule.span ℂ S).smul_of_tower_mem (1-r) (Submodule.subset_span first))
  rw [add_sub_cancel_left] at h
  simpa only [inv_smul_smul₀ hr.ne'] using (Submodule.span ℂ S).smul_of_tower_mem r⁻¹ h

omit [DecidableEq I] in
theorem extract_basis {K : Set (Mat I)} (span : Submodule.span ℂ K = ⊤) :
    ∃ b : Module.Basis (Fin (Fintype.card I ^ 2)) ℂ (Mat I), ∀ i, b i ∈ K := by
  obtain ⟨s,sub,eq,ind⟩ := exists_linearIndependent ℂ K
  let b : Module.Basis s ℂ (Mat I) := Module.Basis.mk ind (by
    rw [Subtype.range_coe,eq,span])
  have dim : Module.finrank ℂ (Mat I) = Fintype.card I ^ 2 := by
    rw [Module.finrank_matrix,Module.finrank_self,mul_one,pow_two]
  let e := (b.indexEquiv (Module.finBasis ℂ (Mat I))).trans (finCongr dim)
  exact ⟨b.reindex e,fun i => by
    rw [Module.Basis.reindex_apply]
    dsimp only [b]
    rw [Module.Basis.mk_apply]
    exact sub (e.symm i).property⟩

def core (F : Mat I →L[ℂ] Mat I) : Set (Mat I) :=
  {x | ∀ n : ℕ, x ∈ closure ((F ^ n) '' states I)}

def FullCore (F : Mat I →L[ℂ] Mat I) := Submodule.span ℂ (core F) = ⊤

omit [DecidableEq I] in
theorem core_basis : FullCore F ↔
    ∃ b : Module.Basis (Fin (Fintype.card I ^ 2)) ℂ (Mat I), Deep F (states I) b := by
  constructor
  · exact fun s => extract_basis s
  · rintro ⟨b,h⟩
    rw [FullCore,eq_top_iff,← b.span_eq]
    exact Submodule.span_mono (Set.range_subset_iff.mpr fun j => h j)

theorem onto_core (onto : states I ⊆ F '' states I) : FullCore F := by
  rw [FullCore,eq_top_iff,← state_span I]
  exact Submodule.span_mono fun x hx n => onto_deep (p := fun _ : Unit => x)
    (fun _ => hx) onto () n

theorem core_inverse (step : MapsTo F (states I) (states I)) (h : FullCore F) :
    ∃ C : Mat I →L[ℂ] Mat I, MapsTo C (states I) (states I) ∧
      Function.LeftInverse C F ∧ Function.RightInverse C F ∧
      ∃ r : ℕ → ℕ, Filter.Tendsto (fun j => F^(r j)) Filter.atTop (nhds C) := by
  obtain ⟨b,hb⟩ := core_basis.mp h
  exact reverse_step state_compact step b.span_eq hb

end Unified.Prehistory
