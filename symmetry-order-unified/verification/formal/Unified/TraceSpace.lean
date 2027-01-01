import Unified.HermitianSpace

/-! Coordinates relative to the mixed state. No condition on the
action of the original generator outside the observed orbit. -/
noncomputable section
namespace Unified.Incidence

open Set Filter Topology Metric MeasureTheory Module
open scoped ENNReal ContDiff

variable {P E : Type} [NormedAddCommGroup P] [NormedSpace ℝ P]
  [NormedAddCommGroup E] [NormedSpace ℝ E]

open Matrix SymmetryOrderLaw Contact
open scoped Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I]

open SymmetryOrder.Kraus (mixed)

def trH (I : Type) [Fintype I] [DecidableEq I] : Herm I →ₗ[ℝ] ℝ :=
  (realTrace I).toLinearMap.comp (Herm I).subtype

abbrev Tangent (I : Type) [Fintype I] [DecidableEq I] := LinearMap.ker (trH I)

def embed (I : Type) [Fintype I] [DecidableEq I] : Tangent I →ₗ[ℝ] Mat I :=
  (Herm I).subtype.comp (Tangent I).subtype

variable [Nonempty I]

def omegaH (I : Type) [Fintype I] [DecidableEq I] [Nonempty I] : Herm I :=
  ⟨mixed I,(white_state I).1.1⟩

theorem trH_omega : trH I (omegaH I) = 1 := (white_state I).2

theorem tangent_dimension : finrank ℝ (Tangent I) + 1 = Fintype.card I ^ 2 := by
  have h := (trH I).finrank_range_add_finrank_ker
  have r : LinearMap.range (trH I) = ⊤ := by
    apply LinearMap.range_eq_top.mpr
    intro a
    exact ⟨a • omegaH I,by rw [map_smul,trH_omega,smul_eq_mul,mul_one]⟩
  rw [r,finrank_top,finrank_self,herm_dimension,add_comm] at h
  exact h

def center (I : Type) [Fintype I] [DecidableEq I] [Nonempty I] : Mat I →ₗ[ℝ] Tangent I :=
  let f : Herm I →ₗ[ℝ] Herm I :=
    LinearMap.id - (trH I).smulRight (omegaH I)
  let q : Herm I →ₗ[ℝ] Tangent I := LinearMap.codRestrict (Tangent I) f (by
    intro x
    change trH I (x - trH I x • omegaH I) = 0
    rw [map_sub,map_smul,trH_omega,smul_eq_mul,mul_one,sub_self])
  q.comp (hermPart I)

theorem centered {X : Mat I} (h : X.IsHermitian) (z : X.trace.re = 1) :
    embed I (center I X) = X - mixed I := by
  have e : trH I (hermPart I X) = 1 := by
    change (hermPart I X).val.trace.re = 1
    rwa [hermPart_eq h]
  change (hermPart I X).val - trH I (hermPart I X) • mixed I = _
  rw [e,one_smul,hermPart_eq h]

def AffineState (A : ℝ → Mat I) : Prop :=
  ∀ t, (A t).IsHermitian ∧ (A t).trace.re = 1

theorem tangent_velocity {A : ℝ → Mat I} {L : End ℝ (Mat I)}
    (d : Follows L A) (ha : AffineState A) (t : ℝ) :
    embed I (center I (L (A t))) = L (A t) := by
  let q := (embed I).comp (center I)
  have h := q.toContinuousLinearMap.hasFDerivAt.comp_hasDerivAt t (d t)
  have e : q.toContinuousLinearMap ∘ A = fun t => A t - mixed I :=
    funext fun s => centered (ha s).1 (ha s).2
  rw [e] at h
  exact h.unique ((d t).sub_const _)

end Unified.Incidence
