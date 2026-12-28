import SymmetryOrder.Intrinsic.SourceMotion

noncomputable section

open Set Real Filter Topology MeasureTheory
open scoped ENNReal

namespace SymmetryOrder.Intrinsic.Spherical.Body.Model

open Prediction Directional Rate Rate.Tomography
open Directional.Axes (Six)

/-!
# A complete isolated-body theorem

The reference pair may be measured only once. The physical
receiver has access to local ruler records, signed channels and a
radial spacing. The equality across different scans and times
is proved by reducing the finite improper integral to a single
sphere in vacuum. No field at infinity is measured.
-/

variable {X : Type*} [MeasurableSpace X] {V : Type*} [AddCommGroup V] [Module ℝ V]
    (M : Model) (B : ℝ → Experiment V) {i G : ℝ}

def registered (G i t : ℝ) (u : X → ℝ) (d : Register X) :=
  d ((M.slice t).display (M.A t) (fun _ => B t) G i ∘ u)

def agreement (G i t : ℝ) (X : Type*) [MeasurableSpace X] :=
  ∀ (u : X → ℝ) (ν : Measure X) (d : Register X),
    Measurable u → covers ν u Line.labels → Cells ν d →
    let w := M.registered B G i t u d
    w ≠ ⊤ ∧ w.toReal = M.energy G t

theorem certified (hi : 0 < i) (law : ∀ t H c, gain (B t) H c = i)
    (g : 0 < G) {t : ℝ} (h : M.active t) (v : M.isolated t)
    (m : Measurable ((M.slice t).cost (M.A t) G)) : M.agreement B G i t X := by
  obtain ⟨_,w⟩ := v
  intro u ν d a b c
  exact (M.slice t).tested h.1 w.self_of_nhds g (fun _ => B t) hi (fun _ => law t) m a b c

theorem finite_mass {t : ℝ} (h : M.active t) (v : M.isolated t) (g : 0 < G) :
    IntegrableOn ((M.slice t).cost (M.A t) G) (Ioi 0) ∧ 0 ≤ M.energy G t ∧
    (0 < M.energy G t ↔ ∃ s > 0, 0 < (M.slice t).cost (M.A t) G s) ∧
    ∀ L, (M.slice t).surrounding L → ∀ r > L, ∀ f, Tests G (M.R t r) f →
      M.energy G t = f (M.J t r).round := by
  obtain ⟨_,w⟩ := v
  exact ⟨(M.slice t).integrable h.1 w.self_of_nhds g,(M.slice t).mass_nonneg h.1 g,
    (M.slice t).detects h.1 g w.self_of_nhds,fun _ a _ b _ c =>
      (M.slice t).compare h.1 a g b c⟩

variable {A D I W : Type*} [CStarAlgebra A] [po : PartialOrder A] [so : StarOrderedRing A]
    [Ring D] [StarRing D] [Algebra ℝ D] [StarModule ℝ D]
    [NormedAddCommGroup W] [NormedSpace ℝ W] {j : ℝ → D →⋆ₐ[ℝ] A}

include po so in
theorem whole (X : Type*) [MeasurableSpace X]
    (O : Precision.Device j W I) (iso : ∀ t, O.port t = 0)
    (p q : State A) (sep : distinguish p q) (r : ℝ) (H c : Six ℝ)
    (g : 0 < G) {J : Set ℝ} (o : IsOpen J) (z : IsPreconnected J)
    (h : ∀ t ∈ J, M.active t) (v : ∀ t ∈ J, M.isolated t)
    (m : ∀ t ∈ J, Measurable ((M.slice t).cost (M.A t) G)) :
    let i := Intrinsic.reference p q j r H c
    (∀ t, determines (j t)) ∧ 0 < i ∧ (∀ t K d, gain (detector p q j t) K d = i) ∧
    (∀ t ∈ J, M.agreement (detector p q j) G i t X ∧
      IntegrableOn ((M.slice t).cost (M.A t) G) (Ioi 0) ∧ 0 ≤ M.energy G t ∧
      (0 < M.energy G t ↔ ∃ s > 0, 0 < (M.slice t).cost (M.A t) G s) ∧
      ∀ L, (M.slice t).surrounding L → ∀ x > L, ∀ f, Tests G (M.R t x) f →
        M.energy G t = f (M.J t x).round) ∧
    ∀ s ∈ J, ∀ t ∈ J, M.energy G s = M.energy G t := by
  obtain ⟨hi,b⟩ := kept p q O iso sep r H c
  exact ⟨fun t => O.identifies iso t,hi,b,fun t ht =>
    ⟨M.certified _ hi b g (h t ht) (v t ht) (m t ht),M.finite_mass (h t ht) (v t ht) g⟩,
    fun _ hs _ ht => M.conserved g o z h v hs ht⟩

end SymmetryOrder.Intrinsic.Spherical.Body.Model
