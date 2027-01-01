import Unified.KnownBound
import Unified.FiniteCertificate
import Unified.ExactSampling

/-! Label transport for schedules. Only spectral multiplicities,
positivity and the real-linear dynamics are intrinsic. -/
noncomputable section
namespace Unified.Incidence

open Set Filter Topology Metric MeasureTheory Module
open scoped ENNReal ContDiff

variable {P E : Type} [NormedAddCommGroup P] [NormedSpace ℝ P]
  [NormedAddCommGroup E] [NormedSpace ℝ E]

open Matrix SymmetryOrderLaw Contact
open scoped ComplexOrder Matrix.Norms.Operator

variable {I : Type} [Fintype I] [DecidableEq I]

variable {J : Type} [Fintype J]

variable {D : Type} [Fintype D] [DecidableEq D] {L : End ℝ (Mat I)}
  {A : ℝ → Mat I} {t : J → ℝ}

def Preserves (e : Mat I ≃ₗ[ℝ] Mat D) : Prop :=
  (∀ X, State (e X) ↔ State X) ∧ ∀ X (n : ℕ), ((e X)^n).trace = (X^n).trace

variable {e : Mat I ≃ₗ[ℝ] Mat D}

theorem Preserves.read (h : Preserves e) (q : D ≃ I)
    {X : Mat I} {c : ℝ} (r : Reading X c) : Reading (e X) c := by
  have u := r.choose
  have v := (h.1 _).mpr u
  have p (n : ℕ) :
      ∑ i, v.1.1.eigenvalues i ^ n = ∑ i, u.1.1.eigenvalues (q i) ^ n := by
    rw [q.sum_comp (fun j => u.1.1.eigenvalues j ^ n),← trace_moment v.1.1,
      ← trace_moment u.1.1,h.2 X]
  apply (read_iff v _).mpr
  have z := (read_iff u _).mp r
  rw [natural] at z ⊢
  rw [Fintype.card_congr q]
  exact (all_statistics p (fun y => y * Real.log y)).trans
    ((q.sum_comp (fun j => u.1.1.eigenvalues j * Real.log (u.1.1.eigenvalues j))).trans z)

omit [DecidableEq I] [DecidableEq D] in
theorem dynamics_equiv (e : Mat I ≃ₗ[ℝ] Mat D) (d : Follows L A) :
    Follows (e.conj L) (e ∘ A) := by
  intro s
  rw [LinearEquiv.conj_apply,LinearMap.comp_apply,LinearMap.comp_apply]
  simp only [LinearEquiv.coe_coe,Function.comp_apply,LinearEquiv.symm_apply_apply]
  exact e.toLinearMap.toContinuousLinearMap.hasFDerivAt.comp_hasDerivAt _ (d s)

theorem Preserves.reflect (h : Preserves e) (r : Rigid (e ∘ A)) : Rigid A := by
  have v (s) := (h.1 _).mp (r.choose s)
  refine ⟨v,fun s u => ?_⟩
  apply same_multiplicity
  intro n
  have z := (FiniteTests.all_matches r u s).2 n
  simp only [Function.comp_apply,h.2] at z
  rw [← trace_moment (v s).1.1,← trace_moment (v u).1.1,z]

theorem indices (q : I ≃ D) :
    Preserves (Matrix.reindexAlgEquiv ℝ ℂ q).toLinearEquiv := by
  let e := Matrix.reindexAlgEquiv ℝ ℂ q
  have tr (X : Mat I) : (e X).trace = X.trace :=
    q.symm.sum_comp (fun i => X i i)
  constructor
  · intro X
    change State (e X) ↔ State X
    constructor
    · intro hx
      have p := hx.1.submatrix q
      have r : (e X).submatrix q q = X := by
        apply Matrix.ext
        intro i j
        change X (q.symm (q i)) (q.symm (q j)) = _
        rw [q.symm_apply_apply,q.symm_apply_apply]
      rw [r] at p
      exact ⟨p,by rw [← tr X]; exact hx.2⟩
    · exact fun hx => ⟨hx.1.submatrix q.symm,by rw [tr]; exact hx.2⟩
  · intro X n
    change ((e X)^n).trace = _
    rw [← map_pow,tr]

omit [Fintype J] in
theorem bad_transfer (q : I ≃ D) (h : t ∈ Bad I J) : t ∈ Bad D J := by
  obtain ⟨L,A,c,d,n,r⟩ := h
  exact ⟨_,_,c,dynamics_equiv _ d,mt (indices q).reflect n,fun j =>
    (indices q).read q.symm (r j)⟩

end Unified.Incidence
