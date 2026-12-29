import StrainClosure

/-!
# Inferring balance from the actual stress tensor

Every directional stress uses the shear-deformed source. Equal
transverse pressures are a conclusion of the Einstein equation.
Neither balanced arms nor a local frequency ceiling are inserted.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false
variable {A : Type*} [CStarAlgebra A]

namespace Elastic
open Real

namespace Response
open Intrinsic Intrinsic.Spherical Directional.Berger Index
variable (D : Material.Sample A) (q r : ℝ)

def stress (a b c : ℝ) := -deriv (full D q r a b c) 0

theorem general (a b c : ℝ) :
    stress D q r a b c = D.pressure q r a b c - (b-c)*(linear D.s D.ω D.u / D.vol) := by
  have e : full D q r a b c = fun t =>
      exp (Material.strain q r a b c*t)*load D.s D.ω D.u ((b-c)*t)/D.vol := by
    funext t
    rw [full,deformed,Source.rescaled,Material.Sample.multiplier,sq_sqrt (exp_pos _).le]
    rfl
  have g := (hasDerivAt_id' (0:ℝ)).const_mul (b-c)
  have d := Elastic.stress D.s D.ω D.u ((b-c)*0)
  have w := d.comp _ g
  rw [Function.comp_def] at w
  have t := (((((hasDerivAt_id' (0:ℝ)).const_mul
    (Material.strain q r a b c)).exp).mul w).div_const D.vol).deriv
  simp only [Pi.mul_apply] at t
  rw [stress,e,t,D.directions]
  simp only [mul_zero,exp_zero,add_zero,one_mul,mul_one,Material.Sample.density,
    Material.strain,load,(reverse D.s D.ω D.u).1]
  ring

def tensor (i j : Index) :=
  match i,j with
  | Index.T,Index.T => D.density
  | Index.X,Index.X => stress D q r 1 0 0
  | Index.Y,Index.Y => stress D q r 0 1 0
  | Index.Z,Index.Z => stress D q r 0 0 1
  | _,_ => 0

theorem equal (a : linear D.s D.ω D.u = 0) :
    tensor D q r = D.stress q r := by
  rw [D.tensor]
  funext i j
  cases i <;> cases j <;> simp [tensor,Jet.block,general,a,D.directions]

theorem difference :
    tensor D q r Index.Z Index.Z - tensor D q r Index.Y Index.Y = 2*linear D.s D.ω D.u / D.vol := by
  simp only [tensor,general,D.directions]
  ring

theorem balance (v z u c : ℝ)
    (e : (Material.jet r v z u c).einstein = tensor D q r) :
    linear D.s D.ω D.u = 0 := by
  have d := difference D q r
  rw [← e,(Material.curvature _ _ _ _ _).1] at d
  simp only [Jet.block,sub_self] at d
  have k := (div_eq_zero_iff.mp d.symm).resolve_right D.volume.ne'
  linarith

theorem equivalence (v z u c : ℝ) :
    (Material.jet r v z u c).einstein = tensor D q r ↔
    (Material.jet r v z u c).einstein = D.stress q r ∧ linear D.s D.ω D.u = 0 := by
  constructor
  · intro e
    have a := balance _ _ _ _ _ _ _ e
    exact ⟨e.trans (equal _ _ _ a),a⟩
  · rintro ⟨e,a⟩
    exact e.trans (equal _ _ _ a).symm

def physical := causal D.s D.ω D.u (stress D q r 0 1 0*D.vol)

theorem test (a : 0 ≤ q) (b : 1 ≤ r) (v z u c : ℝ)
    (e : (Material.jet r v z u c).einstein = tensor D q r)
    (p : physical D q r) :
    assay D.s D.ω D.u (Elastic.transverse D q r) := by
  obtain ⟨h,l⟩ := (equivalence _ _ _ _ _ _ _).mp e
  have m := ((Material.reduction _ _ _ _ _ _ _ (zero_lt_one.trans_le b)).mp h).1
  apply installed D a b m l
  simpa only [physical,general,l,zero_div,mul_zero,sub_zero,Elastic.transverse] using p

end Response

/-- A field of joint samples in a fixed-radius spacetime. The
last condition is on the measured characteristic directions.
It says nothing about clock bias, readout gaps or frequency. -/
structure Medium (A : Type*) [CStarAlgebra A] (q : ℝ) where
  R : Material.Timeline
  S : ℝ → ℝ → Material.Sample A
  g : ℝ → ℝ → ℝ
  c : ℝ → ℝ → ℝ
  tensor : ∀ t x, 0 ≤ x →
    (Material.jet ((R.slice t).N x) ((R.slice t).v x) ((R.slice t).z x)
      (g t x) (c t x)).einstein = Response.tensor (S t x) q ((R.slice t).N x)
  cone : ∀ t x, 0 ≤ x → Response.physical (S t x) q ((R.slice t).N x)

namespace Medium
variable {q : ℝ} (B : Medium A q)

theorem coupled : B.R.coupled q B.S B.g B.c := fun t x a =>
  ((Response.equivalence _ _ _ _ _ _ _).mp (B.tensor t x a)).1

theorem fitted (t : ℝ) {x : ℝ} (h : 0 ≤ x) :
    linear (B.S t x).s (B.S t x).ω (B.S t x).u = 0 :=
  Response.balance _ _ _ _ _ _ _ (B.tensor t x h)

theorem physical (t : ℝ) {x : ℝ} (h : 0 ≤ x) :
    let D := B.S t x
    assay D.s D.ω D.u (transverse D q ((B.R.slice t).N x)) := by
  have a := (B.R.solve B.coupled).1 t
  exact Response.test _ _ _ (Material.admissible a) ((B.R.slice t).one a h) _ _ _ _
    (B.tensor _ _ h) (B.cone _ _ h)

theorem realizes (t : ℝ) {x : ℝ} (h : 0 ≤ x) :
    let D := B.S t x
    D.s.actual D.ω D.u = D.vol := by
  have a := (B.R.solve B.coupled).2 t x h
  rw [Material.Sample.density,div_eq_iff (B.S t x).volume.ne',one_mul] at a
  exact a

theorem control (t : ℝ) {x : ℝ} (h : 0 ≤ x) (a : 0 ≤ (B.S t x).u) :
    let D := B.S t x
    ave D.ω (sq D.s.d)/2 + (1+D.u)*|D.s.split D.ω D.u| ≤ D.vol :=
  (certificate _ _ _ (B.physical t h) a).trans_eq (B.realizes t h)

theorem threshold : B.R.capture ↔ 2 ≤ q :=
  B.R.gravitational B.coupled

end Medium

end Elastic
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Elastic.Response.general
#print axioms SymmetryOrder.Controller.Elastic.Response.equal
#print axioms SymmetryOrder.Controller.Elastic.Response.difference
#print axioms SymmetryOrder.Controller.Elastic.Response.balance
#print axioms SymmetryOrder.Controller.Elastic.Response.equivalence
#print axioms SymmetryOrder.Controller.Elastic.Response.test
#print axioms SymmetryOrder.Controller.Elastic.Medium.coupled
#print axioms SymmetryOrder.Controller.Elastic.Medium.fitted
#print axioms SymmetryOrder.Controller.Elastic.Medium.physical
#print axioms SymmetryOrder.Controller.Elastic.Medium.realizes
#print axioms SymmetryOrder.Controller.Elastic.Medium.control
#print axioms SymmetryOrder.Controller.Elastic.Medium.threshold
