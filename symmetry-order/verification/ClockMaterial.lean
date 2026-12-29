import FarNoise

/-!
# Directional work of a clock-dependent material

An instantaneous frequency ratio controls the transverse strain response.
The strain experiments are independent of the gravitational equations.
At unit areal radius, the full field equation reduces to two scalar
identities. The lapse can depend on both time and position.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false
variable {A : Type*} [CStarAlgebra A]

namespace Material
open Real Intrinsic Intrinsic.Spherical Directional.Berger Index

/-- A transverse coefficient measured under logarithmic strains
at fixed instantaneous clock ratio r. -/
def transverse (q r : ℝ) := exp (-q * log r)

theorem positive (q r : ℝ) : 0 < transverse q r := exp_pos _

theorem dominant {q r : ℝ} (hq : 0 ≤ q) (hr : 1 ≤ r) : transverse q r ≤ 1 :=
  exp_le_one_iff.mpr (mul_nonpos_of_nonpos_of_nonneg (neg_nonpos.mpr hq) (log_nonneg hr))

def strain (q r a b c : ℝ) := a - transverse q r * (b+c)

structure Sample (A : Type*) [CStarAlgebra A] where
  s : Source A
  ω : State A
  u : ℝ
  vol : ℝ
  volume : 0 < vol

namespace Sample
variable (D : Sample A)

def density := D.s.actual D.ω D.u/D.vol
def multiplier (q r a b c t : ℝ) := √(exp (strain q r a b c*t))
def deformed (q r a b c t : ℝ) := D.s.scale (multiplier q r a b c t)

def work (q r a b c t : ℝ) := (D.deformed q r a b c t).actual D.ω D.u/D.vol

theorem scale (q r a b c t : ℝ) :
    D.work q r a b c t = exp (strain q r a b c*t) * D.density := by
  rw [work,deformed,Source.rescaled,multiplier,sq_sqrt (exp_pos _).le,density,mul_div_assoc]

theorem variation (q r a b c : ℝ) :
    HasDerivAt (D.work q r a b c) (strain q r a b c*D.density) 0 := by
  rw [show D.work q r a b c = fun t => exp (strain q r a b c*t)*D.density from
    funext (D.scale q r a b c)]
  simpa using ((((hasDerivAt_id' (0:ℝ)).const_mul (strain q r a b c)).exp).mul_const D.density)

def pressure (q r a b c : ℝ) := -deriv (D.work q r a b c) 0

theorem directions (q r a b c : ℝ) :
    D.pressure q r a b c = (-a + transverse q r * (b+c))*D.density := by
  rw [pressure,(D.variation _ _ _ _ _).deriv,strain]
  ring

def stress (q r : ℝ) := Jet.block D.density 0 0 (D.pressure q r 1 0 0) (D.pressure q r 0 1 0)

theorem tensor (q r : ℝ) :
    D.stress q r = Jet.block D.density 0 0 (-D.density) (transverse q r*D.density) := by
  simp [stress,directions]

theorem readings (q r a b c : ℝ) (m : Bench A) {E : Type*} [AddCommGroup E] [Module ℝ E]
    (P : Experiment E) {i : ℝ} (hi : 0 < i) (e : i = P.I) :
    HasDerivAt (fun t =>
      m.mean D.ω P i (((D.deformed q r a b c t).arms D.u).all)/D.vol)
      (-D.pressure q r a b c) 0 := by
  simp_rw [m.first D.ω P hi e]
  rw [pressure,neg_neg,(D.variation _ _ _ _ _).deriv]
  exact D.variation _ _ _ _ _

end Sample

/-- All spatial rods and the areal radius are fixed. The proper-time
derivative of the logarithmic spatial gradient is left arbitrary. -/
def jet (r v z t c : ℝ) : Jet := ⟨⟨v/r,0,0,0,c⟩,1,t,0,0,0,z/r-(v/r)^2,0,0,0⟩

theorem curvature (r v z t c : ℝ) :
    (jet r v z t c).einstein = Jet.block 1 0 0 (-1) (z/r) ∧
    (jet r v z t c).speeds = 0 ∧
    gauss (jet r v z t c).spatial (jet r v z t c).speeds = Intrinsic.diagonal 1 0 0 := by
  rw [Jet.tensor,Jet.gauss_eq]
  simp [jet,Jet.speeds,Jet.timeSphere,Jet.round,Jet.radial,Jet.cross,Jet.momentum,Jet.transport]
  funext i
  fin_cases i <;> simp [Intrinsic.diagonal]

theorem reduction (D : Sample A) (q r v z t c : ℝ) (p : 0 < r) :
    (jet r v z t c).einstein = D.stress q r ↔
      D.density = 1 ∧ z = transverse q r * r := by
  rw [(curvature _ _ _ _ _).1,D.tensor]
  constructor
  · intro h
    have a : D.density = 1 := (congrFun (congrFun h T) T).symm
    have b : z/r = transverse q r*D.density := congrFun (congrFun h Y) Y
    rw [a,mul_one] at b
    exact ⟨a,(div_eq_iff p.ne').mp b⟩
  · rintro ⟨a,b⟩
    rw [a,b,mul_div_cancel_right₀ _ p.ne',mul_one]

structure Profile where
  N : ℝ → ℝ
  v : ℝ → ℝ
  z : ℝ → ℝ
  future : ∀ x, 0 ≤ x → 0 < N x
  value : N 0 = 1
  outward : 0 ≤ v 0
  first : ∀ x, 0 ≤ x → HasDerivAt N (v x) x
  second : ∀ x, 0 ≤ x → HasDerivAt v (z x) x

namespace Profile
variable (D : Profile)

theorem chart {x : ℝ} (hx : 0 ≤ x) :
    HasDerivAt (fun y => log (D.N y)) (D.v x / D.N x) x ∧
    HasDerivAt (fun y => D.v y/D.N y) (D.z x/D.N x-(D.v x/D.N x)^2) x := by
  refine ⟨(D.first x hx).log (D.future x hx).ne',?_⟩
  convert (D.second x hx).div (D.first x hx) (D.future x hx).ne' using 1
  have e := D.future x hx
  field_simp

def field (q : ℝ) := ∀ x, 0 ≤ x → D.z x = transverse q (D.N x) * D.N x

def coupled (q : ℝ) (S : ℝ → Sample A) (u c : ℝ → ℝ) :=
  ∀ x, 0 ≤ x → (jet (D.N x) (D.v x) (D.z x) (u x) (c x)).einstein = (S x).stress q (D.N x)

theorem equivalent (q : ℝ) (S : ℝ → Sample A) (u c : ℝ → ℝ) :
    D.coupled q S u c ↔ (∀ x, 0 ≤ x → (S x).density = 1) ∧ D.field q := by
  constructor
  · intro h
    have a := fun x hx => (reduction (S x) q _ _ _ _ _ (D.future x hx)).mp (h x hx)
    exact ⟨fun x hx => (a x hx).1,fun x hx => (a x hx).2⟩
  · rintro ⟨a,b⟩ x hx
    exact (reduction (S x) q _ _ _ _ _ (D.future x hx)).mpr ⟨a x hx,b x hx⟩

end Profile

end Material
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Material.positive
#print axioms SymmetryOrder.Controller.Material.dominant
#print axioms SymmetryOrder.Controller.Material.Sample.scale
#print axioms SymmetryOrder.Controller.Material.Sample.variation
#print axioms SymmetryOrder.Controller.Material.Sample.directions
#print axioms SymmetryOrder.Controller.Material.Sample.tensor
#print axioms SymmetryOrder.Controller.Material.Sample.readings
#print axioms SymmetryOrder.Controller.Material.curvature
#print axioms SymmetryOrder.Controller.Material.reduction
#print axioms SymmetryOrder.Controller.Material.Profile.chart
#print axioms SymmetryOrder.Controller.Material.Profile.equivalent
