import SymmetryOrderLaw.Complete
import SymmetryOrderLaw.Stability

/-!
Counterexample with an arbitrary finite auxiliary dimension. The actual
domain consists of all slices of complete, differentiable solutions of
the joint equation. The two endpoint inputs giving the sharp readout
bounds and the full-rank trajectory all belong to the same family.
-/

namespace SymmetryOrderLaw.Device

open Matrix Finset Real Ellipse
open scoped ComplexOrder Matrix.Norms.Operator

noncomputable section

variable {e : Type} [Fintype e] [DecidableEq e] [Nonempty e]
variable (W : Wiring (Fin 2) e) (V : ℝ → unitaryGroup e ℂ)

theorem joint_actual : joint W (blank e) ∈ complete W V :=
  plane_subset W V (joint_history W blank_state).2

theorem attained (c : ℝ) (hc : c^2 = 1) :
    ∃ R ∈ actual W V, 2 * reading (upper W) R - 1 = √(41/45)*c := by
  obtain ⟨γ,hg,_,_,h⟩ := sharp_bound W (V sampleTime) c hc
  exact ⟨γ 0, ⟨γ,plane_subset W V hg,rfl⟩, h⟩

theorem gain_strict :
    let a := joint_hermitian W (blank_full (e := e)).isHermitian
    let b := wired_hermitian W mixed_herm (blank_full (e := e)).isHermitian
    symmetricInfo b + orderedInfo (a 0) b < symmetricInfo b + orderedInfo (a 1) b := by
  let b := wired_hermitian W mixed_herm (blank_full (e := e)).isHermitian
  have h := joint_gain W blank_state W b b
    (joint_average W blank_full.isHermitian 0) (joint_average W blank_full.isHermitian 1)
  exact sub_pos.mp (h.symm ▸ sub_pos.mpr entropy_drop)

theorem no_minimum : ¬ MinimumApprox (actual W V) := by
  intro low
  have h := complete_data W V
  have a := joint_actual W V
  have m := law_from_full_rank h a
    ⟨_, h.inside _ a 0, wired_full W (physical_matrix 0) blank_full⟩ low
    (fun _ => wired_hermitian W mixed_herm blank_full.isHermitian)
    (joint_average W blank_full.isHermitian)
  exact (gain_strict W).ne (m.2 0 1)

/-- All the conclusions concern the state of the device, including its
ancillary degrees of freedom. The logical signal does not need to be an
individual physical tensor factor after the wiring is applied. -/
theorem whole_counterexample :
    let ρ := joint W (blank e)
    let a := joint_hermitian W (blank_full (e := e)).isHermitian
    let b := wired_hermitian W mixed_herm (blank_full (e := e)).isHermitian
    HistoryData (complete W V) (actual W V) ∧
    ρ ∈ complete W V ∧
    (∀ t, (ρ t).PosDef) ∧
    (∀ t, MomentMatch (ρ t) (wired W mixed (blank e))) ∧
    (∃ z ∈ levels (a (1/2)), block (a (1/2)) z = upper W ∧
      ∀ c ∈ levels (a (1/2)), c ≤ z) ∧
    (∀ R ∈ actual W V, 0 < reading (upper W) R ∧ reading (upper W) R < 1) ∧
    HasDerivAt (fun s => reading (upper W) (ρ s)) (π / (4 * √5)) (1/2) ∧
    (¬ BranchTest (fun s => reading (upper W) (ρ s)) (1/2)) ∧
    (¬ MinimumApprox (actual W V)) ∧
    symmetricInfo b + orderedInfo (a 0) b < symmetricInfo b + orderedInfo (a 1) b :=
  ⟨complete_data W V, joint_actual W V,
    fun t => wired_full W (physical_matrix t) blank_full,
    joint_average W blank_full.isHermitian, joint_upper W,
    fun _ h => (actual_bound W V h).2, joint_rate W blank_state,
    joint_fails W blank_state, no_minimum W V, gain_strict W⟩

end

end SymmetryOrderLaw.Device
