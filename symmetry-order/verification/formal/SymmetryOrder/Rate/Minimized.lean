import SymmetryOrder.Rate.Separated
import SymmetryOrder.Rate.Physical

noncomputable section

open Real Set MeasureTheory
open scoped ENNReal

namespace SymmetryOrder.Rate.Shape
namespace Lens

/-!
# Measuring the gap after minimization

Use the curvature radius of the unit round reference slice as the
detector length. The three even readings sample the isotropic part
and two trace-free components of the rate on the tangent plane.
-/

open Prediction Directions

def recoverK (i : ℝ) (g : ℝ → ℝ) (ε k : ℝ) (f : Frame) :=
  let a := ε*(principal k f - 3*k*f.u^2)
  let b := ε*(principal k f - 3*k*f.v^2)
  let c := -ε*(3*k)*f.u*f.v
  1 + (squared i (g ((a+b)/2)) - squared i (g ((a-b)/2)) - squared i (g c))

theorem decoded {A B D : Type*} [AddCommGroup A] [AddCommGroup B] [AddCommGroup D]
    [Module ℝ A] [Module ℝ B] [Module ℝ D]
    {P : Experiment A} {Q : Experiment B} {U : Experiment D} {z : ℝ}
    (l : Link P Q U) (hp : 0 < reference Q z) (ε k : ℝ) :
    recoverK (reference Q z) U.even ε k = K ε k := by
  funext b
  have e (x : ℝ) := (l.decode hp x).2.2
  dsimp only [recoverK]
  rw [e,e,e,← restriction]
  ring

namespace Scans

variable {Y L : Type*} [MeasurableSpace L] {G ε : ℝ} (S : Scans Y L ε)

def received (i : ℝ) (g : ℝ → ℝ) (G k : ℝ) :=
  low (fun y t => let s := S.leaf y t
    √s.area * (∫ x, recoverK i g ε k (s.frame x) ∂s.face)/(2*G)) (Icc 0 π)

variable {A B : Type*} [CStarAlgebra A] [po : PartialOrder A] [so : StarOrderedRing A]
    [Ring B] [StarRing B] [Algebra ℝ B] [StarModule ℝ B]
    (p q : State A) (j : ℝ → B →⋆ₐ[ℝ] A)
    (unique : ∀ t, Tomography.determines (j t)) (sep : Tomography.distinguish p q)
    (r z : ℝ)

include po so unique sep

theorem recovered (t k G : ℝ) :
    S.received (reference (detector p q j r) z) (detector p q j t).even G k =
      S.E G k := by
  have hp := Tomography.anchor p q j unique sep r z
  have l := transport p q j (fun s => Tomography.complete (j s) Tomography.cstar
    (unique s) _) r t
  unfold received
  rw [decoded l hp]
  rfl

theorem gap_from_gains (hg : 0 < G) (e : small ε) :
    let i := reference (detector p q j r) z
    let F := S.received i (detector p q j 0).even G 1
    let H := S.received i (detector p q j π).even G (-1)
    0 < i ∧ (∀ t u, i = reference (detector p q j t) u) ∧
      H = ENNReal.ofReal ((1+ε^2)/G) ∧ F ≠ ⊤ ∧ H < F ∧
      ε^2/(4*G) ≤ F.toReal - H.toReal := by
  dsimp only
  rw [S.recovered p q j unique sep r z, S.recovered p q j unique sep r z]
  exact ⟨Tomography.anchor p q j unique sep r z,
    fun t u => Tomography.all_gains p q j unique r t z u,
    (S.bounds hg e).2.2,S.separated hg e⟩

end Scans

end Lens
end SymmetryOrder.Rate.Shape
