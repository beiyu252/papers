import SymmetryOrder.Intrinsic.Outgoing
import SymmetryOrder.Intrinsic.RecoverCP
import SymmetryOrder.Intrinsic.Leak

noncomputable section

open scoped InnerProductSpace
open Finset

namespace SymmetryOrder.Intrinsic.Exchange.Packet

open Prediction Rate
open Directional.Axes (Six)

/-!
# A necessary and sufficient quantum isolation test for this class

A fixed isometric dilation with finite output register describes
each access time. The hypothesis about that register is tested on
pure inputs. It makes no reference to recovery, to information gains
or to an energy operator.
-/

variable {E I : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E]
    [CompleteSpace E] [Fintype I] (P : Packet I (Op E))

def Universal : Prop := ∀ p q : State (Op E), ∀ H c : Six ℝ,
  gain (observe (P.output p) (P.output q)) H c = (observe p q).I

def Orthogonal : Prop := ∀ u v : Ray E, ⟪(u:E),(v:E)⟫_ℂ = 0 →
    (observe (P.output (ray u)) (P.output (ray v))).I = 1/2

theorem gram : P.Silent ↔ Gram univ P.K := by
  refine ⟨fun h i _ j _ => P.spread h i j,?_⟩
  intro h i j
  obtain ⟨z,a⟩ := h i (mem_univ _) j (mem_univ _)
  refine ⟨z,fun u => ?_⟩
  rw [(scalar_iff _ _ _).mp a,value,mul_one]

theorem no_leak (h : P.Orthogonal) : P.Silent := by
  intro i j
  apply no_record
  intro u v e
  have d := P.penalty u v i j
  rw [h u v e] at d
  exact norm_eq_zero.mp (by nlinarith [sq_nonneg ‖⟪P.K i u,P.K j v⟫_ℂ‖])

theorem criterion : P.Silent ↔ P.Universal := by
  refine ⟨fun h => P.kept (P.gram.mp h),?_⟩
  intro h
  apply P.no_leak
  intro u v e
  exact (Intrinsic.sum _ 0 0).symm.trans ((h (ray u) (ray v) 0 0).trans (perfect u v e))

theorem diagnostic : P.Silent ↔ P.Orthogonal := by
  refine ⟨?_,P.no_leak⟩
  intro h u v e
  exact (P.conservation (P.gram.mp h) _ _).trans (perfect u v e)

theorem loss_witness (h : ¬ P.Silent) :
    ∃ (u v : Ray E) (i j : I), ⟪(u:E),(v:E)⟫_ℂ = 0 ∧ 0 < ‖⟪P.K i u,P.K j v⟫_ℂ‖ ∧
    (observe (P.output (ray u)) (P.output (ray v))).I ≤
      (observe (ray u) (ray v)).I - ‖⟪P.K i u,P.K j v⟫_ℂ‖^2/2 := by
  have a : ¬ ∀ i j, Cross (P.K i) (P.K j) := fun g => h fun i j => no_record (g i j)
  unfold Cross at a
  push Not at a
  obtain ⟨i,j,u,v,e,b⟩ := a
  refine ⟨u,v,i,j,e,norm_pos_iff.mpr b,?_⟩
  rw [perfect u v e]
  linarith [P.penalty u v i j]

end SymmetryOrder.Intrinsic.Exchange.Packet
