import HybridTest

/-!
# Work on a moving instrument with fixed spatial metric

The operational report is defined by an actual stroke on the
measured curvature. A calibrated two-ray protocol predicts its value
and the integral on every spatial region. At both complete ends the
positive work per unit radial length gives an infinite result.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false
variable {A : Type*} [CStarAlgebra A]

namespace Moving
open Real Intrinsic Intrinsic.Spherical
open Cylinder (N)


namespace Reading
open Intrinsic MeasureTheory
open scoped ENNReal

def shape (R : Path) (t x c : ℝ) :=
  gauss (R.geom t x c).spatial (R.geom t x c).speeds

theorem spread_value : spread (Intrinsic.diagonal 1 0 0) = 4/5 := by
  norm_num [spread,Intrinsic.diagonal,Directional.Axes.frobenius,Directional.Axes.shear,
    Directional.Axes.pack,Directional.Axes.theta]

theorem physical (R : Path) (t x c : ℝ) :
    trace3 (shape R t x c) = 1 ∧ spread (shape R t x c) = 4/5 := by
  rw [shape,(R.metric _ _ _).2.2]
  exact ⟨by simp [trace3,Intrinsic.diagonal],spread_value⟩

def reports (F : Force.Needle) (G : ℝ) (R : Path) (t : ℝ) (c : ℝ → ℝ) (B : Set ℝ)
    (e : ℝ≥0∞) :=
  ∃ w : ℝ → ℝ, (∀ x, F.identifiesWork (trace3 (shape R t x (c x)))
    (spread (shape R t x (c x))) (w x)) ∧
      e = bulk ((volume : Measure ℝ).restrict B)
        (fun x => ENNReal.ofReal (4*π*(w x/(8*π*G))))

def rate (F : Force.Needle) (G m : ℝ) :=
  4*π*Intrinsic.charge G F.bias m (4/5)

variable {F : Force.Needle} {G : ℝ} (p : F.Test) (R : Path) (t : ℝ) (c : ℝ → ℝ)
    (B : Set ℝ) {e : ℝ≥0∞}

include p in
theorem absolute : reports F G R t c B e ↔
    e = ENNReal.ofReal (rate F G 1) * volume B := by
  let w := fun _ : ℝ => Intrinsic.response F.bias 1 (4/5)
  have h (x a : ℝ) : F.identifiesWork (trace3 (shape R t x (c x)))
      (spread (shape R t x (c x))) a ↔ a = w x := by
    rw [(physical _ _ _ _).1,(physical _ _ _ _).2]
    exact Force.Needle.absolute p _ (by norm_num)
  have k : bulk ((volume : Measure ℝ).restrict B)
      (fun x => ENNReal.ofReal (4*π*(w x/(8*π*G)))) =
      ENNReal.ofReal (rate F G 1) * volume B := by
    dsimp only [w]
    rw [total_const,Measure.restrict_apply_univ]
    rfl
  constructor
  · rintro ⟨f,a,rfl⟩
    exact (show f = w from funext fun y => (h _ _).mp (a y)) ▸ k
  · rintro rfl
    exact ⟨w,fun x => (h x _).mpr rfl,k.symm⟩

theorem positive (F : Force.Needle) (z : 0 < G) :
    0 < ENNReal.ofReal (rate F G 1) := by
  rw [ENNReal.ofReal_pos,rate,← spread_value]
  exact mul_pos (by positivity) (Cylinder.line z)

include p

theorem convergence (z : 0 < G) (a : reports F G R t c B e) :
    (0 < e ↔ 0 < volume B) ∧ (e < ⊤ ↔ volume B < ⊤) := by
  have h := positive F z
  rw [(absolute p R t c B).mp a]
  constructor
  · exact ⟨fun b => pos_of_ne_zero fun w => b.ne' (by rw [w,mul_zero]),
      fun u => ENNReal.mul_pos h.ne' u.ne'⟩
  · rw [lt_top_iff_ne_top,lt_top_iff_ne_top]
    simp [ENNReal.mul_eq_top,h.ne']

theorem unbounded (z : 0 < G) :
    reports F G R t c univ e ↔ e = ⊤ := by
  rw [absolute p R t c,Real.volume_univ,ENNReal.mul_top (positive F z).ne']

theorem static (s : ℝ) (d : ℝ → ℝ) (G : ℝ) :
    ∃! E, reports F G R t c B E ∧ reports F G R s d B E := by
  simp only [absolute p,and_self]
  exact existsUnique_eq

theorem scan (G : ℝ) {X : Type*} [MeasurableSpace X] {ν : Measure X}
    {u : X → ℝ} (a : Measurable u) (b : covers ν u ((volume : Measure ℝ).restrict B))
    {d : Register X} (f : Cells ν d) {w : ℝ → ℝ}
    (h : ∀ x, F.identifiesWork (trace3 (shape R t x (c x)))
      (spread (shape R t x (c x))) (w x)) :
    reports F G R t c B (d (fun y => ENNReal.ofReal (4*π*(w (u y)/(8*π*G))))) := by
  refine ⟨w,h,?_⟩
  have m : Measurable (fun x => ENNReal.ofReal (4*π*(w x/(8*π*G)))) := by
    have k : w = fun _ => Intrinsic.response F.bias 1 (4/5) := by
      funext x
      have y := h x
      rw [(physical _ _ _ _).1,(physical _ _ _ _).2] at y
      exact (Force.Needle.absolute p _ (by norm_num)).mp y
    rw [k]
    exact measurable_const
  exact Intrinsic.scan a b f m

end Reading

namespace Instrument
open SpatialLimit.Shift
open scoped InnerProductSpace ComplexConjugate
local instance (priority := high) : StarModule ℝ M := Shift.starScalar M
local instance (priority := high) : NormOneClass M := Shift.normUnit M
local instance (priority := high) : Module ℝ (selfAdjoint M) := Shift.realAction M

open Lattice
open Cylinder (T openAt)
open scoped Classical

open MeasureTheory
open scoped ENNReal

variable (i : Fin 2) {D : Drive} (R : Path) (h : D.operates R)
    {b g : ℝ} (x : 0 ≤ b) (y : 0 < g) (c : b+41*g = 4*π)
    {F : Force.Needle} (p : F.Test)

def prediction (n j : ℕ) :=
  Network.estimate b g ((contact i R h n j).total (standard x y))/(4*π)

include c
theorem density (n j : ℕ) : prediction i R h x y n j = 1 := by
  rw [prediction,(response i R h x y n j).mpr c,
    (normal i _ _).1,div_self (by positivity)]

include p

theorem forecast (n j : ℕ) (G t : ℝ) (u : ℝ → ℝ) (B : Set ℝ) {e : ℝ≥0∞} :
    Reading.reports F G R t u B e ↔
    e = ENNReal.ofReal (Reading.rate F G (prediction i R h x y n j)) * volume B := by
  rw [density _ _ _ _ _ c]
  exact Reading.absolute p _ _ _ _

theorem conclusion (n j : ℕ) {G : ℝ} (z : 0 < G)
    (t s : ℝ) (u v : ℝ → ℝ) (B : Set ℝ) :
    let E := ENNReal.ofReal (Reading.rate F G (prediction i R h x y n j)) * volume B
    Reading.reports F G R t u B E ∧ Reading.reports F G R s v B E ∧
      (0 < E ↔ 0 < volume B) ∧ (E < ⊤ ↔ volume B < ⊤) ∧
      (∀ e, Reading.reports F G R t u univ e ↔ e = ⊤) := by
  intro E
  have a : Reading.reports F G R t u B E :=
    (forecast i R h x y c p n j G t u B).mpr rfl
  have e := Reading.convergence p R t u B z a
  exact ⟨a,(forecast i R h x y c p n j G s v B).mpr rfl,e.1,e.2,
    fun _ => Reading.unbounded p _ _ _ z⟩

end Instrument

end Moving
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Moving.Reading.spread_value
#print axioms SymmetryOrder.Controller.Moving.Reading.physical
#print axioms SymmetryOrder.Controller.Moving.Reading.absolute
#print axioms SymmetryOrder.Controller.Moving.Reading.positive
#print axioms SymmetryOrder.Controller.Moving.Reading.convergence
#print axioms SymmetryOrder.Controller.Moving.Reading.unbounded
#print axioms SymmetryOrder.Controller.Moving.Reading.static
#print axioms SymmetryOrder.Controller.Moving.Reading.scan
#print axioms SymmetryOrder.Controller.Moving.Instrument.density
#print axioms SymmetryOrder.Controller.Moving.Instrument.forecast
#print axioms SymmetryOrder.Controller.Moving.Instrument.conclusion
