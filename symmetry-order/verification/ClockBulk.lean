import ClockRulers

/-!
# Arbitrary material measures and the geometric control test

The register uses a positive material measure with volume factors
already in the cells. Its value may be infinite. Regularity and
finiteness are separate. The geometric proof of stationarity can be
run with no clock trial or source equation.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false

namespace Calibration
open Real Moving

open Force MeasureTheory
open scoped ENNReal

namespace Patch
variable {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) (P : Ω → Patch)

def amount (P : Patch) := √(P.load^2+P.shearTerm)
def mass (P : Patch) := |P.load|
def extra (P : Patch) := √P.shearTerm

theorem bounds (P : Patch) :
    P.mass ≤ P.amount ∧ P.extra ≤ P.amount ∧ P.amount ≤ P.mass+P.extra := by
  have a := P.positive
  unfold amount mass extra
  refine ⟨?_,sqrt_le_sqrt (le_add_of_nonneg_left (sq_nonneg _)),?_⟩
  · rw [← sqrt_sq_eq_abs]
    exact sqrt_le_sqrt (le_add_of_nonneg_right a)
  · apply sqrt_le_iff.mpr
    refine ⟨by positivity,?_⟩
    nlinarith [sq_sqrt a,sq_abs P.load,mul_nonneg (abs_nonneg P.load) (sqrt_nonneg P.shearTerm)]

def sum (w : Ω → ℝ) := ∫⁻ x, ENNReal.ofReal (w x) ∂μ

def bill (D : Ω → Needle) (E : ℝ≥0∞) :=
  ∃ w, (∀ x, (P x).reads (D x) (w x)) ∧ E = sum μ w

def regular := Measurable (fun x => (P x).load) ∧ Measurable (fun x => (P x).shearTerm)

theorem measurable (r : regular P) : Measurable (fun x => (P x).amount) :=
  ((r.1.pow_const 2).add r.2).sqrt

variable {D : Ω → Needle} {E : ℝ≥0∞}
    (h : ∀ x, (D x).Test ∧ Scale.doubles (D x))
include h

theorem charged : bill μ P D E ↔ E = sum μ (fun x => (P x).amount) := by
  constructor
  · rintro ⟨w,k,rfl⟩
    apply congrArg (sum μ)
    exact funext fun x => ((P x).value (h x).1 (h x).2).mp (k x)
  · rintro rfl
    exact ⟨_,fun x => ((P x).value (h x).1 (h x).2).mpr rfl,rfl⟩

theorem exists_one : ∃! E, bill μ P D E :=
  ⟨_,(charged μ P h).mpr rfl,fun _ b => (charged μ P h).mp b⟩

theorem finite (r : regular P) (e : bill μ P D E) :
    E < ⊤ ↔ sum μ (fun x => (P x).mass) < ⊤ ∧ sum μ (fun x => (P x).extra) < ⊤ := by
  rw [(charged μ P h).mp e]
  constructor
  · intro z
    exact ⟨lt_of_le_of_lt (lintegral_mono fun x =>
        ENNReal.ofReal_le_ofReal (P x).bounds.1) z,
      lt_of_le_of_lt (lintegral_mono fun x =>
        ENNReal.ofReal_le_ofReal (P x).bounds.2.1) z⟩
  · intro z
    apply lt_of_le_of_lt _ (ENNReal.add_lt_top.mpr z)
    unfold sum
    have m : Measurable (fun x => (P x).mass) := continuous_abs.measurable.comp r.1
    rw [← lintegral_add_left m.ennreal_ofReal]
    apply lintegral_mono
    intro x
    dsimp only [mass,extra]
    rw [← ENNReal.ofReal_add (abs_nonneg _) (sqrt_nonneg _)]
    exact ENNReal.ofReal_le_ofReal (P x).bounds.2.2

theorem zero (r : regular P) (e : bill μ P D E) :
    E = 0 ↔ ∀ᵐ x ∂μ, (P x).J = 0 := by
  rw [(charged μ P h).mp e,sum,lintegral_eq_zero_iff (measurable P r).ennreal_ofReal]
  have a (x : Ω) : ENNReal.ofReal (P x).amount = 0 ↔ (P x).J = 0 := by
    have u := (P x).silent (h x).1 (h x).2 (W := (P x).amount)
      (((P x).value (h x).1 (h x).2).mpr rfl)
    have t : 0 ≤ (P x).amount := sqrt_nonneg _
    rw [← u,ENNReal.ofReal_eq_zero]
    exact ⟨fun y => le_antisymm y t,fun y => y.le⟩
  exact ⟨fun z => z.mono fun x y => (a x).mp y,
    fun z => z.mono fun x y => (a x).mpr y⟩

end Patch

namespace Frame
variable {X : Type*} {J : Set ℝ} {s t : ℝ}

theorem geometric (U : Frame X J) (j : Convex ℝ J) (h : U.still)
    (a : s ∈ J) (b : t ∈ J) : U.atTime s a = U.atTime t b := by
  simp only [atTime,U.fixed j h a b,U.rest h a,U.rest h b]

variable {Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω) (U : Ω → Frame X J)

def cells (t : ℝ) (b : t ∈ J) := fun x => (U x).atTime t b
variable {F G : Ω → Needle} (p : ∀ x, (F x).Test ∧ Scale.doubles (F x))
    (q : ∀ x, (G x).Test ∧ Scale.doubles (G x)) {Y W : ℝ≥0∞}
include p q

theorem control (j : Convex ℝ J) (h : ∀ x, (U x).still) (a : s ∈ J) (b : t ∈ J)
    (u : Patch.bill μ (cells U s a) F Y) (v : Patch.bill μ (cells U t b) G W) :
    Y = W := by
  have e : cells U s a = cells U t b := funext fun x => (U x).geometric j (h x) a b
  rw [(Patch.charged _ _ p).mp u,(Patch.charged _ _ q).mp v,e]

end Frame

end Calibration
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Calibration.Patch.bounds
#print axioms SymmetryOrder.Controller.Calibration.Patch.measurable
#print axioms SymmetryOrder.Controller.Calibration.Patch.charged
#print axioms SymmetryOrder.Controller.Calibration.Patch.exists_one
#print axioms SymmetryOrder.Controller.Calibration.Patch.finite
#print axioms SymmetryOrder.Controller.Calibration.Patch.zero
#print axioms SymmetryOrder.Controller.Calibration.Frame.geometric
#print axioms SymmetryOrder.Controller.Calibration.Frame.control
