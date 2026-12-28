import SymmetryOrder.Reaction.Cell
import Mathlib.Tactic.FunProp

noncomputable section

open Set Topology Filter

namespace SymmetryOrder.Reaction.Cell

/-!
# A smooth coupled field and a two-sided initial value problem
-/

private theorem regular_meter (P : Meter) : ContDiff ℝ 1 P.mean := by
  unfold Meter.mean inner3
  fun_prop

private theorem regular_spin (D : Coupling) :
    ContDiff ℝ 1 (fun x : Phase => turn (K D x.1).v x.2.2) := by
  simp only [turn,K,wedge,Prod.fst_add,Prod.snd_add,Prod.smul_fst,Prod.smul_snd,smul_eq_mul]
  fun_prop

private theorem regular_density (D : Coupling) :
    ContDiff ℝ 1 (fun x : Phase => density D x.1 x.2.2) := by
  simp only [density,invVol,expansion]
  have a := regular_meter D.first
  have b := regular_meter D.second
  have c := regular_meter D.third
  have d := regular_meter D.rest
  fun_prop

private theorem regular_pressure (D : Coupling) :
    ContDiff ℝ 1 (fun x : Phase => pressure D x.1 x.2.2) := by
  unfold pressure invVol
  have a := regular_meter D.first
  have b := regular_meter D.second
  have c := regular_meter D.third
  fun_prop

theorem regular (D : Coupling) : ContDiff ℝ 1 (field D) := by
  have y : ContDiff ℝ 1 (fun x : Phase => strain x.1 x.2.1) := by
    unfold strain
    fun_prop
  have u : ContDiff ℝ 1 (fun z : Tri × Tri × ℝ => accel z.1 z.2.1 z.2.2) := by
    unfold accel theta
    fun_prop
  have h : ContDiff ℝ 1 (fun x : Phase => x.2.1) := by fun_prop
  exact y.prodMk ((u.comp (h.prodMk
    ((regular_pressure D).prodMk (regular_density D)))).prodMk (regular_spin D))

variable {J : Set ℝ} {x y u v : ℝ → Phase} {D : Coupling}

theorem exists_local (D : Coupling) (z : Phase) (s : ℝ) :
    ∃ x : ℝ → Phase, x s = z ∧ ∃ ε > (0:ℝ),
      Flow.motion (Ioo (s-ε) (s+ε)) (field D) x 0 :=
  Flow.solve (regular D).contDiffAt s

theorem history (o : IsOpen J) (j : IsPreconnected J)
    (a : Flow.motion J (field D) x u) (b : Flow.motion J (field D) y v)
    (l : Flow.closed J u) (k : Flow.closed J v) {s : ℝ} (h : s ∈ J) (e : x s = y s) :
    EqOn x y J :=
  Flow.isolated (fun _ _ => (regular D).contDiffAt) o j a b l k h e

end SymmetryOrder.Reaction.Cell
