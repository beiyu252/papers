import SymmetryOrder.Rate.Detector
import SymmetryOrder.Rate.Collar

noncomputable section

open MeasureTheory

namespace SymmetryOrder.Rate.Directions

/-!
# From equality of directional lengths to a calibrated screen

The spatial data include the collar on both sides of the surface.
A fixed prescription derives the area measure, radius, intrinsic
curvature, outward form and a choice of tangent frame from these
data. Time rates are half the proper-time derivative of the metric
in that frame, which is held fixed during the derivative.
-/

abbrev Metric (V : Type*) [AddCommGroup V] [Module ℝ V] :=
  V →ₗ[ℝ] V →ₗ[ℝ] ℝ

abbrev Space (X V : Type*) [AddCommGroup V] [Module ℝ V] :=
  ℝ → X → Metric V

structure Rods (X V : Type*) [MeasurableSpace X] [AddCommGroup V] [Module ℝ V] where
  room : Radial.Surface.Collar X V
  screen : ℝ → Screen X
  v : Space X V → X → V
  w : Space X V → X → V

variable {X V : Type*} [MeasurableSpace X] [AddCommGroup V] [Module ℝ V]
    {A B D : Type*} [AddCommGroup A] [AddCommGroup B] [AddCommGroup D]
    [Module ℝ A] [Module ℝ B] [Module ℝ D]
    {P : Experiment A} {Q : Experiment B} {U : ℝ → Experiment D} {z G : ℝ}

namespace Rods

variable (r : Rods X V)
def space (t : ℝ) : Space X V := fun a x => (r.room.g t a x).form
def pace (t : ℝ) (x : X) (v w : V) :=
  deriv (fun τ => r.space τ 0 x v w) t / (2*r.room.N t x)
def rates (t : ℝ) (x : X) :=
  let v := r.v (r.space t) x
  let w := r.w (r.space t) x
  (r.screen t).R • form (r.pace t x v v) (r.pace t x w w) (r.pace t x v w)

structure Local : Prop where
  spatial : ∀ t u, r.space t = r.space u →
    (r.screen t).μ = (r.screen u).μ ∧ (r.screen t).R = (r.screen u).R ∧
    (r.screen t).k = (r.screen u).k ∧ (r.screen t).Z = (r.screen u).Z
  clock : ∀ t, (r.screen t).Y = r.rates t

theorem field (f : r.room.fixed) (t u : ℝ) : r.space t = r.space u := by
  funext a x
  exact (Radial.Directions.rigid _ _ one_pos).mp (Radial.Surface.frozen _ 1 f t u a x)

theorem zero (l : r.Local) (f : r.room.fixed) (t : ℝ) : (r.screen t).Y = 0 := by
  have h : r.space = fun _ => r.space t := funext fun u => r.field f u t
  rw [l.clock]
  funext x
  have e (v w : V) : r.pace t x v w = 0 := by
    rw [pace,h]
    simp
  simp [rates,form,e]

theorem same (l : r.Local) (f : r.room.fixed) (t u : ℝ) : r.screen t = r.screen u := by
  obtain ⟨e₁,e₂,e₃,e₄⟩ := l.spatial t u (r.field f t u)
  have e₅ := (r.zero l f t).trans (r.zero l f u).symm
  generalize r.screen t = s at *
  generalize r.screen u = d at *
  cases s
  cases d
  simp only at e₁ e₂ e₃ e₄ e₅
  subst_vars
  rfl

theorem readings (l : r.Local) (f : r.room.fixed) (L : ∀ t, Link P Q (U t))
    (hp : 0 < reference Q z) (G t u : ℝ) :
    (r.screen t).measured G (reference Q z) (U t).even =
    (r.screen u).measured G (reference Q z) (U u).even := by
  rw [r.same l f t u,(Survey.gains L hp t u).1]

theorem conservation (l : r.Local) (f : r.room.fixed) (L : ∀ t, Link P Q (U t))
    (hp : 0 < reference Q z) {F : ℝ → Rule}
    (h : ∀ t, Tests G (r.screen t).R (F t)) (t u : ℝ) :
    (r.screen t).calibrated (F t) = (r.screen u).calibrated (F u) := by
  rw [← ((r.screen t).local_rule (L t) hp (h t)).1,
    ← ((r.screen u).local_rule (L u) hp (h u)).1,r.readings l f L hp G t u]

end Rods

end SymmetryOrder.Rate.Directions
