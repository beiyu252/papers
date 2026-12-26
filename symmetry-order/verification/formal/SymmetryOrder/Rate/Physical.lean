import SymmetryOrder.Rate.Anchor
import SymmetryOrder.Rate.CStarScope
import SymmetryOrder.Rate.QuantumHistory

noncomputable section

namespace SymmetryOrder.Rate.Tomography

open Prediction Margin

open Directions

/-!
# From uniqueness of the history state to specified gravitational totals

There is no conservation law, nonzero gain or approximation hypothesis
in the inputs. The local response tests, fixed scan class and the
interpretation of the geometry records are separate physical choices.
-/

variable {A B : Type*} [CStarAlgebra A] [po : PartialOrder A] [so : StarOrderedRing A]
    [Ring B] [StarRing B] [Algebra ℝ B] [StarModule ℝ B]
    (p q : State A) (j : ℝ → B →⋆ₐ[ℝ] A)
    (unique : ∀ t, determines (j t)) (sep : distinguish p q)
    (r z : ℝ) {ι W : Type*} [LinearOrder ι]

include po so unique

theorem all_gains (t u x y : ℝ) :
    reference (detector p q j t) x = reference (detector p q j u) y :=
  conserve (j t) (j u) cstar (unique t) (unique u) p q x y

include sep

theorem anchor : 0 < reference (detector p q j r) z :=
  reference_pos p q (j r) cstar sep (unique r) z

section ClassicalGeometry

variable {X V : Type*} [MeasurableSpace X] [AddCommGroup V] [Module ℝ V]
    (C : W → ι → Option (Rods X V)) (S : Set ι) (F : W → ι → ℝ → Rule)
    {G : ℝ} (cal : ∀ w i a, C w i = some a → ∀ t, Tests G (a.screen t).R (F w i t))

include r z cal

theorem stationary (loc : ∀ w i a, C w i = some a → a.Local)
    (fixed : ∀ w i a, C w i = some a → a.room.fixed) (t u : ℝ) :
    let E := fun v => low (actual C F v) S
    Test.law (j t) ∧ 0 < reference (detector p q j r) z ∧
    (∀ v x, reference (detector p q j r) z = reference (detector p q j v) x) ∧
    (∀ w, total (actual C F t w) S = total (actual C F u w) S) ∧ E t = E u := by
  have hp := anchor p q j unique sep r z
  exact ⟨(cstar_iff (j t)).2 (unique t),hp,
    whole p q j (fun s => complete (j s) cstar (unique s) _) C S F hp cal loc fixed t u⟩

theorem evolution (t u : ℝ) :
    let E := fun v => low (actual C F v) S
    let d := ⨆ w, total (delta C F G t u w) S
    0 < reference (detector p q j r) z ∧
    (∀ v x, reference (detector p q j r) z = reference (detector p q j v) x) ∧
    E t = low (profile C G t) S ∧ E t ≤ E u + d ∧ E u ≤ E t + d := by
  have hp := anchor p q j unique sep r z
  exact ⟨hp,fun v x => all_gains p q j unique r v z x,
    moving p q j (fun s => complete (j s) cstar (unique s) _) C S F hp cal t u⟩

end ClassicalGeometry

section QuantumGeometry

variable {D : Type*} [Ring D] [StarRing D] (ω : State D) {l : ℝ} (hl : l ≠ 0)
    (G : ℝ)

include r z hl

theorem quantum_fixed {X J : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X]
    (C : W → ι → Option (QShape.Geometry D X J))
    (pos : ∀ w i g, C w i = some g → ∀ t, 0 < weight ω (g.patch t).filter)
    (fix : ∀ w i g, C w i = some g → g.fixed)
    (S : Set ι) (t u : ℝ) :
    let m := QShape.profile ω C G
    0 < reference (detector p q j r) z ∧ m t = m u ∧ low (m t) S = low (m u) S := by
  have hp := anchor p q j unique sep r z
  have full : ∀ t, Test.complete (Test.pool p q) (j t) :=
    fun t => complete (j t) cstar (unique t) _
  exact ⟨hp,QShape.conservation ω C (transport p q j full r) hp hl pos fix S t u G⟩

theorem quantum_change (a b : QShape.Patch D)
    (ha : 0 < weight ω a.filter) (hb : 0 < weight ω b.filter) (t u : ℝ) :
    let i := reference (detector p q j r) z
    let M := QShape.decoder G i l (QShape.data ω a (detector p q j t) l)
    let N := QShape.decoder G i l (QShape.data ω b (detector p q j u) l)
    M = QShape.ordered ω G a ∧ N = QShape.ordered ω G b ∧
    M - weight ω a.filter / weight ω b.filter*N =
      weight ω a.filter/(2*G)*(QShape.factor ω a-QShape.factor ω b) := by
  have hp := anchor p q j unique sep r z
  have full : ∀ t, Test.complete (Test.pool p q) (j t) :=
    fun t => complete (j t) cstar (unique t) _
  exact QShape.change ω (transport p q j full r) hp hl a b ha hb t u G

end QuantumGeometry

end SymmetryOrder.Rate.Tomography
