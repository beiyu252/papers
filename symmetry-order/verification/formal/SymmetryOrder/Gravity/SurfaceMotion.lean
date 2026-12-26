import SymmetryOrder.Gravity.SurfaceScale

noncomputable section

open Real MeasureTheory

namespace SymmetryOrder.Radial.Surface

open Directions

/-!
# From conserved material readouts to area and surface mass

The calibrated reference panel for each point can be read after a
reversible relabeling. An independently supplied common stretch acts
on the recovered spatial form. The two tangent directions are not
assumed orthogonal. The normal direction is adapted to the collar.
-/

variable {X V : Type*} [MeasurableSpace X] [AddCommGroup V] [Module ℝ V]

structure Tracked (S : Reference X) (g : ℝ → ℝ → X → Directions.Metric V)
    (a : ℝ → ℝ) (v w s : X → V) (L : ℝ) where
  base : ℝ → X → Directions.Metric V
  scores : ℝ → ℝ → X → Panel V
  positive : 0 < L
  scale : ∀ t, 0 < a t
  transport : ∀ t z x u y, (scores t z x u y).comparable (panel (base z x) L u y)
  frame : ∀ t z x u y, (g t z x).form u y = (a t)^2 * recover (scores t z x) L u y
  area : ∀ z x, S.J z x = √(determinant (base z x) (v x) (w x))
  distance : ∀ x, S.B x = √((base 0 x).form (s x) (s x))

namespace Tracked

variable {S : Reference X} {g : ℝ → ℝ → X → Directions.Metric V}
    {a : ℝ → ℝ} {v w s : X → V} {L : ℝ} (h : Tracked S g a v w s L)

theorem shape (t z : ℝ) (x : X) (u y : V) :
    (g t z x).form u y = (a t)^2 * (h.base z x).form u y := by
  rw [h.frame,polarization _ h.positive (carry (h.transport t z x))]

include h

theorem lengths : density g v w = S.scaled a ∧ width g s = S.scaledWidth a := by
  constructor
  · funext t z x
    unfold density Reference.scaled
    rw [h.area]
    simp only [determinant,h.shape]
    rw [show a t ^ 2 * (h.base z x).form (v x) (v x) *
          (a t ^ 2 * (h.base z x).form (w x) (w x)) -
          (a t ^ 2 * (h.base z x).form (v x) (w x)) ^ 2 =
          (a t ^ 2)^2 * ((h.base z x).form (v x) (v x) * (h.base z x).form (w x) (w x) -
            ((h.base z x).form (v x) (w x))^2) by ring,
        Real.sqrt_mul (sq_nonneg _),Real.sqrt_sq (sq_nonneg _)]
  · funext t x
    rw [width,h.shape,Reference.scaledWidth,h.distance,Real.sqrt_mul (sq_nonneg _),
      Real.sqrt_sq (h.scale t).le]

theorem mass_law (G : ℝ) {t u : ℝ} (dt : DifferentiableAt ℝ a t)
    (du : DifferentiableAt ℝ a u) :
    let M := mass G S.μ (density g v w) (fun _ _ => 1) (width g s)
    M t - a t/a u*M u =
      a t*radius S.A^3/(2*G)*((deriv a t)^2-(deriv a u)^2) := by
  dsimp only
  rw [h.lengths.1,h.lengths.2]
  exact S.compare (h.scale _) (h.scale _) dt du G

end Tracked

end SymmetryOrder.Radial.Surface
