import DirectionalWork

/-!
# Testing the causal shear law without a distinguished pointer

The bound is attained even at zero standby reserve. The qubit with
a blind endpoint fails the independent acoustic test. For a balanced
working contact the differential shear law is consistent with the
previous first-variation tensor in every direction. The powered array
on the cylinder passes the stronger test.
-/

noncomputable section
open Set Filter Topology
namespace SymmetryOrder.Controller
open Prediction Rate Rate.Tomography Reaction ClosedChannel SpatialLimit Propagation
set_option autoImplicit false
variable {A : Type*} [CStarAlgebra A]

namespace Elastic
open Real

namespace Edge
open Pointer.Endpoint Pointer.Sharp Intrinsic.Exchange
open scoped InnerProductSpace ComplexConjugate

def start := point (0 : Fin 2)
def ω := ray start

theorem zero_mean : ω.ev X = 0 := by
  change (⟪(start:Pointer.Endpoint.H),X start⟫_ℂ).re = 0
  simp [start,point,EuclideanSpace.inner_single_left,component,Pointer.Endpoint.zero]

def source (u : ℝ) := Source.basic X Pointer.Endpoint.self invol 0 (-(1+u)) 1
def mass (u : ℝ) := 2*(1+u)^2

theorem values (u : ℝ) :
    (source u).actual ω u = mass u ∧ (source u).split ω u = 2*(1+u) ∧
      linear (source u) ω u = 0 ∧ modulus (source u) ω u = 2*mass u := by
  have a := Source.eval_basic ω Pointer.Endpoint.self invol 0 (-(1+u)) 1 u
  simp only [source,a.1,a.2,zero_mean,linear,modulus,base,clock,coupling,mass]
  simp only [Source.basic,Source.sq_scalar,Source.tested ω Pointer.Endpoint.self,zero_mean]
  refine ⟨?_,?_,?_,?_⟩ <;> ring

theorem sharp {u : ℝ} (p : 0 ≤ u) :
    assay (source u) ω u (mass u) ∧ mode (source u) ω u (mass u) 1 ∧
      (1+u)*|(source u).split ω u| = (source u).actual ω u := by
  obtain ⟨m,r,l,k⟩ := values u
  have a : 0 < (source u).actual ω u + mass u := by
    rw [m,mass]
    positivity
  refine ⟨⟨l,a,m.ge,(cone _ _ _ p a).mpr (by rw [k,m,two_mul])⟩,?_,?_⟩
  · rw [dispersion,m,k,one_pow,mul_one,two_mul]
  · rw [r,m,mass,abs_of_nonneg (by positivity)]
    ring

theorem necessary {u : ℝ} (p : 0 ≤ u) {c : ℝ}
    (b : ∀ (S : Source Pointer.Endpoint.Q) (w : State Pointer.Endpoint.Q) (P : ℝ),
      assay S w u P → c * |S.split w u| ≤ S.actual w u) :
    c ≤ 1+u := by
  have h := (sharp p).2.2
  have a : 0 < |(source u).split ω u| := by
    rw [(values u).2.1]
    positivity
  exact le_of_mul_le_mul_right ((b _ _ _ (sharp p).1).trans_eq h.symm) a

theorem failure (j : ℕ) (P : ℝ) :
    ¬assay (pulse j).source (pulse j).state 0 P := by
  intro a
  have e := local_rate (pulse j) a le_rfl rfl
  have b : (pulse j).cell.mass = 1 := CellData.atRest_mass _
  rw [Pointer.Endpoint.rate,b,add_zero,div_one,abs_of_pos (div_pos (by norm_num) (pos j)),
    div_le_iff₀ (pos j)] at e
  linarith only [e,small j]

end Edge

/-- Differential shear in the transverse plane is added to the
isotropic and axial variations. The transverse logarithmic strain
difference, in this convention, is (b-c)t. -/
def deformed (D : Material.Sample A) (q r a b c t : ℝ) :=
  (shear D.s ((b-c)*t)).scale (Material.Sample.multiplier q r a b c t)

def full (D : Material.Sample A) (q r a b c t : ℝ) :=
  (deformed D q r a b c t).actual D.ω D.u / D.vol

theorem matched (D : Material.Sample A) (q r a b c : ℝ) (h : linear D.s D.ω D.u = 0) :
    HasDerivAt (full D q r a b c) (-D.pressure q r a b c) 0 := by
  have e : full D q r a b c = fun t =>
      exp (Material.strain q r a b c*t)*load D.s D.ω D.u ((b-c)*t)/D.vol := by
    funext t
    rw [full,deformed,Source.rescaled,Material.Sample.multiplier,sq_sqrt (exp_pos _).le]
    rfl
  rw [e,D.directions]
  have g := (hasDerivAt_id' (0:ℝ)).const_mul (b-c)
  have d := stress D.s D.ω D.u ((b-c)*0)
  have w := d.comp _ g
  rw [Function.comp_def] at w
  convert ((((hasDerivAt_id' (0:ℝ)).const_mul (Material.strain q r a b c)).exp).mul
    w).div_const D.vol using 1
  simp only [mul_zero,exp_zero,h,add_zero,zero_mul,one_mul,mul_one,Material.Sample.density,
    Material.strain,load,(reverse D.s D.ω D.u).1]
  ring

theorem readback (D : Material.Sample A) (q r a b c : ℝ) (h : linear D.s D.ω D.u = 0)
    {E : Type*} [AddCommGroup E] [Module ℝ E]
    (m : Bench A) (P : Experiment E) {i : ℝ} (hi : 0 < i) (e : i = P.I) :
    HasDerivAt (fun t =>
      m.mean D.ω P i (((deformed D q r a b c t).arms D.u).all)/D.vol)
      (-D.pressure q r a b c) 0 := by
  simp only [m.first D.ω P hi e]
  exact matched _ _ _ _ _ _ h

def transverse (D : Material.Sample A) (q r : ℝ) :=
  D.pressure q r 0 1 0 * D.vol

theorem pressure (D : Material.Sample A) (q r : ℝ) :
    transverse D q r = Material.transverse q r * D.s.actual D.ω D.u := by
  rw [transverse,D.directions,Material.Sample.density]
  have := D.volume
  field_simp
  ring

theorem installed (D : Material.Sample A) {q r : ℝ}
    (a : 0 ≤ q) (b : 1 ≤ r) (n : D.density = 1) (l : linear D.s D.ω D.u = 0)
    (c : causal D.s D.ω D.u (transverse D q r)) :
    assay D.s D.ω D.u (transverse D q r) := by
  rw [Material.Sample.density,div_eq_iff D.volume.ne',one_mul] at n
  refine ⟨l,?_,?_,c⟩
  · rw [pressure,n]
    exact add_pos D.volume (mul_pos (Material.positive _ _) D.volume)
  · rw [pressure,n]
    exact mul_le_of_le_one_left D.volume.le (Material.dominant a b)

end Elastic

namespace Lattice
open SpatialLimit.Shift
open scoped InnerProductSpace ComplexConjugate
local instance (priority := high) : StarModule ℝ M := Shift.starScalar M
local instance (priority := high) : NormOneClass M := Shift.normUnit M
local instance (priority := high) : Module ℝ (selfAdjoint M) := Shift.realAction M

open Real
open Cylinder (openAt T)

theorem response (i : Fin 2) (n j : ℕ) :
    Elastic.linear (power n j) (read (prep i)) 0 = 0 ∧
    Elastic.modulus (power n j) (read (prep i)) 0 = 16/5*freq n j := by
  have a := Elastic.normal (power n j) (read (prep i)) 0
  rw [(normal i n j).1] at a
  by_cases h : openAt n j
  · have e : power n j = probe j (amp n j) (base n j) := if_pos h
    simp only [e,probe,Elastic.linear,Elastic.modulus,Elastic.base,Elastic.clock,
      Elastic.coupling,transmitted,Source.sq_scalar,rest h] at a ⊢
    simp only [sq_scaled,ave_mul,projection_read i h.1,freq,if_pos h] at a ⊢
    constructor
    · ring
    · linarith only [a,count h]
  · have e : power n j = dark := if_neg h
    have b : sq (0:M) = 0 := Subtype.ext (by simp [sq])
    have c : mix (0:M) 0 = 0 := Subtype.ext (by simp [mix])
    simp only [e,dark,Elastic.linear,Elastic.modulus,Elastic.base,Elastic.clock,
      Elastic.coupling,mul_zero,b,c,freq,if_neg h]
    simp [ave]

theorem small (n j : ℕ) : freq n j ≤ 1/2 := by
  unfold freq
  split
  · exact drive_le ‹_›
  · norm_num

theorem sonic (i : Fin 2) (n j : ℕ) (x : ℝ) :
    Elastic.assay (power n j) (read (prep i)) 0
      (Material.transverse 4 (Cylinder.N x)*(4*π)) := by
  have a := Material.positive 4 (Cylinder.N x)
  have b := Material.dominant (by norm_num : (0:ℝ) ≤ 4) (Cylinder.minimum x)
  have d := (normal i n j).1
  have s : 0 < (power n j).actual (read (prep i)) 0 +
      Material.transverse 4 (Cylinder.N x)*(4*π) := by rw [d]; positivity
  refine ⟨(response i n j).1,s,?_,(Elastic.cone _ _ _ le_rfl s).mpr ?_⟩
  · rw [d]
    exact mul_le_of_le_one_left (by positivity) b
  · rw [d,(response i n j).2]
    linarith only [small n j,pi_gt_three,mul_pos a (by positivity : 0 < 4*π)]

theorem full (i : Fin 2) (t x : ℝ) :
    let D := Tube.piece i t x
    Elastic.assay D.s D.ω D.u (Elastic.transverse D 4 (Cylinder.N x)) := by
  intro D
  rw [Elastic.pressure]
  change Elastic.assay (power _ _) (read (prep i)) 0
    (Material.transverse 4 _*((power _ _).actual (read (prep i)) 0))
  rw [(normal i _ _).1]
  exact sonic _ _ _ _

end Lattice
end SymmetryOrder.Controller

#print axioms SymmetryOrder.Controller.Elastic.Edge.zero_mean
#print axioms SymmetryOrder.Controller.Elastic.Edge.values
#print axioms SymmetryOrder.Controller.Elastic.Edge.sharp
#print axioms SymmetryOrder.Controller.Elastic.Edge.necessary
#print axioms SymmetryOrder.Controller.Elastic.Edge.failure
#print axioms SymmetryOrder.Controller.Elastic.matched
#print axioms SymmetryOrder.Controller.Elastic.readback
#print axioms SymmetryOrder.Controller.Elastic.pressure
#print axioms SymmetryOrder.Controller.Elastic.installed
#print axioms SymmetryOrder.Controller.Lattice.response
#print axioms SymmetryOrder.Controller.Lattice.small
#print axioms SymmetryOrder.Controller.Lattice.sonic
#print axioms SymmetryOrder.Controller.Lattice.full
