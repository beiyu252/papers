import SymmetryOrder.Reaction.Balance
import SymmetryOrder.Directional.View

noncomputable section

open Set MeasureTheory Real

namespace SymmetryOrder.Reaction

open Rate Intrinsic

/-!
# Transport between two possibly different experimental spaces

The new energy reading is tested against an independent comparator.
This equivalence also detects drift when an old reference is reused.
-/

variable {V W : Type*} [AddCommGroup V] [Module ℝ V] [AddCommGroup W] [Module ℝ W]

theorem bridge {P : Experiment V} {Q : Experiment W} (s t : Sample) (a l b u z d : ℝ)
    {k : ℝ} (hk : 0 ≤ k) {G : ℝ} {L : Bank} (tests : Tests L)
    {e : ℝ} (balance : pass L G k t.B e) (q : 0 < Q.I) :
    (send Q t k d).null (total P s a l b) G k e ↔
      total P s a l b = total Q t u z d := by
  rw [lock q t d hk tests balance,sum,sum]

theorem transport {P : Experiment V} {Q : Experiment W} (s t : Sample) (a l b u z d : ℝ)
    (h : 0 < P.I) {k : ℝ} (hk : 0 ≤ k) {G : ℝ} (hg : 0 < G)
    (so : total P s a l b = total Q t u z d) :
    let w := send Q t k d
    let i := total P s a l b
    w.read i G k = Intrinsic.density G k t.B ∧
    ∀ e, w.null i G k e ↔ e = w.read i G k := by
  rw [sum,sum] at so
  exact calibrated (so ▸ h) t d hk hg ((sum P s a l b).trans so)

theorem two_levels {P : Experiment V} {Q : Experiment W} {k G : ℝ}
    (h : 0 < P.I) (hk : 0 ≤ k) (hg : 0 < G) {s t : Sample}
    (eq : s.B = t.B) (b d : ℝ)
    (so : total P s k 1 b = total Q t k 1 d) :
    let i := total P s k 1 b
    (send P s k b).read i G k = (send Q t k d).read i G k := by
  dsimp only
  rw [(transport s t k 1 b k 1 d h hk hg so).1,eq.symm,sum,decoder h s b hk]

section Laws

open Prediction Prediction.Classical Directional

variable {Ω X I : Type*} [MeasurableSpace Ω] [MeasurableSpace X]
    [MeasurableSpace.CountablySeparated X] [StandardBorelSpace Ω]
    (M : View Ω X I) (p q : Measure Ω) [IsProbabilityMeasure p] [IsProbabilityMeasure q]

theorem index (i : I) :
    (M.instrument p q i).I = (observe (state p) (state q)).I :=
  (Axes.formula (M.instrument p q i) 0 0).2.2.symm.trans (M.history p q i 0 0)

theorem all_laws (i j : I) (s t : Sample) (a l b c m d : ℝ) :
    total (M.instrument p q i) s a l b = total (M.instrument p q j) t c m d := by
  rw [sum,sum,index,index]

theorem sensitive (h : p ≠ q) (i : I) : 0 < (M.instrument p q i).I :=
  (index M p q i).symm ▸ different p q h

end Laws

end SymmetryOrder.Reaction
