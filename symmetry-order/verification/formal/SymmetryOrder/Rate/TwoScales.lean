import SymmetryOrder.Rate.Physical
import SymmetryOrder.Rate.ReadScale
import SymmetryOrder.Rate.ScaledSurface
import SymmetryOrder.Rate.ScaledQuantum

noncomputable section

open scoped ENNReal

namespace SymmetryOrder.Rate.Stretch

open Directions

open Prediction

/-!
# From identifiable histories to a scale law on whole sweeps

The functions m supplied to law below only receive the earlier gain
reference and the current even readings, in addition to local
calibration data. A fresh sum at the later time is not used.
-/

variable {A B : Type*} [CStarAlgebra A] [po : PartialOrder A] [so : StarOrderedRing A]
    [Ring B] [StarRing B] [Algebra ℝ B] [StarModule ℝ B]
    (p q : State A) (j : ℝ → B →⋆ₐ[ℝ] A)
    (unique : ∀ t, Tomography.determines (j t)) (sep : Tomography.distinguish p q)
    (r z t G : ℝ) {a : ℝ} (ha : 0 < a) (v : ℝ)
    {ι W : Type*} [LinearOrder ι]

include po so unique sep ha

theorem spatial {X : Type*} [MeasurableSpace X] (C : W → ι → Option (Template X))
    (S : Set ι) :
    let i := reference (detector p q j r) z
    let g := (detector p q j t).even
    law C S (fun b => (b.screen ha v).measured G i g)
      (fun b => b.rest G) (fun b => b.inertia G) a v := by
  have hp := Tomography.anchor p q j unique sep r z
  have L := transport p q j (fun s => Tomography.complete (j s) Tomography.cstar
    (unique s) _) r t
  apply combine _ _ _ _ _ ha
  intro w n b _
  obtain ⟨h,k⟩ := b.read ha v G L hp (tests G (a*b.R))
  exact h.trans k

theorem quantum {D : Type*} [Ring D] [StarRing D] [Algebra ℝ D] [StarModule ℝ D]
    (ω : State D) {l : ℝ} (hl : l ≠ 0) (C : W → ι → Option (Quantum D))
    (S : Set ι) (pos : ∀ w n b, C w n = some b → 0 < weight ω b.filter) :
    let i := reference (detector p q j r) z
    let U := detector p q j t
    law C S (fun b => QShape.decoder G i l (QShape.data ω (b.patch a v) U l))
      (fun b => b.rest ω G) (fun b => b.inertia ω G) a v := by
  have hp := Tomography.anchor p q j unique sep r z
  have L := transport p q j (fun s => Tomography.complete (j s) Tomography.cstar
    (unique s) _) r t
  apply combine _ _ _ _ _ ha
  intro w n b h
  exact b.read ω G a v ha (pos w n b h) L hp hl

end SymmetryOrder.Rate.Stretch
