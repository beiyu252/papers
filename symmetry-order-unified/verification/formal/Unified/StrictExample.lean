import Unified.Rotation

/-! All hypotheses and all conclusions of the example. -/
noncomputable section
namespace Unified.Rays
open Finset Matrix SymmetryOrderLaw
open Limits Settings
open SymmetryOrder.Kraus (mixed)
open scoped ComplexOrder Matrix.Norms.Operator ContDiff

theorem rays_regular {I : Type} [Fintype I] [DecidableEq I] [Nonempty I]
    {γ : ℝ → Mat I} (h : regularPath γ) : regularFamily (family γ) := by
  rintro _ ⟨r,hr,rfl⟩
  have hr' := interior hr
  refine ⟨fun t => blend_state (h.1 t) hr',fun t => ?_,?_,fun t => congrArg
    (fun x => blend x r) (h.2.2.2 t)⟩
  · exact ((h.2.1 t).smul hr'.1).add_posSemidef
      ((white_state I).1.smul (sub_nonneg.mpr hr'.2))
  · exact (contDiff_const.smul h.2.2.1).add contDiff_const

theorem rays_conserve : Conserved (family rotate) predictionRead := by
  rintro _ ⟨r,hr,rfl⟩ s t _ _
  have h (u : ℝ) : predictionRead _ (blend_state (rotation_regular.1 u) (interior hr)) =
      gain (dilute p r) (1/2) := by
    apply (mixed_readouts (rotation_regular.1 u) (interior hr)).1.trans
    exact spectral_sum (X:=⟨_,rotation_regular.1 u⟩) (rotation_spectrum u)
      (fun x => atom (weight (Fin 3)) (1/2) (r*x+(1-r)*weight (Fin 3)))
  exact (h s).trans (h t).symm

theorem strict_example :
    let Γ := family rotate
    regularFamily Γ ∧ rotate ∈ Γ ∧ rotate 0 ≠ rotate (Real.pi/2) ∧
    twoTimeMix Γ ∧ nearWhite Γ ∧ ¬Convex ℝ Γ ∧ ¬visits Γ ∧
    (∀ r ∈ Set.Ioo (0:ℝ) 1, ¬one_step Γ r) ∧
    Conserved Γ predictionRead ∧ Conserved Γ entropyRead ∧ familyIso Γ := by
  have reg := rays_regular rotation_regular
  have a := two_time rotation_regular.1
  have b := near rotation_regular.1
  have both := approximate (fun γ m => (reg γ m).1) a b
  have iso := both.1.mp rays_conserve
  exact ⟨reg,contains _,changes,a,b,not_convex (nonwhite 0),avoids nonwhite,
    fun _ => no_step (nonwhite 0),rays_conserve,both.2.mpr iso,iso⟩

end Unified.Rays
