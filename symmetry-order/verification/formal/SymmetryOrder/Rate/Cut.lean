import SymmetryOrder.Rate.WeakField
import SymmetryOrder.Gravity.Surface

noncomputable section

open Real MeasureTheory

namespace SymmetryOrder.Rate

open Radial.Surface

/-!
# From local patch readings to the gravitational mass of a cut

J is the area density, T the proper rate of area, H the corresponding
outward spatial derivative. The response is averaged with physical area.
Integrability is explicit: an unspecified divergent Bochner integral
cannot turn into a zero reading.
-/

variable {X : Type*} [MeasurableSpace X]

structure Cut (X : Type*) [MeasurableSpace X] where
  μ : Measure X
  J : X → ℝ
  T : X → ℝ
  H : X → ℝ
  positive : ∀ x, 0 < J x
  finite : Integrable J μ
  regular : Integrable (fun x => (T x^2-H x^2)*J x) μ
  nonempty : 0 < ∫ x, J x ∂μ

namespace Cut

variable (C : Cut X)
def area := ∫ x, C.J x ∂C.μ
def R := radius C.area
def u (x : X) := C.R*C.T x/2
def q (x : X) := C.R*C.H x/2
def moment := ∫ x, (C.T x^2-C.H x^2)*C.J x ∂C.μ
def average (f : X → ℝ) := (∫ x, f x*C.J x ∂C.μ)/C.area
def physical (F : ℝ → ℝ → ℝ) := C.average fun x => F (C.u x+C.q x) (C.u x-C.q x)
def invariant (x : X) := C.u x^2-C.q x^2

theorem radius_pos : 0 < C.R := by
  have ha : 0 < C.area := C.nonempty
  unfold R radius
  positivity

theorem radius_sq : C.R^2 = C.area/(4*π) := by
  have ha : 0 < C.area := C.nonempty
  exact sq_sqrt (by positivity : 0 ≤ C.area/(4*π))

theorem expansion_integral : C.average C.invariant = C.moment/(16*π) := by
  have ha : 0 < C.area := C.nonempty
  have h (x : X) :
      C.invariant x * C.J x = C.R^2/4*((C.T x^2-C.H x^2)*C.J x) := by
    unfold invariant u q
    ring
  simp_rw [average,h]
  rw [integral_const_mul,C.radius_sq]
  unfold moment
  field_simp
  ring

theorem response {G : ℝ} {F : ℝ → ℝ → ℝ} (h : Standard G C.R F) (x : X) :
    F (C.u x+C.q x) (C.u x-C.q x) = C.R/(2*G)*(1+C.invariant x) := by
  rw [h.unique]
  unfold invariant
  ring

theorem average_unit (b : ℝ) :
    C.average (fun x => b*(1+C.invariant x)) = b*(1+C.average C.invariant) := by
  have ha : 0 < C.area := C.nonempty
  have h (x : X) : C.invariant x * C.J x = C.R^2/4*((C.T x^2-C.H x^2)*C.J x) := by
    unfold invariant u q
    ring
  have hi : Integrable (fun x => C.invariant x * C.J x) C.μ := by
    simp_rw [h]
    exact C.regular.const_mul _
  rw [average,average]
  simp_rw [mul_assoc b,add_mul (1:ℝ),one_mul]
  rw [integral_const_mul,integral_add C.finite hi]
  change b*(C.area+_)/C.area = _
  field_simp

/-- The Hawking functional is the conclusion of the response tests. -/
theorem identify {G : ℝ} {F : ℝ → ℝ → ℝ} (h : Standard G C.R F) :
    C.physical F = hawking G C.area C.moment := by
  simp_rw [physical,C.response h]
  rw [C.average_unit,C.expansion_integral]
  rfl

theorem frame {G : ℝ} {F : ℝ → ℝ → ℝ} (h : Standard G C.R F)
    (k : X → ℝ) (hk : ∀ x, k x ≠ 0) :
    C.average (fun x => F (k x * (C.u x+C.q x)) ((C.u x-C.q x)/k x)) = C.physical F := by
  exact congrArg C.average (funext fun x => h.boost _ _ _ (hk x))

end Cut

end SymmetryOrder.Rate
