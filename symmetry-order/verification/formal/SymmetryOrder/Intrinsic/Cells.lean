import Mathlib.MeasureTheory.Integral.Lebesgue.Map
import Mathlib.MeasureTheory.Integral.Lebesgue.Add

noncomputable section

open Set MeasureTheory
open scoped ENNReal

namespace SymmetryOrder.Intrinsic

/-!
# Calibration on patches and independence from scan coordinates

The scanner is allowed to repeat points and skip null sets. Only
its weighted source measure must be correct on volume tests.
The argument works for infinite outputs without subtracting them.
-/

abbrev Register (X : Type*) := (X → ℝ≥0∞) → ℝ≥0∞

variable {X Y : Type*} [MeasurableSpace X] [MeasurableSpace Y]
    {μ : Measure X} {ν : Measure Y} {e : Register X} {f : X → ℝ≥0∞}

structure Cells (μ : Measure X) (e : Register X) : Prop where
  patch : ∀ c : ℝ≥0∞, ∀ s, MeasurableSet s → e (s.indicator fun _ => c) = c*μ s
  join : ∀ f g, Disjoint (Function.support f) (Function.support g) →
    Measurable f → Measurable g → e (f+g) = e f + e g
  limit : ∀ f : ℕ → X → ℝ≥0∞, (∀ n, Measurable (f n)) → Monotone f →
    e (fun x => ⨆ n, f n x) = ⨆ n, e (f n)

def bulk (μ : Measure X) (f : X → ℝ≥0∞) := ∫⁻ x, f x ∂μ

theorem valid (μ : Measure X) : Cells μ (bulk μ) where
  patch c _ hs := lintegral_indicator_const hs c
  join _ _ _ a _ := lintegral_add_left a _
  limit _ a b := lintegral_iSup a b

theorem cell_law (h : Cells μ e) (hf : Measurable f) : e f = bulk μ f := by
  refine Measurable.ennreal_induction (motive := fun a => e a = bulk μ a) ?_ ?_ ?_ hf
  · intro c s hs
    rw [h.patch c s hs,(valid μ).patch c s hs]
  · intro f g d a b i j
    rw [h.join f g d a b,(valid μ).join f g d a b,i,j]
  · intro f a b ih
    rw [h.limit f a b,(valid μ).limit f a b]; simp_rw [ih]

def covers (ν : Measure Y) (u : Y → X) (μ : Measure X) :=
  ∀ s, MeasurableSet s → ν (u ⁻¹' s) = μ s

theorem scan {u : Y → X} (hu : Measurable u) (cover : covers ν u μ) {d : Register Y}
    (hd : Cells ν d) (hf : Measurable f) : d (f ∘ u) = bulk μ f := by
  have hm : MeasurePreserving u ν μ :=
    ⟨hu,Measure.ext fun s hs => (Measure.map_apply hu hs).trans (cover s hs)⟩
  exact (cell_law hd (hf.comp hu)).trans (hm.lintegral_comp hf)

theorem scan_iff {u : Y → X} (hu : Measurable u) {d : Register Y} (hd : Cells ν d) :
    (∀ g : X → ℝ≥0∞, Measurable g → d (g ∘ u) = bulk μ g) ↔ covers ν u μ := by
  refine ⟨?_,fun a _ hf => scan hu a hd hf⟩
  intro h s hs
  have p := h (s.indicator fun _ => 1) (measurable_const.indicator hs)
  have e : (s.indicator (fun _ => (1:ℝ≥0∞))) ∘ u =
      (u ⁻¹' s).indicator (fun _ => 1) := by
    funext y
    change s.indicator (fun _ => (1:ℝ≥0∞)) (u y) = _
    by_cases a : u y ∈ s
    · rw [Set.indicator_of_mem a,Set.indicator_of_mem (show y ∈ u ⁻¹' s from a)]
    rw [Set.indicator_of_notMem a,Set.indicator_of_notMem (show y ∉ u ⁻¹' s from a)]
  rwa [e,hd.patch 1 _ (hu hs),(valid μ).patch 1 s hs,one_mul,one_mul] at p

theorem two_scans {Z : Type*} [MeasurableSpace Z] {ζ : Measure Z}
    {u : Y → X} {v : Z → X} (hu : Measurable u) (hv : Measurable v)
    (a : covers ν u μ) (b : covers ζ v μ) {d : Register Y} {g : Register Z}
    (hd : Cells ν d) (hg : Cells ζ g) (hf : Measurable f) :
    d (f ∘ u) = g (f ∘ v) := (scan hu a hd hf).trans (scan hv b hg hf).symm

theorem total_const (μ : Measure X) (c : ℝ≥0∞) : bulk μ (fun _ => c) = c*μ univ :=
  lintegral_const c

end SymmetryOrder.Intrinsic
