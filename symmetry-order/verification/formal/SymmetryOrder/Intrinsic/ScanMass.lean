import SymmetryOrder.Intrinsic.Layer

noncomputable section

open Set Real Filter Topology MeasureTheory
open scoped ENNReal

namespace SymmetryOrder.Intrinsic.Spherical.Body.Line

open Prediction Rate

/-!
# Agreement of whole shell scans and a single external sphere

The orbit label is measured by Lebesgue measure. All geometric
and angular weights, including the radial spacing, are already
in the local reading. Rearrangements and reweightings are tested
against label sets, with no test using the answer.
-/

def labels : Measure ℝ := MeasureTheory.volume.restrict (Ioi 0)

variable (P : Line) (A : ℝ → ℝ)

def entire (G : ℝ) := ∫ s in Ioi (0:ℝ), P.cost A G s

variable {V : Type*} [AddCommGroup V] [Module ℝ V]

def display (B : ℝ → Experiment V) (G i s : ℝ) :=
  ENNReal.ofReal (P.receive (B s) i G (A s) s)

variable {A} {L G : ℝ} (h : P.interior A) (v : P.surrounding L)
    (g : 0 < G)

include h g in
theorem positive_measure : 0 ≤ᵐ[labels] P.cost A G := by
  filter_upwards [ae_restrict_mem (μ := MeasureTheory.volume)
    (measurableSet_Ioi (a := (0:ℝ)))] with s hs
  exact P.nonnegative (h.2.1 s hs) (h.2.2 s hs) g

include h g in
theorem mass_nonneg : 0 ≤ P.entire A G :=
  integral_nonneg_of_ae (P.positive_measure h g)

include h v g

theorem compare {s : ℝ} (e : L < s) {f : ℝ → ℝ} (t : Tests G (P.R s) f) :
    P.entire A G = f (P.J s).round := by
  obtain ⟨p,l⟩ := (h.2.1 s (v.1.trans e)).2.1
  rw [entire,P.total h v g e,(standard_rule g f).mp t]
  exact (P.J s).form p l G

variable (B : ℝ → Experiment V) {i : ℝ} (hi : 0 < i)
    (law : ∀ s H c, gain (B s) H c = i)
include hi law

theorem patch_sum : bulk labels (P.display A B G i) = ENNReal.ofReal (P.entire A G) := by
  have e : P.display A B G i = (fun s => ENNReal.ofReal (P.cost A G s)) := by
    funext s
    rw [display,P.decoded _ hi (law s),cost]
  rw [e]
  exact (ofReal_integral_eq_lintegral_ofReal (P.integrable h v g) (P.positive_measure h g)).symm

variable {Y : Type*} [MeasurableSpace Y] {u : Y → ℝ} {ν : Measure Y} {d : Register Y}

theorem tested (m : Measurable (P.cost A G)) (hu : Measurable u) (c : covers ν u labels)
    (hd : Cells ν d) :
    let w := d (P.display A B G i ∘ u)
    w ≠ ⊤ ∧ w.toReal = P.entire A G := by
  have j : Measurable (P.display A B G i) := by
    have e : P.display A B G i = (fun s => ENNReal.ofReal (P.cost A G s)) := by
      funext s
      rw [display,P.decoded _ hi (law s),cost]
    rw [e]
    exact m.ennreal_ofReal
  dsimp only
  rw [scan hu c hd j,P.patch_sum h v g B hi law]
  exact ⟨ENNReal.ofReal_ne_top, ENNReal.toReal_ofReal (P.mass_nonneg h g)⟩

end SymmetryOrder.Intrinsic.Spherical.Body.Line

end

noncomputable section

open Set Real Filter Topology MeasureTheory

namespace SymmetryOrder.Intrinsic.Spherical.Body.Line

/-!
# When a finite total is strictly positive

A material signal on even one shell suffices. This test refers
to the local source in a regular frame and never to an assumed
positive total or to data at infinity.
-/

variable (P : Line) {A : ℝ → ℝ} {G L : ℝ} (h : P.interior A) (g : 0 < G)
include h g

theorem monotone : MonotoneOn (P.value G) (Ici 0) := by
  apply monotoneOn_of_deriv_nonneg (convex_Ici _)
  · intro s hs
    rcases (mem_Ici.mp hs).eq_or_lt with e|l
    · subst s
      exact (P.origin h.1 G).2
    exact (P.radial (h.2.1 s l) G).continuousAt.continuousWithinAt
  · rw [interior_Ici]
    exact fun s hs => (P.radial (h.2.1 s hs) G).differentiableAt.differentiableWithinAt
  rw [interior_Ici]
  intro s hs
  rw [(P.radial (h.2.1 s hs) G).deriv]
  exact P.nonnegative (h.2.1 s hs) (h.2.2 s hs) g

variable (v : P.surrounding L)
include v

theorem below (s : ℝ) (a : 0 ≤ s) :
    0 ≤ P.value G s ∧ P.value G s ≤ P.entire A G := by
  have m := P.monotone h g
  have r := m left_mem_Ici a a
  rw [(P.origin h.1 G).1] at r
  obtain ⟨x,e⟩ := exists_gt (max s L)
  obtain ⟨u,k⟩ := max_lt_iff.mp e
  rw [entire,P.total h v g k]
  exact ⟨r,m a (a.trans u.le) u.le⟩

theorem detects : 0 < P.entire A G ↔ ∃ s > 0, 0 < P.cost A G s := by
  constructor
  · intro p
    by_contra! n
    have z : P.cost A G =ᵐ[labels] fun _ => (0:ℝ) := by
      filter_upwards [ae_restrict_mem (μ := MeasureTheory.volume)
        (measurableSet_Ioi (a := (0:ℝ)))] with s hs
      exact le_antisymm (n s hs) (P.nonnegative (h.2.1 s hs) (h.2.2 s hs) g)
    have w : P.entire A G = 0 := by
      change (∫ x, P.cost A G x ∂labels) = 0
      rw [integral_congr_ae z]
      simp
    exact p.ne' w
  rintro ⟨s,a,w⟩
  by_contra! n
  have e : P.value G =ᶠ[𝓝 s] fun _ => (0:ℝ) := by
    filter_upwards [lt_mem_nhds a] with x hx
    obtain ⟨u,b⟩ := P.below h g v x hx.le
    exact le_antisymm (b.trans n) u
  have t := (hasDerivAt_const s (0:ℝ)).congr_of_eventuallyEq e
  exact w.ne' ((P.radial (h.2.1 s a) G).unique t)

end SymmetryOrder.Intrinsic.Spherical.Body.Line
