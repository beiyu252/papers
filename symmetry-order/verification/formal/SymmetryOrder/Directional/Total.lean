import SymmetryOrder.Directional.Conservation
import SymmetryOrder.Directional.Ledger

noncomputable section

open Real MeasureTheory
open scoped ENNReal

namespace SymmetryOrder.Directional.Survey

open Prediction Rate Rate.Directions
open Axes (Six)

open Rate.Tomography

/-!
# From independently bounded local dynamics to calibrated total energy

Law, positive reference, decoding, and the comparison of whole
sweeps are all conclusions. The change estimate also covers divergent
profiles. The static hypothesis only fixes directional lengths.
-/

variable {X V I A B : Type*} [MeasurableSpace X] [AddCommGroup V] [Module ℝ V]
    [CStarAlgebra A] [po : PartialOrder A] [so : StarOrderedRing A]
    [Ring B] [StarRing B] [Algebra ℝ B] [StarModule ℝ B]
    {j : ℝ → B →⋆ₐ[ℝ] A} (p q : State A) {ι W : Type*} [LinearOrder ι]
    (C : W → ι → Option (Rods X V)) (F : W → ι → ℝ → Rule)
    (N : W → ι → ℝ → X → V) (J : Set ι)
    (G r : ℝ) (H c : Six ℝ) (t u : ℝ)

def Result (j : ℝ → B →⋆ₐ[ℝ] A) : Prop :=
  let U := detector p q j
  let i := saved p q j r H c
  let A₁ := meter C N U G i
  let E := fun v => low (A₁ v) J
  let D := ⨆ w, total (fun l => geometry C N G t w l - geometry C N G u w l) J
  (∀ s, Universal (j s)) ∧ 0 < i ∧
  (∀ s K d, Axes.S (U s) K d + Axes.O (U s) K d = i) ∧
  (∀ s K, Axes.reconstruct i (Axes.S (U s) K) = K) ∧
  E t = low (geometry C N G t) J ∧ E t = low (actual C F t) J ∧
  E t ≤ E u + D ∧ E u ≤ E t + D ∧
  ((∀ w l a, C w l = some a → a.room.fixed) →
    A₁ t = A₁ u ∧ (∀ w, total (A₁ t w) J = total (A₁ u w) J) ∧
    E t = E u ∧ low (actual C F t) J = low (actual C F u) J)

variable (sep : distinguish p q)
    (loc : ∀ w l a, C w l = some a → a.Local)
    (cal : ∀ w l a, C w l = some a → ∀ s, Tests G (a.screen s).R (F w l s))

include po so sep loc cal

theorem energy (law : ∀ s, Universal (j s)) : Result p q C F N J G r H c t u j := by
  have hi := lit p q j cstar sep law r H c
  have eq := transfer p q j law r H c
  have m := moving C F N J (detector p q j) hi eq loc cal t u
  exact ⟨law,hi,eq,fun s => earlier hi (eq s),m.1,m.2.1,m.2.2.1,m.2.2.2,
    fun f => (stationary C F N J (detector p q j) hi eq loc cal f t u).2.2⟩

theorem closed_system (M : Response.Network j I) (iso : M.isolated) :
    Result p q C F N J G r H c t u j :=
  energy p q C F N J G r H c t u sep loc cal (isolate M iso)

theorem field_system (M : Response.Quadratic j I) (iso : ∀ a v, M.port a v = 0) :
    Result p q C F N J G r H c t u j :=
  energy p q C F N J G r H c t u sep loc cal (nonlinear M iso)

theorem quantum_system (M : Response.Spin j I) (iso : ∀ v k l, M.port k l v = 0) :
    Result p q C F N J G r H c t u j :=
  energy p q C F N J G r H c t u sep loc cal (spin M iso)

end SymmetryOrder.Directional.Survey
