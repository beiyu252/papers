import SymmetryOrder.Intrinsic.Whole

noncomputable section

open Set Real MeasureTheory

namespace SymmetryOrder.Intrinsic.Spherical.Radio

open Prediction Rate Rate.Tomography Directional
open Directional.Axes (Six)
open Body

/-!
# One angular scale and one nonlinear gain

The receiver knows the scale, G, and a stored reference gain.
It does not use a derivative, total mass, local density, mass
function, gravitational flux or chosen asymptotic coordinates.
The sign is recovered from regularity and the local source tests.
-/

def meter (G R i S : ℝ) :=
  R^3 * √((5/9) * squared i S) / (2*G)

variable {V : Type*} [AddCommGroup V] [Module ℝ V]

def send (B : Experiment V) (j : Jet) := sym B j.speeds (counter j.spatial 0)

variable (B : Experiment V) {G i : ℝ} (hi : 0 < i) (w : ∀ H c, gain B H c = i)
include hi w

theorem ratio (j : Jet) (v : Tidal.emptyOrbit j) :
    squared i (send B j) = 9/5*j.round^2 := by
  obtain ⟨m,f⟩ := Tidal.spread_eq v
  rw [send,Intrinsic.recover B hi w,m,f]
  ring

variable (g : 0 < G)
include g

theorem absolute (j : Jet) (v : Tidal.emptyOrbit j) {R : ℝ} (r : 0 < R)
    (l : j.l = 1/R^2) :
    meter G R i (send B j) = |Jet.mass G R (R*j.u) (R*j.b)| := by
  rw [meter,ratio B hi w j v,j.form r l,
    show (5/9:ℝ)*(9/5*j.round^2) = j.round^2 by ring,sqrt_sq_eq_abs,
    abs_div,abs_mul,abs_of_pos (by positivity : 0 < R^3),abs_of_pos (by positivity : 0 < 2*G)]

theorem source_mass (P : Line) {A : ℝ → ℝ} (h : P.interior A)
    {L x : ℝ} (v : P.surrounding L) (a : L < x) :
    meter G (P.R x) i (send B (P.J x)) = P.entire A G := by
  obtain ⟨r,l⟩ := (h.2.1 x (v.1.trans a)).2.1
  rw [absolute B hi w g _ (v.2 x a) r l]
  have e : P.entire A G = P.value G x := P.total h v g a
  exact (congrArg abs e.symm).trans (abs_of_nonneg (P.mass_nonneg h g))

omit hi w g

section

variable {C D I W : Type*} [CStarAlgebra C] [po : PartialOrder C] [so : StarOrderedRing C]
    [Ring D] [StarRing D] [Algebra ℝ D] [StarModule ℝ D]
    [NormedAddCommGroup W] [NormedSpace ℝ W] {j : ℝ → D →⋆ₐ[ℝ] C}

include po so in
theorem one_gain (M : Model) (O : Precision.Device j W I) (c : ∀ s, O.port s = 0)
    (p q : State C) (e : distinguish p q) (r : ℝ) (l k : Six ℝ)
    (g : 0 < G) {J : Set ℝ} (o : IsOpen J) (z : IsPreconnected J)
    (h : ∀ t ∈ J, M.active t) (v : ∀ t ∈ J, M.isolated t) :
    let i := Intrinsic.reference p q j r l k
    (∀ t, determines (j t)) ∧ 0 < i ∧ (∀ t H d, gain (detector p q j t) H d = i) ∧
    ∀ t ∈ J, ∀ s ∈ J, ∀ L, (M.slice t).surrounding L → ∀ x > L,
      meter G (M.R t x) i (send (detector p q j t) (M.J t x)) = M.energy G s := by
  obtain ⟨a,b⟩ := kept p q O c e r l k
  exact ⟨fun t => O.identifies c t,a,b,fun t ht _ hs _ w _ k =>
    (source_mass _ a (b t) g (M.slice t) (h t ht).1 w k).trans (M.conserved g o z h v ht hs)⟩

end
end SymmetryOrder.Intrinsic.Spherical.Radio
