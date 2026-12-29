import ForceReading

/-!
# Local work and energy from symmetry and order measurements

Three symmetry readings with zero source gain give the signed trace
and the anisotropic variance. A separate source-on trial supplies
the score sum. The result uses the measured force standard and no
trial value of the energy. We then pass to arbitrary spatial volumes.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false
variable {A : Type*} [CStarAlgebra A]

namespace Force
open Real

open Intrinsic Directional

namespace Optics
variable (ω : State A) (T : selfAdjoint A) (J : Axes.Six ℝ)
  {E : Type*} [AddCommGroup E] [Module ℝ E] (P : Experiment E)

def channel (T : selfAdjoint A) (J : Axes.Six ℝ) : Joint.Channel A :=
  ⟨trace3 J • Filtered.idOp A,T,spread J,spread_nn J⟩

def sym (a l : ℝ) := Joint.S ω (channel T J) P a l
def ord (a l : ℝ) := Joint.O ω (channel T J) P a l

def observed := sym ω T J P 0 1 + ord ω T J P 0 1
def setting (a : ℝ) := squared (observed ω T J P) (sym ω T J P a 0)
def trace := (setting ω T J P 1 - setting ω T J P (-1))/4
def dispersion := setting ω T J P 0 - (trace ω T J P)^2

theorem sum : observed ω T J P = P.I := (Joint.formulas _ _ _ _ _).2.2

theorem scalar (a : ℝ) : Joint.price ω (channel T J) a 0 =
    (trace3 J+a)^2+spread J := by
  simp only [Joint.price,channel,zero_smul,add_zero,← add_smul]
  have e (r : ℝ) : moment ω 1 (r • Filtered.idOp A) = r^2 := by
    rw [moment,weight,star_one,one_mul,ω.unit,mul_one,div_one]
    exact Source.sq_scalar ω r
  rw [e]

variable (p : 0 < P.I)
include p

theorem angular (a : ℝ) : setting ω T J P a = Axes.square (biased J a) := by
  rw [setting,sym,sum,Joint.solve ω _ P p rfl,scalar,Intrinsic.scalar]

theorem mean : trace ω T J P = trace3 J := by
  rw [trace,angular ω T J P p,angular ω T J P p,Intrinsic.scalar,Intrinsic.scalar]
  ring

theorem rest : dispersion ω T J P = spread J := by
  rw [dispersion,mean ω T J P p,angular ω T J P p,Intrinsic.scalar]
  ring

theorem read {D : Needle} (h : D.Test) {w : ℝ} :
    D.identifiesWork (trace ω T J P) (dispersion ω T J P) w ↔
      w = Intrinsic.response D.bias (trace3 J) (spread J) := by
  rw [mean ω T J P p,rest ω T J P p]
  exact Needle.absolute h _ (spread_nn J)

end Optics

open MeasureTheory
open scoped ENNReal

namespace Plate
variable {X V : Type*} [MeasurableSpace X]

def reports (D : Needle) (U : Intrinsic.Rulers X V) (G t : ℝ) (e : ℝ≥0∞) :=
  ∃ w : X → ℝ, (∀ x, D.identifiesWork (trace3 (U.measured t x)) (spread (U.measured t x)) (w x)) ∧
    e = bulk (U.measure t) (fun x => ENNReal.ofReal (w x / (8*π*G)))

variable {D : Needle} (p : D.Test)
include p

theorem value (U : Intrinsic.Rulers X V) (G t : ℝ) {e : ℝ≥0∞} :
    reports D U G t e ↔ e = U.total G D.bias t := by
  let f := fun x => Intrinsic.response D.bias (trace3 (U.measured t x)) (spread (U.measured t x))
  constructor
  · rintro ⟨w,h,rfl⟩
    have a : w = f := funext fun x => (Needle.absolute p _ (spread_nn _)).mp (h x)
    rw [a]
    rfl
  · rintro rfl
    exact ⟨f,fun x => (Needle.absolute p _ (spread_nn _)).mpr rfl,rfl⟩

theorem unique (U : Intrinsic.Rulers X V) (G t : ℝ) :
    ∃! e, reports D U G t e :=
  ⟨_,(value p U G t).mpr rfl,fun _ h => (value p U G t).mp h⟩

variable [Nontrivial A] [PartialOrder A] [StarOrderedRing A]
  {E : Type*} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [CompleteSpace E]
  {J : Set ℝ} (R : X → Network.Decoder A E) (U : Controller.Rulers.Survey E X V J) {s t : ℝ}

theorem packet (hs : s ∈ J) (ht : t ∈ J) (k : Network.Field.includes R U s hs) {e : ℝ≥0∞} :
    reports D U.rods U.G t e ↔ e = U.reading (Network.Field.packet R U s hs) D.bias t := by
  rw [Network.Field.amount R U hs ht k,value p]

theorem static (hs : s ∈ J) (ht : t ∈ J) (o : IsOpen J) (j : IsPreconnected J)
    (k : Network.Field.includes R U s hs) (u : U.atRest) :
    ∃! e, reports D U.rods U.G s e ∧ reports D U.rods U.G t e ∧
      e = U.reading (Network.Field.packet R U s hs) D.bias s := by
  have a := (Network.Field.static R U hs ht o j k u D.bias).1
  refine ⟨_,⟨(packet p R U hs hs k).mpr rfl,(packet p R U hs ht k).mpr a,rfl⟩,
    fun _ v => v.2.2⟩

theorem convergence (hs : s ∈ J) (ht : t ∈ J) (a : Network.Field.includes R U s hs)
    (h : Measurable (Tails.first (U.rods.measured t))) {e : ℝ≥0∞}
    (w : reports D U.rods U.G t e) :
    e < ⊤ ↔
      Tails.finite (U.rods.measure t) (fun x => |U.normal (Network.Field.packet R U s hs) t x|) ∧
      Tails.finite (U.rods.measure t) (Tails.second (U.rods.measured t) D.bias) := by
  rw [(packet p R U hs ht a).mp w,(Network.Field.equality R U hs).mpr a]
  exact U.finite hs ht (Needle.nonnegative p) h

end Plate

namespace Plate
variable {X V : Type*} [MeasurableSpace X] {E : Type*} [AddCommGroup E] [Module ℝ E]
    {D : Needle} (p : D.Test) (U : Intrinsic.Rulers X V)
    (ω : X → State A) (T : X → selfAdjoint A) (P : X → Experiment E) (h : ∀ x, 0 < (P x).I)
include p h

theorem instrument (G t : ℝ) {e : ℝ≥0∞} :
    reports D U G t e ↔ ∃ w : X → ℝ,
      (∀ x, D.identifiesWork (Optics.trace (ω x) (T x) (U.measured t x) (P x))
        (Optics.dispersion (ω x) (T x) (U.measured t x) (P x)) (w x)) ∧
        e = bulk (U.measure t) (fun x => ENNReal.ofReal (w x / (8*π*G))) := by
  apply exists_congr
  intro w
  apply and_congr_left
  intro _
  apply forall_congr'
  intro x
  rw [Optics.read _ _ _ _ (h x) p,Needle.absolute p _ (spread_nn _)]

end Plate

end Force
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Force.Optics.sum
#print axioms SymmetryOrder.Controller.Force.Optics.scalar
#print axioms SymmetryOrder.Controller.Force.Optics.angular
#print axioms SymmetryOrder.Controller.Force.Optics.mean
#print axioms SymmetryOrder.Controller.Force.Optics.rest
#print axioms SymmetryOrder.Controller.Force.Optics.read
#print axioms SymmetryOrder.Controller.Force.Plate.value
#print axioms SymmetryOrder.Controller.Force.Plate.unique
#print axioms SymmetryOrder.Controller.Force.Plate.packet
#print axioms SymmetryOrder.Controller.Force.Plate.static
#print axioms SymmetryOrder.Controller.Force.Plate.convergence
#print axioms SymmetryOrder.Controller.Force.Plate.instrument
