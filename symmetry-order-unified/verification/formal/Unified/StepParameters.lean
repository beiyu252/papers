import Unified.FiniteCertificate

/-! The sampling times are extracted independently of the initial
state. On a two-step grid the maps for both steps are extra unknowns. -/
noncomputable section
namespace Unified.FiniteTests

open Set SymmetryOrderLaw Matrix Contact Module
open scoped Matrix.Norms.Operator

variable {D : Type} [AddCommGroup D] [Module ℝ D] [FiniteDimensional ℝ D]
  {F : Type} [AddCommGroup F] [Module ℝ F] [FiniteDimensional ℝ F]

variable {I : Type} [Fintype I] [DecidableEq I]

open Window

abbrev transition (L : End ℝ (Mat I)) (s : ℝ) : End ℝ (Mat I) :=
  (NormedSpace.exp ℝ (s • LinearMap.toContinuousLinearMap L)).toLinearMap

theorem known (L : End ℝ (Mat I)) {S : Set ℝ} (hs : Accumulates S) {b : ℝ} (hb : b ∈ S) :
    ∃ T : Set ℝ, T.Finite ∧ T ⊆ S ∧ b ∈ T ∧ Certificate L b T := by
  let R (t : S) := (transition L t).comp
    (LinearMap.fst ℝ (Mat I) (End ℝ (Mat I)))
  obtain ⟨T,ft,sub,mem,ok⟩ := finite_selection hs hb
    (fun t => R t) (fun t => fixed (R t)) (LinearMap.snd ℝ _ _)
  refine ⟨T,ft,sub,mem,ok L ?_⟩
  intro A d
  exact ⟨(A 0,L),rfl,fun t => (congrFun (solution_eq_linearFlow d) t).symm⟩

theorem poly_iterate {u : D → F} (hu : Vector u) (g : D →ₗ[ℝ] End ℝ F) (n : ℕ) :
    Vector (fun x => (g x)^[n] (u x)) := by
  induction n with
  | zero => exact hu
  | succ n h =>
    simp only [Function.iterate_succ_apply']
    exact step h g

theorem shifted {A : ℝ → Mat I} {L : End ℝ (Mat I)} (d : Follows L A)
    (s h : ℝ) (n : ℕ) : (transition L h)^[n] (A s) = A (s + n*h) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [Function.iterate_succ_apply',ih,Nat.cast_succ,add_mul,one_mul,← add_assoc]
    let t := s + n*h
    have eq := unique_at (through_follows L t (A t)) d (through_initial L t (A t))
    have y := congrFun eq (t+h)
    rw [through,add_sub_cancel_left] at y
    exact y

abbrev Params (I : Type) := Mat I × (Fin 3 → End ℝ (Mat I))

omit [DecidableEq I] in
theorem finite_parameters : FiniteDimensional ℝ (Params I) := by
  letI hd : FiniteDimensional ℝ (End ℝ (Mat I)) := inferInstance
  letI hg : FiniteDimensional ℝ (Fin 3 → End ℝ (Mat I)) := inferInstance
  unfold Params
  infer_instance

attribute [local instance] finite_parameters

def start (I : Type) : Params I →ₗ[ℝ] Mat I := LinearMap.fst ℝ _ _

def generator (I : Type) : Params I →ₗ[ℝ] End ℝ (Mat I) :=
  (LinearMap.proj 0).comp (LinearMap.snd ℝ _ _)

def stepOne (I : Type) : Params I →ₗ[ℝ] End ℝ (Mat I) :=
  (LinearMap.proj 1).comp (LinearMap.snd ℝ _ _)

def stepTwo (I : Type) : Params I →ₗ[ℝ] End ℝ (Mat I) :=
  (LinearMap.proj 2).comp (LinearMap.snd ℝ _ _)

def sample (n m : ℕ) (x : Params I) : Mat I :=
  (stepTwo I x)^[m] ((stepOne I x)^[n] (start I x))

omit [DecidableEq I] in
theorem polynomial_sample (n m : ℕ) : Vector (sample (I := I) n m) :=
  poly_iterate (poly_iterate (fixed (start I)) (stepOne I) n) (stepTwo I) m

end Unified.FiniteTests
