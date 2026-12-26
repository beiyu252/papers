import SymmetryOrder.Rate.Reconstruct
import SymmetryOrder.Gravity.SurfaceScale

noncomputable section

open MeasureTheory

namespace SymmetryOrder.Rate

open Radial.Surface

/-!
# Geometric inputs and static identification

The time component of the metric may depend on both time and
position. Fixed means exactly equality of all directional lengths
in the marked spatial collars, not stationarity of the spacetime.
-/

variable {X V : Type*} [MeasurableSpace X] [AddCommGroup V] [Module ℝ V]

structure Survey (X V : Type*) [MeasurableSpace X] [AddCommGroup V] [Module ℝ V] where
  collar : Collar X V
  cut : ℝ → Cut X
  μ : ∀ t, (cut t).μ = collar.μ
  J : ∀ t, (cut t).J = density collar.g collar.v collar.w t 0
  T : ∀ t, (cut t).T = normal (density collar.g collar.v collar.w) collar.N t
  H : ∀ t, (cut t).H =
    mean (density collar.g collar.v collar.w) (width collar.g collar.s) t

theorem Cut.same {M N : Cut X} (hm : M.μ = N.μ) (ha : M.J = N.J)
    (ht : M.T = N.T) (hh : M.H = N.H) : M = N := by
  cases M
  cases N
  simp only at hm ha ht hh
  subst_vars
  rfl

namespace Survey

variable (C : Survey X V) {A B D : Type*} [AddCommGroup A] [AddCommGroup B]
    [AddCommGroup D] [Module ℝ A] [Module ℝ B] [Module ℝ D]
    {P : Experiment A} {Q : Experiment B} {U : ℝ → Experiment D} {z : ℝ}

theorem radius (t : ℝ) :
    (C.cut t).R = Radial.Surface.radius (area C.collar.μ
      (density C.collar.g C.collar.v C.collar.w) t) := by
  rw [Cut.R,Cut.area,C.μ,C.J]
  rfl

theorem geometric (G t : ℝ) :
    hawking G (C.cut t).area (C.cut t).moment = C.collar.read G t := by
  unfold Cut.area Cut.moment
  rw [C.μ,C.J,C.T,C.H]
  rfl

theorem measured (G : ℝ) (L : ∀ t, Link P Q (U t)) (hp : 0 < reference Q z) (t : ℝ) :
    (C.cut t).measure G Q z (U t) = C.collar.read G t :=
  ((C.cut t).surface G (L t) hp).trans (C.geometric G t)

/-- Equality here concerns the choice of settings, without information
transport or any energy functional. -/
theorem settings (f : C.collar.fixed) (t r : ℝ) :
    C.cut t = C.cut r ∧ (C.cut t).T = fun _ => 0 := by
  let K := C.collar
  have hg (a z : ℝ) (x : X) : (K.g a z x).form = (K.g r z x).form :=
    (Radial.Directions.rigid _ _ one_pos).mp (frozen _ 1 f a r z x)
  have hj : density K.g K.v K.w = fun _ z x => density K.g K.v K.w r z x := by
    funext a z x
    simp only [density,determinant,hg a z x]
  have hb : width K.g K.s = fun _ x => width K.g K.s r x := by
    funext a x
    simp only [width,hg a 0 x]
  have hz (a : ℝ) : (C.cut a).T = fun _ => 0 := by
    rw [C.T]
    change normal (density K.g K.v K.w) K.N a = _
    rw [hj]
    funext x
    simp only [normal,deriv_const,zero_div]
  have hm : (C.cut t).μ = (C.cut r).μ := (C.μ t).trans (C.μ r).symm
  have ha : (C.cut t).J = (C.cut r).J := by rw [C.J,C.J]; exact congrArg (fun f => f t 0) hj
  have hh : (C.cut t).H = (C.cut r).H := by
    rw [C.H,C.H]
    change mean (density K.g K.v K.w) (width K.g K.s) t =
      mean (density K.g K.v K.w) (width K.g K.s) r
    rw [hj,hb]
    rfl
  have ht := (hz t).trans (hz r).symm
  refine ⟨?_,hz t⟩
  exact Cut.same hm ha ht hh

/-- Directly compare the even detector gains, before calibration.
Neither static_mass nor a mass identity is used to prove this. -/
theorem gains (L : ∀ t, Link P Q (U t)) (hp : 0 < reference Q z) (t r : ℝ) :
    (U t).even = (U r).even ∧ ∀ x, 0 < (U t).even x := by
  refine ⟨?_,fun x => ((L t).decode hp x).1⟩
  funext x
  rw [((U t).readings _).1,((U r).readings _).1,
    ← (L t).transport z,← (L r).transport z]

theorem static (G : ℝ) (L : ∀ t, Link P Q (U t)) (hp : 0 < reference Q z)
    (f : C.collar.fixed) (t r : ℝ) :
    (C.cut t).measure G Q z (U t) = (C.cut r).measure G Q z (U r) := by
  rw [(C.settings f t r).1]
  unfold Cut.measure recover
  rw [(gains L hp t r).1]

theorem frozen_response (G : ℝ) (F : ℝ → ℝ → ℝ → ℝ)
    (h : ∀ t, Standard G (C.cut t).R (F t)) (L : ∀ t, Link P Q (U t))
    (hp : 0 < reference Q z) (f : C.collar.fixed) (t r : ℝ) :
    (C.cut t).physical (F t) = (C.cut r).physical (F r) := by
  rw [← ((C.cut t).both (L t) hp (h t)).1,← ((C.cut r).both (L r) hp (h r)).1]
  exact C.static G L hp f t r

end Survey

end SymmetryOrder.Rate
