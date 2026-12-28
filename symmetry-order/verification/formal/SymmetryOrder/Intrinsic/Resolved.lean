import SymmetryOrder.Intrinsic.CompleteSpan
import SymmetryOrder.Intrinsic.Compression
import SymmetryOrder.Intrinsic.Ports

noncomputable section

open scoped InnerProductSpace

namespace SymmetryOrder.Intrinsic.Exchange.Dilation

open Prediction Rate
open Directional.Axes (Six)

/-!
# Equality and its converse for an arbitrarily large outgoing register

The test is silence of the one-port and two-port intensities on
the accessible family of arms. The arms jointly resolve vectors.
No error-correction condition is assumed.
-/

variable {I E Z : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
    [CompleteSpace E] [NormedAddCommGroup Z] [InnerProductSpace ℂ Z] [CompleteSpace Z]
    (P : Dilation I E Z)

def Universal : Prop := ∀ p q : State (Op E), ∀ H c : Six ℝ,
    gain (observe (P.output p) (P.output q)) H c = (observe p q).I

theorem moments (h : Tests P.K) (x : selfAdjoint (Op E)) :
    ∃ y : selfAdjoint (Op E), P.view y = x ∧ P.view ((y:Op E)*y) = (x:Op E)*x := by
  obtain ⟨y,e⟩ := Span.implement P.K ((tests_iff P.K).mp h) x
  refine ⟨y,P.inverse e,P.inverse fun i u => ?_⟩
  change (y:Op E) ((y:Op E) (P.K i u)) = _
  rw [e,e]
  rfl

theorem identifies (h : Tests P.K) (p q : State (Op E))
    (eq : ∀ y : selfAdjoint (Op E), (P.output p).ev y = (P.output q).ev y)
    (x : selfAdjoint (Op E)) : p.ev x = q.ev x := by
  obtain ⟨y,e,_⟩ := P.moments h x
  rw [← e]
  exact eq y

theorem preserved (h : Tests P.K) (p q : State (Op E)) :
    (observe (P.output p) (P.output q)).I = (observe p q).I := by
  choose f hf using P.moments h
  have e : (State.trial p q).total ≤ (State.trial (P.output p) (P.output q)).total := by
    apply Trial.processing _ _ f
    · intro x
      change (p.ev (P.view (f x))-q.ev (P.view (f x)))/2 = (p.ev x-q.ev x)/2
      rw [(hf x).1]
    intro x
    change (p.ev (P.view ((f x:Op E)*f x)) + q.ev (P.view ((f x:Op E)*f x)))/2 ≤
      (p.ev ((x:Op E)*x) + q.ev ((x:Op E)*x))/2
    rw [(hf x).2]
  exact congrArg (fun r : ℝ => r/2) (le_antisymm (P.contracts p q) e)

theorem small (u : Ray E) (i : I) : ‖P.K i u‖ ≤ 1 :=
  (P.contract i _).trans_eq ((P.length u).trans u.property)

theorem branch (u : Ray E) (T : Op E) (i : I) :
    ‖T (P.K i u)‖^2 ≤ (P.output (ray u)).ev (star T*T) := by
  rw [P.squares]
  change ‖T (P.arm i (P.V u))‖^2 ≤ _
  rw [← P.acts]
  exact pow_le_pow_left₀ (norm_nonneg _) (P.contract i _) 2

theorem penalty (u v : Ray E) (i j : I) :
    (observe (P.output (ray u)) (P.output (ray v))).I ≤
      (1-‖⟪P.K i u,P.K j v⟫_ℂ‖^2)/2 := by
  change (State.trial (P.output (ray u)) (P.output (ray v))).total / 2 ≤ _
  apply div_le_div_of_nonneg_right _ (by norm_num : (0:ℝ) ≤ 2)
  apply Trial.sym_le
  intro T _
  have a := (bound _ _ (P.small u i) (P.small v j) T).trans
    (add_le_add (P.branch u _ i) (P.branch v _ j))
  linarith only [a,risk (P.output (ray u)) (P.output (ray v)) T]

theorem criterion : Tests P.K ↔ P.Universal := by
  refine ⟨fun h p q _ _ => (Intrinsic.sum _ _ _).trans (P.preserved h p q),?_⟩
  intro h
  apply (tests_iff _).mpr
  intro i j
  apply no_record
  intro u v e
  have a := P.penalty u v i j
  have b := (Intrinsic.sum _ 0 0).symm.trans ((h (ray u) (ray v) 0 0).trans (perfect u v e))
  rw [b] at a
  exact norm_eq_zero.mp (by nlinarith [sq_nonneg ‖⟪P.K i u,P.K j v⟫_ℂ‖])

end SymmetryOrder.Intrinsic.Exchange.Dilation
