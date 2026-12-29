import ClockBulk

/-!
# A complete conditional prediction and an independent static control

The world-tube calibration supplies labels through pressure and its
spatial derivative at arbitrary stations. A marked bulk is another
experiment. Applying the first protocol to the second requires the
stated preparation and the local normal equation.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false

namespace Calibration
open Real Moving

namespace Standards
variable {D : Drive} (H : Standards D) {A : Type*} [CStarAlgebra A]
    {L M : LineField A} (U : Carriers L) (V : Carriers M) {x y : ℝ}
    (h : U.station D x) (k : V.station D y)

def prepare := Trial.mk H U.path V.path (U.identifies h) (V.identifies k)

theorem measured (s z w : ℝ) (B : Band) (i : Fin 2) (n j : ℕ) :
    (H.prepare U V h k).measure s B i n j = response (H.reading L M s z w) := by
  rw [Trial.signal,H.local_comparison U V]
  rfl

theorem complete (s z : ℝ) (B : Band) (i : Fin 2) (n j : ℕ) :
    (H.prepare U V h k).measure s B i n j = 0 ↔
      L.r = M.r ∧ L.v = M.v ∧ L.z = M.z ∧ L.n = M.n ∧ U.j = V.j := by
  rw [H.measured U V h k s z z,← H.physical U V h k s z]
  have e := (H.frame s).range (L.phase s z) (M.phase s z)
  change 0 ≤ H.reading L M s z z ∧ H.reading L M s z z ≤ 1 at e
  constructor
  · intro a
    exact le_antisymm (by linarith only [(nonnegative e).1,a]) e.1
  · intro a
    rw [a,response]
    norm_num

theorem forecast {P : Patch} {B : Band} {t W : ℝ}
    (normal : (H.prepare U V h k).normal t B P)
    {F : Force.Needle} (p : F.Test) (q : Scale.doubles F) (s z w : ℝ) (T : Band) :
    P.reads F W ↔
      W = √((Network.estimate B.b B.g (response (H.reading L M s z w)))^2 +
        P.shearTerm) := by
  rw [← H.measured U V h k s z w T 0 0 0]
  exact (H.prepare U V h k).law p q normal _ _ _ _ _

end Standards

open Force MeasureTheory
open scoped ENNReal
namespace Frame

variable {X Ω : Type*} [MeasurableSpace Ω] (μ : Measure Ω)
    {J : Set ℝ} (U : Ω → Frame X J) {D : Ω → Drive} (A : ∀ x, Trial (D x))
    {F G : Ω → Needle} (p : ∀ x, (F x).Test ∧ Scale.doubles (F x))
    (q : ∀ x, (G x).Test ∧ Scale.doubles (G x))
    (e : ∀ x, (U x).coupled (A x)) {s t : ℝ} {Y W : ℝ≥0∞}

include p e

theorem predict (a : s ∈ J) (b : t ∈ J)
    (i : Ω → Fin 2) (n j : Ω → ℕ) :
    Patch.bill μ (cells U t b) F W ↔
      W = Patch.sum μ (fun x =>
        let I := (A x).measure s ((U x).band s) (i x) (n x) (j x)
        let B := (U x).band t
        let M := Network.estimate B.b B.g I
        √(M^2 + (cells U t b x).shearTerm)) := by
  rw [Patch.charged μ _ p]
  have v (x : Ω) := (U x).directional (A x) (p x).1 (p x).2 (e x)
    a b (i x) (n x) (j x) (W := (cells U t b x).amount)
  apply iff_of_eq
  apply congrArg (W = ·)
  apply congrArg (Patch.sum μ)
  funext x
  exact (v x).mp (((cells U t b x).value (p x).1 (p x).2).mpr rfl)

include q in
theorem conserved (j : Convex ℝ J) (h : ∀ x, (U x).still) (a : s ∈ J) (b : t ∈ J)
    (u : Patch.bill μ (cells U s a) F Y) (v : Patch.bill μ (cells U t b) G W) :
    Y = W := by
  obtain ⟨y,r,rfl⟩ := u
  obtain ⟨w,l,rfl⟩ := v
  apply congrArg (Patch.sum μ)
  exact funext fun x => (U x).static (A x) (q x).1 (q x).2 (e x)
    j (h x) a b (p x).1 (p x).2 (r x) (l x)

end Frame

end Calibration
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Calibration.Standards.measured
#print axioms SymmetryOrder.Controller.Calibration.Standards.complete
#print axioms SymmetryOrder.Controller.Calibration.Standards.forecast
#print axioms SymmetryOrder.Controller.Calibration.Frame.predict
#print axioms SymmetryOrder.Controller.Calibration.Frame.conserved
