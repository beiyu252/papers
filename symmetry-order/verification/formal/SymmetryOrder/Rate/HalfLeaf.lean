import SymmetryOrder.Rate.Compression
import SymmetryOrder.Rate.ArcTest

noncomputable section

open Real Set MeasureTheory
open scoped ENNReal

namespace SymmetryOrder.Rate.Shape
namespace Lens

/-!
# A leaf in the unit three-sphere, with normalized surface and volume measures

Area integrals use dA/(4π), volume integrals dV/(2π²). The two domain
measures are restrictions to the inside and outside. The geometric
assumptions are the change of variables for volume and isotropic arc data
on the original and transformed regions. No mass comparison is an input.
-/

structure Leaf (X : Type*) [MeasurableSpace X] where
  face : Measure X
  inside : Measure X
  outside : Measure X
  frame : X → Frame
  height : X → ℝ
  bounded : ∀ t, (height t)^2 ≤ 1

variable {X : Type*} [MeasurableSpace X]

namespace Leaf

def count (μ : Measure X) := ∫ _ : X, (1:ℝ) ∂μ
def area (s : Leaf X) := count s.face
def volume (s : Leaf X) := count s.inside
def mapVol (s : Leaf X) (ε : ℝ) (μ : Measure X) :=
  ∫ t, weight (shrink ε) (s.height t) ∂μ
def mapArea (s : Leaf X) (ε : ℝ) := ∫ t, jac (shrink ε) (s.frame t) ∂s.face
def moment (s : Leaf X) (ε k : ℝ) := ∫ t, K ε k (s.frame t) ∂s.face
def read (s : Leaf X) (G ε k : ℝ) := √s.area * s.moment ε k / (2*G)

structure Smooth (s : Leaf X) (ε : ℝ) : Prop where
  one : ∀ μ ∈ [s.face,s.inside,s.outside], Integrable (fun _ => (1:ℝ)) μ
  total : s.volume + count s.outside = 1
  change : s.mapVol ε s.inside + s.mapVol ε s.outside = 1
  finiteW : ∀ μ ∈ [s.inside,s.outside], Integrable (fun t => weight (shrink ε) (s.height t)) μ
  finiteJ : Integrable (fun t => jac (shrink ε) (s.frame t)) s.face
  finiteK : ∀ k ∈ [(1:ℝ),-1], Integrable (fun t => K ε k (s.frame t)) s.face
  original : Ripple.sampled s.volume s.area
  image : Ripple.sampled (s.mapVol ε s.inside) (s.mapArea ε)

variable {ε G : ℝ} {s : Leaf X} (e : small ε) (f : s.Smooth ε)

theorem zeroth (μ : Measure X) (c : ℝ) : (∫ _ : X, c ∂μ) = c * count μ := by
  simp [count,integral_const,smul_eq_mul,mul_comm]

include f in
theorem comparison_average (e : small ε) :
    s.mapArea ε + 13/10*ε^2*s.area ≤ s.moment ε 1 ∧
    (1+ε^2)*s.area ≤ s.moment ε (-1) := by
  have hi (c : ℝ) : Integrable (fun _ => c) s.face := by
    simpa using (f.one s.face (by simp)).const_mul c
  unfold moment mapArea area
  constructor
  · rw [← zeroth,← integral_add f.finiteJ (hi _)]
    exact integral_mono (f.finiteJ.add (hi _)) (f.finiteK _ (by simp))
      (fun t => (comparison e (s.frame t)).1)
  · rw [← zeroth]
    exact integral_mono (hi _) (f.finiteK _ (by simp)) (fun t => (comparison e (s.frame t)).2)

include e f

theorem mapped_volume (μ : Measure X) (h : μ ∈ [s.inside,s.outside]) :
    (1-shrink ε)*count μ ≤ s.mapVol ε μ := by
  have hf : Integrable (fun _ => 1-shrink ε) μ := by
    simpa using (f.one μ (List.mem_cons_of_mem _ h)).const_mul (1-shrink ε)
  rw [← zeroth,mapVol]
  exact integral_mono hf (f.finiteW μ h) fun t =>
    density (small_d e).1 (small_d e).2.1 (s.bounded t)

theorem images (half : s.volume = 1/2) :
    1 ≤ s.area ∧ 1-(shrink ε)^2 ≤ s.mapArea ε := by
  have a := Ripple.sampled_bound f.original
  have b := Ripple.sampled_bound f.image
  have x := mapped_volume e f s.inside (by simp)
  have y := mapped_volume e f s.outside (by simp)
  have eq : count s.outside = 1/2 := by linarith [f.total]
  rw [eq] at y
  change (1-shrink ε)*s.volume ≤ _ at x
  rw [half] at x a
  have t : 0 ≤ shrink ε + (2*s.mapVol ε s.inside-1) := by linarith
  have u : 0 ≤ shrink ε - (2*s.mapVol ε s.inside-1) := by linarith [f.change]
  exact ⟨by linarith,by nlinarith [mul_nonneg t u]⟩

theorem integrated (half : s.volume = 1/2) :
    1 + 5/4*ε^2 ≤ s.moment ε 1 ∧ 1 + ε^2 ≤ s.moment ε (-1) := by
  obtain ⟨t,u⟩ := images e f half
  obtain ⟨x,y⟩ := comparison_average f e
  constructor
  · nlinarith [(small_d e).2.2,mul_le_mul_of_nonneg_left t (sq_nonneg ε)]
  · nlinarith [mul_le_mul_of_nonneg_left t (sq_nonneg ε)]

theorem half_mass (hg : 0 < G) (half : s.volume = 1/2) :
    (1 + 5/4*ε^2)/G ≤ 2*s.read G ε 1 ∧ (1+ε^2)/G ≤ 2*s.read G ε (-1) := by
  have b : 1 ≤ √s.area := by simpa using sqrt_le_sqrt (images e f half).1
  have aux (q k : ℝ) (hq : 0 ≤ q) (u : q ≤ s.moment ε k) :
      q/G ≤ 2*s.read G ε k := by
    rw [read,← mul_div_assoc]
    have v := le_mul_of_one_le_left (hq.trans u) b
    field_simp
    linarith
  obtain ⟨x,y⟩ := integrated e f half
  exact ⟨aux _ _ (by positivity) x,aux _ _ (by positivity) y⟩

end Leaf

end Lens
end SymmetryOrder.Rate.Shape
