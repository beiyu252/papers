import SymmetryOrder.Reaction.Density

noncomputable section

open Real Filter Topology Set MeasureTheory
open scoped ENNReal

namespace SymmetryOrder.Reaction.Tail

open Intrinsic Intrinsic.Spherical

/-!
# Exhaustion on any spherical slice, without requiring a vacuum exterior

A real-valued integral is used only after integrability is proved.
-/

variable (P : Body.Line) {A : ℝ → ℝ} {G : ℝ} (h : P.interior A) (g : 0 < G)

include h g

theorem increases : MonotoneOn (P.value G) (Ioi 0) := by
  have k (x : ℝ) (hx : x ∈ Ioi 0) : HasDerivAt (P.value G) (P.cost A G x) x :=
    P.radial (h.2.1 x hx) G
  refine monotoneOn_of_hasDerivWithinAt_nonneg (f' := P.cost A G) (convex_Ioi _)
    (fun x hx => (k x hx).continuousAt.continuousWithinAt) ?_ ?_
  · intro x hx
    exact (k x (interior_subset hx)).hasDerivWithinAt
  intro x hx
  have a := interior_subset hx
  exact P.nonnegative (h.2.1 x a) (h.2.2 x a) g

theorem criterion :
    IntegrableOn (P.cost A G) (Ioi 0) ↔ ∃ L, ∀ x > 0, P.value G x ≤ L := by
  have k (x : ℝ) (hx : x ∈ Ioi 0) : HasDerivAt (P.value G) (P.cost A G x) x :=
    P.radial (h.2.1 x hx) G
  have a := increases P h g
  constructor
  · intro m
    have w := tendsto_limUnder_of_hasDerivAt_of_integrableOn_Ioi k m
    refine ⟨limUnder atTop (P.value G),?_⟩
    intro x hx
    refine ge_of_tendsto w ?_
    filter_upwards [eventually_gt_atTop x] with y hy
    exact a hx (hx.trans hy) hy.le
  rintro ⟨L,b⟩
  let f (x : ℝ) := P.value G (max 1 x)
  have p (x : ℝ) : 0 < max 1 x := one_pos.trans_le (le_max_left _ _)
  have m : Monotone f := fun x y e => a (p x) (p y) (max_le_max_left _ e)
  have u : BddAbove (range f) := ⟨L,by rintro _ ⟨x,rfl⟩; exact b _ (p x)⟩
  have w : Tendsto (P.value G) atTop (𝓝 (⨆ x, f x)) := by
    refine (tendsto_atTop_ciSup m u).congr' ?_
    filter_upwards [eventually_ge_atTop (1:ℝ)] with x hx
    simp [f,max_eq_right hx]
  exact integrableOn_Ioi_deriv_of_nonneg (P.origin h.1 G).2 k
    (fun x hx => P.nonnegative (h.2.1 x hx) (h.2.2 x hx) g) w

theorem finite {L : ℝ} (a : Tendsto (P.value G) atTop (𝓝 L)) :
    IntegrableOn (P.cost A G) (Ioi 0) ∧ P.entire A G = L := by
  have k (x : ℝ) (hx : x ∈ Ioi 0) : HasDerivAt (P.value G) (P.cost A G x) x :=
    P.radial (h.2.1 x hx) G
  have b := integrableOn_Ioi_deriv_of_nonneg (P.origin h.1 G).2 k
    (fun x hx => P.nonnegative (h.2.1 x hx) (h.2.2 x hx) g) a
  have w := integral_Ioi_of_hasDerivAt_of_tendsto (P.origin h.1 G).2 k b a
  rw [(P.origin h.1 G).1,sub_zero] at w
  exact ⟨b,w⟩

omit g in
theorem infinite (a : Tendsto (P.value G) atTop atTop) :
    ¬ IntegrableOn (P.cost A G) (Ioi 0) := by
  intro i
  exact not_tendsto_nhds_of_tendsto_atTop a _
    (tendsto_limUnder_of_hasDerivAt_of_integrableOn_Ioi
      (fun x hx => P.radial (h.2.1 x hx) G) i)

theorem extended (m : AEStronglyMeasurable (P.cost A G) Body.Line.labels) :
    bulk Body.Line.labels (fun x => ENNReal.ofReal (P.cost A G x)) ≠ ⊤ ↔
      ∃ L, ∀ x > 0, P.value G x ≤ L :=
  (lintegral_ofReal_ne_top_iff_integrable m (P.positive_measure h g)).trans (criterion P h g)

end SymmetryOrder.Reaction.Tail
