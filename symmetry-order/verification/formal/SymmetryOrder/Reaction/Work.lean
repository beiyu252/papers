import SymmetryOrder.Reaction.Backwards
import SymmetryOrder.Reaction.Cell

noncomputable section

open Real Set

namespace SymmetryOrder.Reaction.Coherent.Motion

/-!
# Change of a joint observable on a directional chart

The commutator survives when one freezes only the parameters
of the laboratory operator. Rigid geometry in the history algebra
requires that the actual length observations remain fixed.
-/

variable {A : Type*} [CStarAlgebra A] {J : Set ℝ} (F : Motion A J)
    (iso : Flow.closed J F.flux) {t : ℝ} (p : t ∈ J)

def seen (X : ℝ → A) (s : ℝ) := star (F.U s) * X s * F.U s

def change (X Y : A) (s : ℝ) :=
  star (F.U s) * (Y + X * F.L s - F.L s * X) * F.U s

include iso p

theorem drift {X : ℝ → A} {Y : A} (d : HasDerivAt X Y t) :
    HasDerivAt (F.seen X) (F.change (X t) Y t) t := by
  change HasDerivAt ((fun s => star (F.U s)) * X * F.U) _ t
  convert ((adjointD (F.transfer _ p)).mul d).mul (F.transfer _ p) using 1
  rw [change,star_mul,F.skew iso _ p]
  simp only [Pi.mul_apply,mul_neg,neg_mul,sub_eq_add_neg,mul_add,add_mul,mul_assoc]
  abel

theorem chart {y h : ℝ → Tri} {b : Tri}
    (s : HasDerivAt y (Cell.strain (y t) (h t)) t) (w : HasDerivAt h b t)
    (X : Tri × Tri → A) {D : Tri × Tri →L[ℝ] A} (v : HasFDerivAt X D (y t,h t)) :
    HasDerivAt (F.seen (fun r => X (y r,h r)))
      (F.change (X (y t,h t)) (D (Cell.strain (y t) (h t),b)) t) t :=
  F.drift iso p (v.comp_hasDerivAt t (s.prodMk w))

theorem point (X : A) :
    HasDerivAt (F.seen (fun _ => X)) 0 t ↔ X * F.L t = F.L t * X := by
  have e := F.drift iso p (hasDerivAt_const t X)
  constructor
  · intro h
    have k := e.unique h
    rw [change,zero_add] at k
    have m := congrArg (fun z => F.U t*z*star (F.U t)) k
    simp only [← mul_assoc,F.onto iso p,one_mul,mul_zero,zero_mul] at m
    rw [mul_assoc,F.onto iso p,mul_one] at m
    exact sub_eq_zero.mp m
  intro w
  simpa only [change,zero_add,w,sub_self,mul_zero,zero_mul] using e

omit p in
theorem fixed (X : A) (h : ∀ s ∈ J, X*F.L s = F.L s*X)
    {t u : ℝ} (p : t ∈ J) (q : u ∈ J) :
    F.seen (fun _ => X) t = F.seen (fun _ => X) u :=
  Flow.steady F.region F.interval (fun s a => (F.point iso a X).mpr (h s a)) p q

end SymmetryOrder.Reaction.Coherent.Motion
