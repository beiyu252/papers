import SymmetryOrder.Intrinsic.DustTotal

noncomputable section

open Set Real Filter Topology MeasureTheory
open scoped ENNReal

namespace SymmetryOrder.Intrinsic.Spherical.Dust

open Directional.Axes (Six)
open Prediction Directional Rate Rate.Tomography

/-!
# Correlated expansion and gravitational mass in one experiment

This application has positive density at interior labels, increasing
angular length, exterior radial contraction, and no outer cut in
the receiving integral. The time range is the entire half line.
-/

variable {t x : ℝ} (p : 0 < t) (k : 0 < x)

include p k in
theorem nonempty (i : x < 1) : 0 < rho t x := by
  have a := (geometry p k).2
  obtain ⟨c,u⟩ := positive p x
  have e : 0 < slope x := by
    rw [slope,if_pos i.le]
    have r : 0 < 1-x^2 := by nlinarith
    positivity
  unfold rho
  positivity

include p k in
theorem local_scales (G : ℝ) :
    let u := U t x
    (system.slice t).value G x = (R t x)^3 * u^2/(2*G) ∧
    HasDerivAt (fun s => R s x) (u*R t x) t ∧
    HasDerivAt (fun s => A s x) (H t x*A t x) t ∧
    HasDerivAt (fun s => H s x) (u^2/2-H t x*u-H t x^2) t := by
  refine ⟨?_,dt_R p x,dt_A p k,dt_H p k⟩
  change Jet.mass G (R t x) (R t x*(jet t x 0).u) (R t x*(jet t x 0).b) = _
  rw [(jet t x 0).form (geometry p k).1 (by rfl),(flat t x 0).2.1]

variable {Y : Type*} [MeasurableSpace Y]
    {C D I W : Type*} [CStarAlgebra C] [po : PartialOrder C] [so : StarOrderedRing C]
    [Ring D] [StarRing D] [Algebra ℝ D] [StarModule ℝ D]
    [NormedAddCommGroup W] [NormedSpace ℝ W] {j : ℝ → D →⋆ₐ[ℝ] C}

include po so in
theorem observed (O : Precision.Device j W I) (c : ∀ s, O.port s = 0)
    (a b : State C) (e : distinguish a b) (r : ℝ) (l w : Six ℝ)
    {G : ℝ} (g : 0 < G) {u : Y → ℝ} {ν : Measure Y} {d : Register Y}
    (hu : Measurable u) (f : covers ν u Body.Line.labels) (hd : Cells ν d) :
    let i := Intrinsic.reference a b j r l w
    (∀ s, determines (j s)) ∧ 0 < i ∧ (∀ s K z, gain (detector a b j s) K z = i) ∧
    ∀ t > 0, let E := system.registered (detector a b j) G i t u d
      E ≠ ⊤ ∧ E.toReal = 2*(8/15)^3/(9*G) ∧ 0 < E.toReal := by
  have q := system.whole Y O c a b e r l w g isOpen_Ioi (convex_Ioi (0:ℝ)).isPreconnected
    (fun _ h => active h) (fun _ h => isolated h) (fun _ h => measured_cost h G)
  refine ⟨q.1,q.2.1,q.2.2.1,?_⟩
  intro t h
  obtain ⟨n,v⟩ := (q.2.2.2.1 t h).1 u ν d hu f hd
  dsimp only
  exact ⟨n,v.trans (net h g).1,by rw [v]; exact (net h g).2⟩

end SymmetryOrder.Intrinsic.Spherical.Dust
