import SymmetryOrder.Reaction.Shear

noncomputable section

open Filter Real Topology

namespace SymmetryOrder.Reaction.Cell

/-!
# A differential energy law for the fully noncommuting source

Only the regular positive-trace chart is used for this derivative.
The algebraic signal itself has no such chart restriction.
-/

def forceRate (k : ℝ) (h d : Tri) (q : ℝ) :=
  (2*(k+pair h)*q+change h d q)/(2*√((k+pair h)^2+excess h))

def rate (G k : ℝ) (y h d p : Tri) :=
  theta h * energy G k y h + volume y * (forceRate k h d (power h p)/(8*π*G))

variable {h : ℝ → Tri} {d : Tri} {t q k : ℝ}

theorem localRate (m : HasDerivAt h d t)
    (p : HasDerivAt (fun s => pair (h s)) q t) (a : 0 < pair (h t)) (w : 0 ≤ k) :
    HasDerivAt (fun s => Intrinsic.response k (pair (h s)) (excess (h s)))
      (forceRate k (h t) d q) t := by
  have b : 0 ≤ excess (h t) := Intrinsic.spread_nn _
  have y := add_pos_of_nonneg_of_pos w a
  have z : 0 < (k+pair (h t))^2+excess (h t) :=
    add_pos_of_pos_of_nonneg (sq_pos_of_pos y) b
  have e := ((((p.const_add k).pow 2).add (dispersionD m p)).sqrt z.ne').sub_const k
  have f : (fun s => Intrinsic.response k (pair (h s)) (excess (h s))) =ᶠ[𝓝 t]
      (fun s => √((k+pair (h s))^2+excess (h s))-k) := by
    filter_upwards [p.continuousAt.eventually (lt_mem_nhds a)] with s hs
    rw [Intrinsic.response,abs_of_pos hs]
  apply HasDerivAt.congr_of_eventuallyEq _ f
  convert e using 1
  norm_num [forceRate]

theorem energyD {x : ℝ → Phase} {D : Coupling}
    (m : HasDerivAt x (field D (x t)) t) (v : valid D (x t))
    (a : 0 < pair (x t).2.1) (w : 0 ≤ k) (G : ℝ) :
    HasDerivAt (fun s => energy G k (x s).1 (x s).2.1)
      (rate G k (x t).1 (x t).2.1 (field D (x t)).2.1 (pressure D (x t).1 (x t).2.2)) t := by
  have y := localRate (fstD (sndD m)) (pairD m v) a w
  simp only [rate,directional,Intrinsic.charge]
  convert (physicalD m v).mul (y.div_const (8*π*G)) using 1
  rw [mul_assoc (theta _)]

end SymmetryOrder.Reaction.Cell
