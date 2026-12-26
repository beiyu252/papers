import SymmetryOrder.Gravity.Directions
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Analysis.Calculus.Deriv.Mul
import Mathlib.Analysis.Calculus.Deriv.Add
import Mathlib.MeasureTheory.Integral.Bochner.Basic

noncomputable section

open Real MeasureTheory

namespace SymmetryOrder.Radial.Surface

open Directions Prediction

/-!
# A surface standard beyond round symmetry

Work in a comoving collar, shift zero, spatial coordinate z orthogonal
to the surface at z = 0. The two normal lengths are lapse N and
spatial length B. J is an area density relative to a fixed measure.
We take the Hawking functional with null normals n ± s, normalized
to inner product -2. This is a choice of surface functional. Geometric
applications require regular frames and finite surface integrals.
-/

variable {X V : Type*} [AddCommGroup V] [Module ℝ V]

def determinant (h : Directions.Metric V) (v w : V) :=
  h.form v v*h.form w w - (h.form v w)^2

theorem area_from_data (h : Directions.Metric V) {L : ℝ} (hl : 0 < L)
    {P : Panel V} (hc : agrees P (panel h L)) (v w : V) :
    √(recover P L v v * recover P L w w - (recover P L v w)^2) =
      √(determinant h v w) := by
  rw [polarization h hl hc,polarization h hl hc,polarization h hl hc,determinant]

/-- In either normal coordinate the logarithmic area change is
one half the trace of the inverse induced metric times its derivative. -/
theorem expansion {e f g : ℝ → ℝ} {t u v w : ℝ}
    (he : HasDerivAt e u t) (hf : HasDerivAt f v t) (hg : HasDerivAt g w t)
    (hd : 0 < e t*g t - f t^2) :
    deriv (fun s => √(e s*g s - f s^2)) t / √(e t*g t - f t^2) =
      (g t*u-2*f t*v+e t*w)/(2*(e t*g t-f t^2)) := by
  have h := (((he.mul hg).sub (hf.pow 2)).sqrt hd.ne').deriv
  erw [h]
  simp only [Pi.mul_apply,Pi.sub_apply,Pi.pow_apply]
  have he := Real.sq_sqrt hd.le
  norm_num
  field_simp
  rw [mul_comm (g t) (e t),he]
  ring

abbrev Densities (X : Type*) := ℝ → ℝ → X → ℝ

def normal (J : Densities X) (N : ℝ → X → ℝ) (t : ℝ) (x : X) :=
  deriv (fun u => J u 0 x) t / (N t x * J t 0 x)
def mean (J : Densities X) (B : ℝ → X → ℝ) (t : ℝ) (x : X) :=
  deriv (fun z => J t z x) 0 / (B t x * J t 0 x)
def radius (A : ℝ) := √(A/(4*π))
def hawking (G A C : ℝ) := radius A/(2*G)*(1+C/(16*π))

theorem null_product (T H : ℝ) : (T+H)*(T-H) = T^2-H^2 := by ring

theorem sphere (G : ℝ) {R : ℝ} (hr : 0 < R) (U Q : ℝ) :
    hawking G (4*π*R^2) ((4*π*R^2)*((2*U/R)^2-(2*Q/R)^2)) =
    R/(2*G)*(1+U^2-Q^2) := by
  have he : radius (4*π*R^2) = R := by
    rw [radius,mul_div_cancel_left₀ _ (by positivity : 4*π ≠ 0),Real.sqrt_sq hr.le]
  rw [hawking,he]
  congr 1
  field_simp
  ring

variable [MeasurableSpace X]

def area (μ : Measure X) (J : Densities X) (t : ℝ) := ∫ x, J t 0 x ∂μ
def bending (μ : Measure X) (J : Densities X) (N B : ℝ → X → ℝ) (t : ℝ) :=
  ∫ x, (normal J N t x ^ 2 - mean J B t x ^ 2) * J t 0 x ∂μ
def mass (G : ℝ) (μ : Measure X) (J : Densities X) (N B : ℝ → X → ℝ) (t : ℝ) :=
  hawking G (area μ J t) (bending μ J N B t)

/-- No spherical shape is assumed. The dependence on the change in
the integral of the null expansions is essential. -/
theorem change (G : ℝ) (μ : Measure X) (J : Densities X) (N B : ℝ → X → ℝ) (t u : ℝ)
    (h : 0 < area μ J u) :
    mass G μ J N B t - radius (area μ J t) / radius (area μ J u) * mass G μ J N B u =
      radius (area μ J t)/(2*G) * ((bending μ J N B t-bending μ J N B u)/(16*π)) := by
  have hr : radius (area μ J u) ≠ 0 := by unfold radius; positivity
  unfold mass hawking
  rw [← mul_assoc,← mul_div_assoc,div_mul_cancel₀ _ hr]
  ring

def density (g : ℝ → ℝ → X → Directions.Metric V) (v w : X → V) : Densities X :=
  fun t z x => √(determinant (g t z x) (v x) (w x))
def width (g : ℝ → ℝ → X → Directions.Metric V) (s : X → V) (t : ℝ) (x : X) :=
  √((g t 0 x).form (s x) (s x))

def sums (g : ℝ → ℝ → X → Directions.Metric V) (L : ℝ) :=
  ∀ t u z x, agrees (panel (g t z x) L) (panel (g u z x) L)

omit [MeasurableSpace X] in
theorem frozen (g : ℝ → ℝ → X → Directions.Metric V) (L : ℝ)
    (h : ∀ t u z x v, (g t z x).form v v = (g u z x).form v v) :
    sums g L := by
  intro t u z x
  apply carry
  intro v w
  have he : panel (g t z x) L v w = panel (g u z x) L v w := by
    rw [panel,panel,h t u z x v,h t u z x w]
  rw [he]
  exact Trial.identical _

theorem static_mass (G : ℝ) (μ : Measure X) (g : ℝ → ℝ → X → Directions.Metric V)
    (N : ℝ → X → ℝ) (v w s : X → V) {L : ℝ} (hl : 0 < L) (hc : sums g L)
    (t u : ℝ) :
    mass G μ (density g v w) N (width g s) t =
    mass G μ (density g v w) N (width g s) u := by
  have e (r z : ℝ) (x : X) := (rigid _ _ hl).mp (hc r u z x)
  have hj : density g v w = fun _ z x => density g v w u z x := by
    funext r z x
    simp only [density,determinant,e r z x]
  have hb : width g s = fun _ x => width g s u x := by
    funext r x
    simp only [width,e r 0 x]
  rw [hj,hb]
  simp only [mass,area,bending,normal,mean,deriv_const,zero_div]

end SymmetryOrder.Radial.Surface
